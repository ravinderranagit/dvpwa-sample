FROM python:alpine3.8

RUN apk add --no-cache wget \
    && wget -O /usr/bin/wait-for https://raw.githubusercontent.com/eficode/wait-for/master/wait-for \
    && chmod +x /usr/bin/wait-for \
    && apk del wget

COPY requirements.txt /tmp

RUN apk add --no-cache --virtual build-deps gcc python3-dev musl-dev \
    && apk add --no-cache postgresql-dev \
    && pip install -r /tmp/requirements.txt \
    && apk del build-deps

RUN rm -rf /tmp/requirements.txt

WORKDIR /app
ADD ./run.py /app
ADD ./sqli /app/sqli
ADD ./config /app/config

# Copa security patch — auto-generated
# Image : python:alpine3.12
# OS    : alpine 3.12.7
# Fixes : 9 packages (libcrypto1.1, libssl1.1, expat, zlib, apk-tools, busybox, ncurses-libs, ncurses-terminfo-base, xz-libs)
# Timestamp : 2026-08-20T04:24:48Z
# Build Number : 157
RUN apk update && apk add --no-cache libcrypto1.1=1.1.1n-r0 libssl1.1=1.1.1n-r0 expat=2.2.10-r0 zlib=1.2.12-r2 apk-tools=2.10.7-r0 busybox=1.31.1-r22 ncurses-libs=6.2_p20200523-r1 ncurses-terminfo-base=6.2_p20200523-r1 xz-libs=5.2.5-r1
