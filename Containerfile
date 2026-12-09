FROM registry.cloud.college.ucsb.edu/ucsb/rstudio-base:latest

LABEL maintainer="LSIT Systems <lsitops@ucsb.edu>"

USER root

RUN apt update && \
    apt install -y texlive-full lmodern libbz2-dev libgdal-dev nano && \
    apt clean

RUN mamba install -y -c conda-forge libgdal && \
    mamba clean -afy && \
    /usr/local/bin/fix-permissions "${CONDA_DIR}" || true

RUN R -e "install.packages(c('DT','fivethirtyeight','kableExtra','GGally','learnr','mosaic','mosaicCore','mosaicData','network','palmerpenguins','skimr','cherryblossom','Lock5Data','openintro','tidymodels','tidyverse','tidyr','tutorial.helpers','remotes'), repos = 'https://cloud.r-project.org/', Ncpus = parallel::detectCores())"    
RUN R -e "install.packages(c('tutorial.helpers','remotes'), repos = 'https://cloud.r-project.org/', Ncpus = parallel::detectCores())"
RUN R -e 'devtools::install_github("hadley/emo")'

USER $NB_USER



