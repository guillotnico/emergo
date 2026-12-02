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
      trtHigh = unname(q["50%", "higher.limit.TRT"])
    )
  }, error = function(e) {
    res$status <- 500
    list(error = as.character(e$message))
  })
}
