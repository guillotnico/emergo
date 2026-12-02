library(embryogrowth)
library(plumber)

# Cache: modèles tsd ajustés par (espèce, RMU 2023) ---------------------------
.cache <- new.env(parent = emptyenv())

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
