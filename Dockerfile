FROM ghcr.io/gohugoio/hugo:v0.172.0

USER root
ARG TARGETARCH
ARG DART_SASS_VERSION=1.109.0
RUN case "$TARGETARCH" in \
      amd64) sass_arch=x64 ;; \
      arm64) sass_arch=arm64 ;; \
      *) echo "Unsupported Dart Sass architecture: $TARGETARCH" >&2; exit 1 ;; \
    esac && \
    wget -O /tmp/dart-sass.tar.gz "https://github.com/sass/dart-sass/releases/download/${DART_SASS_VERSION}/dart-sass-${DART_SASS_VERSION}-linux-${sass_arch}-musl.tar.gz" && \
    tar -xzf /tmp/dart-sass.tar.gz -C /opt && \
    rm /tmp/dart-sass.tar.gz
RUN git config --system --add safe.directory /site
WORKDIR /site
ENV PATH="/opt/dart-sass:${PATH}"

COPY package.json package-lock.json ./
RUN npm ci --include=dev

EXPOSE 1313
ENTRYPOINT []
CMD ["hugo", "server", "--bind", "0.0.0.0", "--baseURL", "http://localhost"]

# docker build -t cicd-sig-cybersecurity-hugo-dev .
# docker run --rm -p 1313:1313 -v "$(pwd):/site" -v /site/node_modules cicd-sig-cybersecurity-hugo-dev
