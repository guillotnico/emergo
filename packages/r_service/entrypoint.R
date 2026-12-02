library(plumber)

cat("[r_service] Démarrage de l'API sur :8000\n")
pr <- plumb("/app/plumber.R")
pr$run(host = "0.0.0.0", port = 8000)
