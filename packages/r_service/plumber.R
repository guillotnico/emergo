library(embryogrowth)
library(plumber)
library(jsonlite)

# Cache: modèles tsd ajustés par (espèce, RMU 2023) ---------------------------
.cache <- new.env(parent = emptyenv())

# Cache: modèle de croissance Caretta caretta pré-ajusté (fourni par le package)
get_default_growth <- function() {
  if (!exists("default_growth", envir = .cache)) {
    utils::data(resultNest_4p_SSM, package = "embryogrowth",
                envir = environment())
    assign("default_growth", resultNest_4p_SSM, envir = .cache)
  }
  get("default_growth", envir = .cache)
}

# Récupère de façon permissive une colonne numérique dans un data.frame
# (certaines sorties ajoutent un suffixe .mean, d'autres non)
col_num <- function(df, patterns) {
  for (p in patterns) {
    idx <- grep(p, names(df), value = FALSE)
    if (length(idx) > 0) {
      return(as.numeric(df[1, idx[1]]))
    }
  }
  NA_real_
}

# Variante pour toute une colonne (lignes multiples)
col_vec <- function(df, patterns) {
  for (p in patterns) {
    idx <- grep(p, names(df), value = FALSE)
    if (length(idx) > 0) {
      return(as.numeric(df[, idx[1]]))
    }
  }
  rep(NA_real_, nrow(df))
}

fit_tsd <- function(species, rmu) {
  key <- paste(species, rmu, sep = "::")
  if (exists(key, envir = .cache)) {
    return(get(key, envir = .cache))
  }

  data(DatabaseTSD, envir = environment())
  sub <- subset(
    DatabaseTSD,
    Species == species &
      RMU.2023 == rmu &
      !is.na(Sexed) & Sexed != 0
  )
  if (nrow(sub) == 0) {
    stop(sprintf("Pas de données pour %s / %s dans DatabaseTSD.", species, rmu))
  }

  model <- with(sub, tsd(
    males = Males,
    females = Females,
    temperatures = Incubation.temperature.set,
    equation = "logistic",
    parameters.initial = c(P = 29.5, S = -0.5),
    replicate.CI = NULL,
    SE = FALSE,
    print = FALSE
  ))

  assign(key, model, envir = .cache)
  model
}

# Fit du modèle de succès d'éclosion sur DatabaseTSD.
# Filtré par espèce uniquement (moins population-dépendant que la TSD).
fit_hatching <- function(species) {
  key <- paste("hs", species, sep = "::")
  if (exists(key, envir = .cache)) {
    return(get(key, envir = .cache))
  }

  data(DatabaseTSD, envir = environment())
  sub <- subset(
    DatabaseTSD,
    Species == species &
      (is.na(Note) | Note != "Sinusoidal pattern") &
      !is.na(Total) & Total != 0 &
      !is.na(Hatched) & !is.na(NotHatched)
  )
  if (nrow(sub) < 5) {
    stop(sprintf(
      "Pas assez de données (%d lignes) pour fit HatchingSuccess sur %s.",
      nrow(sub), species
    ))
  }

  init_par <- c(S.low = 0.5, S.high = 0.3, P.low = 25, deltaP = 10, MaxHS = 0.8)
  # hessian = FALSE : la hessienne est parfois singulière sur certaines
  # populations ; on fait sans et on renverra une CI nulle si besoin.
  model <- HatchingSuccess.fit(
    par = init_par,
    data = sub,
    column.Incubation.temperature = "Incubation.temperature.set",
    column.Hatched = "Hatched",
    column.NotHatched = "NotHatched",
    hessian = FALSE
  )

  assign(key, model, envir = .cache)
  model
}

# --- Routes -----------------------------------------------------------------

#* @apiTitle Emergo R Service
#* @apiDescription Wrapper plumber pour embryogrowth

#* État du service
#* @get /health
function() {
  list(
    status = "ok",
    embryogrowth = as.character(utils::packageVersion("embryogrowth")),
    r = as.character(getRversion())
  )
}

