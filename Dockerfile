# Stage 1: Build the static binary
FROM alpine:latest AS builder

RUN apk add --no-cache \
    autoconf \
    automake \
    alpine-sdk \
    ncurses-dev \
    ncurses-static

RUN mkdir -p /src /usr/lib/kbd/consolefonts /usr/share/consolefonts && \
    wget -O - "https://github.com""/abishekvashok/cmatrix/archive/refs/heads/master.tar.gz" | \
    tar -xz --strip-components=1 -C /src

WORKDIR /src
RUN autoreconf -i && \
    ./configure LDFLAGS="-static" && \
    make

# Stage 2: Minimal runtime image
FROM scratch

LABEL org.opencontainers.image.authors="Khaled"
LABEL org.opencontainers.image.description="Container image for cmatrix"

COPY --from=builder /src/cmatrix /cmatrix
COPY --from=builder /etc/terminfo /etc/terminfo

ENV TERM=xterm-256color
ENTRYPOINT ["/cmatrix"]




