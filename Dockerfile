FROM ubuntu:26.04

RUN apt-get -q --no-allow-insecure-repositories update \
  && apt-get install --assume-yes --no-install-recommends \
  cmake \
  curl \
  fish \
  g++ \
  gcc \
  gfortran \
  latexdiff \
  latexmk \
  libc6-dev \
  libcurl4-openssl-dev \
  libfontconfig1-dev \
  libfreetype6-dev \
  libfribidi-dev \
  libharfbuzz-dev \
  libjpeg-dev \
  liblapack-dev \
  libopenblas-dev \
  libpng-dev \
  libssl-dev \
  libtiff5-dev \
  libuv1-dev \
  libx11-dev \
  libxml2-dev \
  lmodern \
  make \
  pandoc \
  r-base \
  texlive-base \
  texlive-latex-base \
  texlive-latex-recommended \
  texlive-latex-extra \
  texlive-science \
  texlive-fonts-extra \
  xz-utils \
  zlib1g-dev \
  && rm -rf /var/lib/apt/lists/*

# uv
RUN curl -LsSf https://astral.sh/uv/install.sh | sh

# quarto
ARG QUARTO_VERSION=1.10.18
ARG TARGETARCH
RUN case "${TARGETARCH}" in \
      amd64|arm64) ;; \
      *) echo "Unsupported architecture: ${TARGETARCH}" >&2; exit 1 ;; \
    esac \
    && curl -fsSL -o /tmp/quarto.deb \
      "https://github.com/quarto-dev/quarto-cli/releases/download/v${QUARTO_VERSION}/quarto-${QUARTO_VERSION}-linux-${TARGETARCH}.deb" \
    && dpkg -i /tmp/quarto.deb \
    && rm /tmp/quarto.deb

# renv
# needed to bootstrap installation of other dependencies
RUN R -e "install.packages('renv')"

# alternate method set up R dependencies
# instead of using a volume for the renv cache, you could "bake" your project's dependencies into the image
# ref: https://rstudio.github.io/renv/articles/docker.html
# COPY renv.lock renv.lock
# COPY .Rprofile .Rprofile
# COPY renv/activate.R renv/activate.R
# COPY renv/settings.json renv/settings.json
# RUN R -e "renv::restore()"

WORKDIR /workspace
CMD fish
