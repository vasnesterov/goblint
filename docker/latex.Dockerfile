# TeX Live with the ACM article class, for building the report (report/build.sh).
FROM ubuntu:24.04
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends \
      texlive-latex-recommended texlive-latex-extra texlive-fonts-recommended texlive-fonts-extra \
      texlive-publishers texlive-pictures texlive-science texlive-bibtex-extra latexmk poppler-utils \
    && rm -rf /var/lib/apt/lists/*
# acmart's font set-up loads binhex.tex, which lives in the plain-generic collection.
RUN apt-get update && apt-get install -y --no-install-recommends texlive-plain-generic \
    && rm -rf /var/lib/apt/lists/*
