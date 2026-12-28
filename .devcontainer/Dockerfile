FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

ARG DEBIAN_FRONTEND=noninteractive
ARG SJASMPLUS_VERSION=1.24.1
ARG Z88DK_VERSION=2.5

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        bison \
        build-essential \
        ca-certificates \
        cpanminus \
        curl \
        dos2unix \
        fuse-emulator-sdl \
        gdb \
        git \
        imagemagick \
        libboost-dev \
        libgmp-dev \
        libxml2-dev \
        m4 \
        openjdk-21-jdk \
        pasmo \
        pkg-config \
        python3-venv \
        ragel \
        re2c \
        sdcc \
        sdcc-ucsim \
        subversion \
        texi2html \
        texinfo \
        flex \
        xauth \
        xvfb \
        z80dasm \
        zlib1g-dev \
    && rm -rf /var/lib/apt/lists/*

RUN python3 -m venv /opt/skoolkit \
    && /opt/skoolkit/bin/pip install --no-cache-dir skoolkit==10.2

RUN curl -fsSL --retry 5 \
        "https://github.com/z00m128/sjasmplus/releases/download/v${SJASMPLUS_VERSION}/sjasmplus-${SJASMPLUS_VERSION}-src.tar.xz" \
        -o /tmp/sjasmplus.tar.xz \
    && mkdir -p /tmp/sjasmplus \
    && tar -xJf /tmp/sjasmplus.tar.xz --strip-components=1 -C /tmp/sjasmplus \
    && make -C /tmp/sjasmplus -j"$(nproc)" \
    && make -C /tmp/sjasmplus install \
    && rm -rf /tmp/sjasmplus /tmp/sjasmplus.tar.xz

RUN curl -fsSL --retry 5 \
        "https://github.com/z88dk/z88dk/releases/download/v${Z88DK_VERSION}/z88dk-src-${Z88DK_VERSION}.tgz" \
        -o /tmp/z88dk.tgz \
    && mkdir -p /opt/z88dk \
    && tar -xzf /tmp/z88dk.tgz --strip-components=1 -C /opt/z88dk \
    && rm /tmp/z88dk.tgz \
    && cpanm --notest --local-lib=/opt/perl5 local::lib Modern::Perl Template::Plugin::YAML \
    && eval "$(perl -I/opt/perl5/lib/perl5 -Mlocal::lib=/opt/perl5)" \
    && cd /opt/z88dk \
    && MAKE_CONCURRENCY="-j$(nproc)" ./build.sh -l \
    && make install-clean bins-clean

ENV PATH="/opt/skoolkit/bin:/opt/z88dk/bin:${PATH}" \
    ZCCCFG="/opt/z88dk/lib/config/"

COPY spectrum-screenshot.sh /usr/local/bin/spectrum-screenshot
RUN chmod 0755 /usr/local/bin/spectrum-screenshot