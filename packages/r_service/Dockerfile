FROM rocker/r-ver:4.4.1

# Deps système pour embryogrowth + chain (deSolve, ggplot2, optimx, HelpersMG).
# cmake      -> s2
# libudunits2-dev -> units (dep indirecte via sf)
# libwebp-dev     -> ragg (ggplot2 moderne)
# libnlopt-dev    -> nloptr (via optimx)
# libgdal/geos/proj-dev -> sf (dep via HelpersMG probablement)
RUN apt-get update && apt-get install -y --no-install-recommends \
    cmake \
    pkg-config \
    libcurl4-openssl-dev \
    libssl-dev \
    libsodium-dev \
    libxml2-dev \
    libfontconfig1-dev \
    libharfbuzz-dev \
    libfribidi-dev \
    libfreetype6-dev \
    libpng-dev \
    libtiff5-dev \
    libjpeg-dev \
    libwebp-dev \
    libudunits2-dev \
    libgdal-dev \
    libgeos-dev \
    libproj-dev \
    libnlopt-dev \
    gfortran \
    && rm -rf /var/lib/apt/lists/*

# IMPORTANT : pas de dependencies=TRUE.
# Le défaut (Depends + Imports + LinkingTo) suffit et évite shiny/testthat/rmarkdown
# et autres Suggests qui n'ont aucun sens pour un service headless.
RUN R --vanilla -e " \
    options(Ncpus = parallel::detectCores()); \
    install.packages(c('plumber', 'embryogrowth'), \
                     repos='https://cloud.r-project.org/'); \
    ok_p <- requireNamespace('plumber', quietly=TRUE); \
    ok_e <- requireNamespace('embryogrowth', quietly=TRUE); \
    cat('[install check] plumber=', ok_p, ' embryogrowth=', ok_e, '\n'); \
    if (!ok_p || !ok_e) stop('Install R failed; see logs above') \
"

WORKDIR /app
COPY plumber.R /app/plumber.R
COPY entrypoint.R /app/entrypoint.R

EXPOSE 8000

CMD ["Rscript", "/app/entrypoint.R"]