#* Prédit la fréquence de mâles à une température constante
#* @param temperature:numeric Température en °C (15..40)
#* @param species:character Espèce (defaut: Eretmochelys imbricata)
#* @param rmu:character RMU 2023 (defaut: Northwest Atlantic)
#* @serializer json
#* @get /sex-ratio
function(temperature,
         species = "Eretmochelys imbricata",
         rmu = "Northwest Atlantic",
         res) {
  t <- suppressWarnings(as.numeric(temperature))
  if (is.na(t) || t < 15 || t > 40) {
    res$status <- 400
    return(list(error = "temperature doit être numérique entre 15 et 40"))
  }

  tryCatch({
    model <- fit_tsd(species, rmu)
    pred <- predict(
      model,
      temperatures = t,
      replicate.CI = 1000,
      probs = c(0.025, 0.5, 0.975)
    )

    list(
      temperature = t,
      species = species,
      rmu = rmu,
      maleFrequency = unname(pred["50%", 1]),
      low = unname(pred["2.5%", 1]),
      high = unname(pred["97.5%", 1])
    )
  }, error = function(e) {
    res$status <- 500
    list(error = as.character(e$message))
  })
}

#* Prédit le succès d'éclosion à une température constante
#* @param temperature:numeric Température en °C (15..40)
#* @param species:character Espèce (defaut: Caretta caretta)
#* @serializer json
#* @get /hatching-success
function(temperature,
         species = "Caretta caretta",
         res) {
  t <- suppressWarnings(as.numeric(temperature))
  if (is.na(t) || t < 15 || t > 40) {
    res$status <- 400
    return(list(error = "temperature doit être numérique entre 15 et 40"))
  }

  tryCatch({
    model <- fit_hatching(species)
    # Sans hessian, pas de replicates possibles : on sort juste le point estimate.
    pred <- HatchingSuccess.model(par = model$par, temperature = t)

    list(
      temperature = t,
      species = species,
      hatchingSuccess = unname(as.numeric(pred[1]))
    )
  }, error = function(e) {
    res$status <- 500
    list(error = as.character(e$message))
  })
}

#* Analyse les statistiques d'un nid à partir d'une série de températures.
#*
#* Corps JSON attendu :
#* {
#*   "nestId": "monNid",                       (optionnel)
#*   "species": "Caretta caretta",             (defaut pour la TSD)
#*   "rmu": "Mediterranean",                   (defaut pour la TSD)
#*   "readings": [
#*     {"minutesSinceLaying": 0,    "temperatureCelsius": 29.8},
#*     {"minutesSinceLaying": 90,   "temperatureCelsius": 30.2}
#*   ]
#* }
#*
#* Modèle de croissance utilisé : resultNest_4p_SSM (Caretta caretta,
#* pré-ajusté dans le package embryogrowth). TSD : fittée à la volée
#* sur DatabaseTSD selon species + rmu.
#* @serializer json
#* @post /nest/stats
function(req, res) {
  body <- tryCatch(
    jsonlite::fromJSON(req$postBody, simplifyVector = FALSE),
    error = function(e) NULL
  )
  if (is.null(body) || is.null(body$readings) || length(body$readings) == 0) {
    res$status <- 400
    return(list(error = "body JSON invalide ou readings vide"))
  }

  tryCatch({
    nest_id <- if (!is.null(body$nestId)) as.character(body$nestId) else "nest"
    species <- if (!is.null(body$species)) as.character(body$species) else "Caretta caretta"
    rmu     <- if (!is.null(body$rmu))     as.character(body$rmu)     else "Mediterranean"

    minutes <- vapply(body$readings,
                      function(r) as.integer(r$minutesSinceLaying), integer(1))
    temps   <- vapply(body$readings,
                      function(r) as.numeric(r$temperatureCelsius), numeric(1))
    if (any(is.na(minutes)) || any(is.na(temps))) {
      res$status <- 400
      return(list(error = "readings doit contenir minutesSinceLaying + temperatureCelsius numériques"))
    }
    if (length(minutes) < 10) {
      res$status <- 400
      return(list(error = "au moins 10 points de mesure nécessaires"))
    }

    # Construire le data.frame attendu par FormatNests : Time + colonne par nid
    df <- data.frame(Time = minutes, stringsAsFactors = FALSE)
    df[[nest_id]] <- temps

    formated <- FormatNests(df, col.Time = "Time")
    growth   <- get_default_growth()
    tsd_mod  <- fit_tsd(species, rmu)

    result <- info.nests(
      x               = growth,
      temperatures    = formated,
      embryo.stages   = "Caretta caretta.SCL",
      tsd             = tsd_mod,
      out             = "summary",
      replicate.CI    = 0,
      parallel        = FALSE,
      progressbar     = FALSE
    )
    row <- result$summary

    list(
      nestId = nest_id,
      species = species,
      rmu = rmu,
      readingCount = length(minutes),
      incubationLengthMinutes     = col_num(row, c("^Incubation.length.mean$", "^Incubation.length$")),
      tspBeginMinutes             = col_num(row, c("^TSP.begin.mean$", "^TSP.begin$")),
      tspEndMinutes               = col_num(row, c("^TSP.end.mean$", "^TSP.end$")),
      tspLengthMinutes            = col_num(row, c("^TSP.length.mean$", "^TSP.length$")),
      tspMeanTemperatureCelsius   = col_num(row, c("^TSP.TimeWeighted.temperature.mean$",
                                                    "^TSP.TimeWeighted.temperature$")),
      tspGrowthWeightedTempCelsius = col_num(row, c("^TSP.GrowthWeighted.temperature.mean$",
                                                     "^TSP.GrowthWeighted.temperature$")),
      maxTemperatureCelsius       = col_num(row, c("^Temperature.max.mean$", "^Temperature.max$")),
      maleFrequency               = col_num(row, c("^TSP.TimeWeighted.sexratio.mean$",
                                                    "^TSP.TimeWeighted.sexratio$"))
    )
  }, error = function(e) {
    res$status <- 500
    list(error = as.character(e$message))
  })
}

