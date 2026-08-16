FROM ubuntu:24.04

RUN apt-get -q --no-allow-insecure-repositories update \
  && apt-get install --assume-yes --no-install-recommends \
  texlive \
  latexmk \
  make \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /workspace
CMD bash
