# Multi-arch image for the standalone deployment and the Home Assistant app.
# uv only exports the lockfile and builds the wheel; it never ends up in the final
# image. A named stage (not an inline --mount image) so Dependabot bumps it.
FROM ghcr.io/astral-sh/uv:0.13.14 AS uv

FROM python:3.15-slim AS build
WORKDIR /src
COPY pyproject.toml uv.lock README.md LICENSE ./
COPY src ./src
RUN --mount=from=uv,source=/uv,target=/bin/uv \
    mkdir /wheels \
    && uv export --frozen --no-dev --no-emit-project --output-file /wheels/requirements.txt \
    && uv build --wheel --out-dir /wheels

FROM python:3.15-slim
# Release version (CalVer YYYY.M.N), passed in by the release workflow.
ARG VERSION=dev
LABEL org.opencontainers.image.title="VMware Disk Health" \
      org.opencontainers.image.description="SMART and SSD health monitoring for VMware ESXi hosts" \
      org.opencontainers.image.source="https://github.com/steiner-dominik/vmware-disk-health" \
      org.opencontainers.image.licenses="MIT" \
      org.opencontainers.image.version="${VERSION}"

# Home Assistant writes /data/options.json as root without changing the
# container user, so the app runs as root; dropping privileges would leave it
# unable to read its own configuration.
# Dependencies come straight from uv.lock with --require-hashes, so a tampered or
# substituted package fails the build; the app wheel itself adds no dependencies.
COPY --from=build /wheels /wheels
RUN pip install --no-cache-dir --require-hashes -r /wheels/requirements.txt \
    && pip install --no-cache-dir --no-deps /wheels/*.whl \
    && rm -rf /wheels

ENV VDH_DATA_DIR=/data \
    PYTHONUNBUFFERED=1 \
    APP_VERSION=${VERSION}
VOLUME ["/data"]
EXPOSE 8080

HEALTHCHECK --interval=60s --timeout=10s --start-period=20s --retries=3 \
    CMD python -c "import urllib.request,sys; sys.exit(0 if urllib.request.urlopen('http://127.0.0.1:8080/healthz', timeout=5).status == 200 else 1)"

ENTRYPOINT ["vmware-disk-health"]
CMD ["serve", "--bind", "0.0.0.0", "--port", "8080"]