#* Simule l'incubation pour chaque date de ponte possible
#*
#* Corps JSON attendu :
#* {
#*   "species": "Caretta caretta",         (defaut Mediterranean TSD)
#*   "rmu": "Mediterranean",
#*   "skipHours": 24,                      (une date de ponte toutes les N heures)
#*   "readings": [
#*     {"minutesFromStart": 0, "temperatureCelsius": 25.0},
#*     ...
#*   ]
#* }
#*
#* Modèle de croissance utilisé : resultNest_4p_SSM (Caretta caretta).
#* @serializer json
#* @post /season/simulate
function(req, res) {
  body <- tryCatch(
    jsonlite::fromJSON(req$postBody, simplifyVector = FALSE),
    error = function(e) NULL
  )
  if (is.null(body) || is.null(body$readings) || length(body$readings) < 100) {
    res$status <- 400
    return(list(error = "readings doit contenir au moins 100 points"))
  }

  tryCatch({
    species    <- if (!is.null(body$species)) as.character(body$species) else "Caretta caretta"
    rmu        <- if (!is.null(body$rmu)) as.character(body$rmu) else "Mediterranean"
    skip_hours <- if (!is.null(body$skipHours)) as.integer(body$skipHours) else 24L
    if (is.na(skip_hours) || skip_hours < 1) skip_hours <- 24L

    minutes <- vapply(body$readings,
                      function(r) as.integer(r$minutesFromStart), integer(1))
    temps   <- vapply(body$readings,
                      function(r) as.numeric(r$temperatureCelsius), numeric(1))
    if (any(is.na(minutes)) || any(is.na(temps))) {
      res$status <- 400
      return(list(error = "readings doit contenir minutesFromStart + temperatureCelsius numériques"))
    }

    tdf <- data.frame(Time = minutes, Temperature = temps)

    # skip = nombre de points entre deux dates de ponte testées
    # On déduit le pas effectif en minutes entre deux lignes du dataset,
    # puis le nombre de lignes correspondant à skip_hours.
    step_minutes <- if (length(minutes) >= 2) {
      median(diff(minutes))
    } else {
      60L
    }
    skip_rows <- max(1L, as.integer(round(skip_hours * 60L / step_minutes)))

    growth  <- get_default_growth()
    tsd_mod <- fit_tsd(species, rmu)

    out <- MovingIncubation(
      NestsResult   = growth,
      temperatures.df = tdf,
      tsd           = tsd_mod,
      GTRN.CI       = NULL,
      tsd.CI        = NULL,
      skip          = skip_rows,
      embryo.stages = "Caretta caretta.SCL",
      parallel      = FALSE,
      progressbar   = FALSE,
      replicate.CI  = 1
    )

    # out est un data.frame : une ligne par date de ponte
    times_min     <- col_vec(out, c("^Time$"))
    incubation    <- col_vec(out, c("^Incubation.length.mean$", "^Incubation.length$"))
    tsp_temp      <- col_vec(out, c("^TSP.GrowthWeighted.temperature.mean$",
                                     "^TSP.GrowthWeighted.temperature$",
                                     "^TSP.TimeWeighted.temperature.mean$",
                                     "^TSP.TimeWeighted.temperature$"))
    male_freq     <- col_vec(out, c("^TSP.GrowthWeighted.sexratio.mean$",
                                     "^TSP.GrowthWeighted.sexratio$",
                                     "^TSP.TimeWeighted.sexratio.mean$",
                                     "^TSP.TimeWeighted.sexratio$"))

    points <- lapply(seq_len(nrow(out)), function(i) {
      list(
        layingMinuteFromStart   = times_min[i],
        incubationLengthMinutes = incubation[i],
        tspTemperatureCelsius   = tsp_temp[i],
        maleFrequency           = male_freq[i]
      )
    })

    list(
      species        = species,
      rmu            = rmu,
      skipHours      = skip_hours,
      inputPoints    = length(minutes),
      pointCount     = length(points),
      points         = points
    )
  }, error = function(e) {
    res$status <- 500
    list(error = as.character(e$message))
  })
}

