# Build and test environment: normal and ThreadSanitizer builds of the benchmark programs, and the sandbox
# in which tests run. Ubuntu 24.04, GCC 13.
FROM ubuntu:24.04
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends \
      gcc g++ make ca-certificates python3 curl git perl unzip xz-utils busybox util-linux file \
      zlib1g-dev libssl-dev liblzma-dev libpcre3-dev \
      autoconf automake libtool pkg-config autoconf-archive autopoint gettext txt2man bear \
    && rm -rf /var/lib/apt/lists/*
# axel needs Autoconf >= 2.72; Ubuntu 24.04 ships 2.71.
RUN cd /tmp && curl -fsSLO https://ftp.gnu.org/gnu/autoconf/autoconf-2.72.tar.xz \
    && echo 'ba885c1319578d6c94d46e9b0dceb4014caafe2490e437a0dbca3f270a223f5a  autoconf-2.72.tar.xz' | sha256sum -c - \
    && tar xf autoconf-2.72.tar.xz && cd autoconf-2.72 && ./configure --prefix=/usr/local >/dev/null \
    && make -s && make -s install && cd /tmp && rm -rf autoconf-2.72*
# Containers run as the host user, who has no passwd entry or home directory inside.
ENV HOME=/tmp
RUN git config --system --add safe.directory '*'