#* Température pivot et plage de transition (TRT) pour une population
#* @param species:character Espèce
#* @param rmu:character RMU 2023
#* @param l:numeric Seuil TRT (defaut: 0.05)
#* @serializer json
#* @get /pivot
function(species = "Eretmochelys imbricata",
         rmu = "Northwest Atlantic",
         l = 0.05,
         res) {
  l_val <- suppressWarnings(as.numeric(l))
  if (is.na(l_val) || l_val <= 0 || l_val >= 0.5) {
    res$status <- 400
    return(list(error = "l doit être entre 0 et 0.5 exclus"))
  }

  tryCatch({
    model <- fit_tsd(species, rmu)
    ptrt <- P_TRT(model, l = l_val, replicate.CI = 1000)
    q <- ptrt$P_TRT_quantiles

    list(
      species = species,
      rmu = rmu,
      l = l_val,
      pivot = unname(q["50%", "PT"]),
      pivotLow = unname(q["2.5%", "PT"]),
      pivotHigh = unname(q["97.5%", "PT"]),
      trt = unname(q["50%", "TRT"]),
      trtLow = unname(q["50%", "lower.limit.TRT"]),
      trtHigh = unname(q["50%", "higher.limit.TRT"]),
      slopeS = unname(as.numeric(model$par["S"]))
    )
  }, error = function(e) {
    res$status <- 500
    list(error = as.character(e$message))
  })
}

#* Liste les paires (espèce, RMU 2023) disponibles pour la TSD dans DatabaseTSD
#* @serializer json
#* @get /species
function() {
  data(DatabaseTSD, envir = environment())
  sub <- subset(
    DatabaseTSD,
    !is.na(Sexed) & Sexed != 0 & !is.na(Species) & !is.na(RMU.2023)
  )
  if (nrow(sub) == 0) {
    return(list(species = list()))
  }

  agg <- stats::aggregate(
    Sexed ~ Species + RMU.2023,
    data = sub,
    FUN  = function(v) c(n = length(v), total = sum(v))
  )
  # agg$Sexed est une matrice 2 colonnes (n, total)
  n_rows   <- as.integer(agg$Sexed[, "n"])
  n_sexed  <- as.integer(agg$Sexed[, "total"])
  species  <- as.character(agg$Species)
  rmus     <- as.character(agg$RMU.2023)

  by_species <- split(seq_along(species), species)
  out <- lapply(names(by_species), function(sp) {
    idx <- by_species[[sp]]
    rmu_rows <- lapply(idx, function(i) {
      list(rmu = rmus[i], sampleRows = n_rows[i], sampleSexed = n_sexed[i])
    })
    # Tri décroissant par sampleSexed
    rmu_rows <- rmu_rows[order(sapply(rmu_rows, function(r) r$sampleSexed),
                                decreasing = TRUE)]
    list(species = sp, rmus = rmu_rows)
  })
  # Tri alphabétique par espèce
  out <- out[order(sapply(out, function(x) x$species))]

  list(species = out)
}

# ---- Outils datalogger -----------------------------------------------------

#* Largeur de l'IC95 d'une moyenne de température selon le logger
#* @param maxTimeMinutes:numeric Durée totale d'enregistrement en minutes
#* @param sampleRateMinutes:numeric Intervalle entre deux mesures en minutes
#* @param accuracyCelsius:numeric Précision du logger en °C
#* @param resolutionCelsius:numeric Résolution du logger en °C
#* @serializer json
#* @get /datalogger/uncertainty
function(maxTimeMinutes,
         sampleRateMinutes,
         accuracyCelsius = 0.5,
         resolutionCelsius = 1,
         res) {
  max_t <- suppressWarnings(as.numeric(maxTimeMinutes))
  rate  <- suppressWarnings(as.numeric(sampleRateMinutes))
  acc   <- suppressWarnings(as.numeric(accuracyCelsius))
  resn  <- suppressWarnings(as.numeric(resolutionCelsius))

  if (any(is.na(c(max_t, rate, acc, resn)))) {
    res$status <- 400
    return(list(error = "paramètres numériques invalides"))
  }
  if (max_t <= 0 || rate <= 0 || acc <= 0 || resn <= 0) {
    res$status <- 400
    return(list(error = "toutes les valeurs doivent être strictement positives"))
  }

  tryCatch({
    set.seed(42)
    width <- uncertainty.datalogger(
      max.time       = max_t,
      sample.rate    = rate,
      accuracy       = acc,
      resolution     = resn,
      replicates     = 10000,
      method         = function(x) 2 * qnorm(0.975) * sd(x)
    )
    list(
      maxTimeMinutes     = max_t,
      sampleRateMinutes  = rate,
      accuracyCelsius    = acc,
      resolutionCelsius  = resn,
      widthCelsius       = unname(as.numeric(width))
    )
  }, error = function(e) {
    res$status <- 500
    list(error = as.character(e$message))
  })
}

#* Corrige une série de températures d'un logger à partir de points étalons
#*
#* Corps JSON attendu :
#* {
#*   "pairs": [ {"controlCelsius": 20, "readCelsius": 20.3}, ... ],
#*   "series": [ {"minutesFromStart": 0, "readCelsius": 28.5}, ... ]
#* }
#* @serializer json
#* @post /datalogger/calibrate
function(req, res) {
  body <- tryCatch(
    jsonlite::fromJSON(req$postBody, simplifyVector = FALSE),
    error = function(e) NULL
  )
  if (is.null(body) || is.null(body$pairs) || length(body$pairs) < 3) {
    res$status <- 400
    return(list(error = "au moins 3 pairs (controlCelsius, readCelsius) nécessaires"))
  }
  if (is.null(body$series) || length(body$series) < 1) {
    res$status <- 400
    return(list(error = "series vide"))
  }

  tryCatch({
    control <- vapply(body$pairs,
                      function(r) as.numeric(r$controlCelsius), numeric(1))
    read    <- vapply(body$pairs,
                      function(r) as.numeric(r$readCelsius), numeric(1))
    minutes <- vapply(body$series,
                      function(r) as.integer(r$minutesFromStart), integer(1))
    reads   <- vapply(body$series,
                      function(r) as.numeric(r$readCelsius), numeric(1))

    if (any(is.na(c(control, read, reads))) || any(is.na(minutes))) {
      res$status <- 400
      return(list(error = "valeurs numériques invalides dans pairs ou series"))
    }

    out <- calibrate.datalogger(
      control.temperatures = control,
      read.temperatures    = read,
      temperatures.series  = reads,
      gam                  = TRUE,
      se.fit               = TRUE
    )

    # Avec se.fit=TRUE, out est une liste avec $fit et $se.fit
    fit_v <- if (is.list(out)) as.numeric(out$fit) else as.numeric(out)
    se_v  <- if (is.list(out)) as.numeric(out$se.fit) else rep(NA_real_, length(fit_v))

    corrected <- lapply(seq_along(minutes), function(i) {
      list(
        minutesFromStart   = minutes[i],
        temperatureCelsius = fit_v[i],
        seCelsius          = se_v[i]
      )
    })

    list(
      pairCount      = length(control),
      seriesCount    = length(minutes),
      corrected      = corrected
    )
  }, error = function(e) {
    res$status <- 500
    list(error = as.character(e$message))
  })
}

#* Détecte les périodes de mouvement à partir d'une série accéléromètre
#*
#* Corps JSON attendu :
#* {
#*   "readings": [
#*     {"secondsFromStart": 0, "x": 0.02, "y": -0.01, "z": 0.98},
#*     ...
#*   ],
#*   "daysQuiet": 2,          (optionnel, défaut 2)
#*   "skipDays": 0.5,         (optionnel, défaut 0.5)
#*   "k": 4,                   (optionnel, SD multiplier)
#*   "windowSize": 15          (optionnel, points pour moving average)
#* }
#*
#* Sortie : tableau de points enrichis d'un indice de mouvement standardisé
#* et d'un flag peak.
#* @serializer json
#* @post /datalogger/movement
function(req, res) {
  body <- tryCatch(
    jsonlite::fromJSON(req$postBody, simplifyVector = FALSE),
    error = function(e) NULL
  )
  if (is.null(body) || is.null(body$readings) || length(body$readings) < 30) {
    res$status <- 400
    return(list(error = "readings doit contenir au moins 30 points"))
  }

  tryCatch({
    secs <- vapply(body$readings,
                   function(r) as.numeric(r$secondsFromStart), numeric(1))
    xs   <- vapply(body$readings,
                   function(r) as.numeric(r$x), numeric(1))
    ys   <- vapply(body$readings,
                   function(r) as.numeric(r$y), numeric(1))
    zs   <- vapply(body$readings,
                   function(r) as.numeric(r$z), numeric(1))

    if (any(is.na(c(secs, xs, ys, zs)))) {
      res$status <- 400
      return(list(error = "valeurs numériques invalides dans readings"))
    }

    days_quiet  <- if (!is.null(body$daysQuiet)) as.numeric(body$daysQuiet) else 2
    skip_days   <- if (!is.null(body$skipDays)) as.numeric(body$skipDays) else 0.5
    k_val       <- if (!is.null(body$k)) as.numeric(body$k) else 4
    window_size <- if (!is.null(body$windowSize)) as.integer(body$windowSize) else 15L

    df <- data.frame(Time = secs, x = xs, y = ys, z = zs)
    out <- movement(
      x           = df,
      col.time    = "Time",
      col.x       = "x",
      col.y       = "y",
      col.z       = "z",
      DaysQuiet   = days_quiet,
      SkipDays    = skip_days,
      k           = k_val,
      Windowsize  = window_size
    )

    # Extraction permissive des colonnes de sortie
    get_col_def <- function(df, nm, default = NA_real_) {
      if (nm %in% names(df)) return(as.numeric(df[[nm]]))
      rep(default, nrow(df))
    }

    secs_out      <- get_col_def(out, "Time")
    mvt_std       <- get_col_def(out, "mvt_2_MA_standardized",
                                 default = get_col_def(out, "mvt_MA_standardized"))
    peak          <- get_col_def(out, "peakmvt_2", default = get_col_def(out, "peakmvt"))

    points <- lapply(seq_len(nrow(out)), function(i) {
      is_peak <- !is.na(peak[i]) && peak[i] > 0
      list(
        secondsFromStart   = secs_out[i],
        movementStandardized = mvt_std[i],
        isPeak             = is_peak
      )
    })

    list(
      inputPoints = length(secs),
      pointCount  = length(points),
      daysQuiet   = days_quiet,
      windowSize  = window_size,
      points      = points
    )
  }, error = function(e) {
    res$status <- 500
    list(error = as.character(e$message))
  })
}
