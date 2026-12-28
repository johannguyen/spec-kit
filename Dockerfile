FROM python:3.14-slim
ENV VIRTUAL_ENV=/opt/spec-kit-venv
ENV PATH="/opt/spec-kit-venv/bin:$PATH"
RUN apt-get update && apt-get install -y --no-install-recommends git bash ca-certificates && rm -rf /var/lib/apt/lists/* \
    && python -m venv "$VIRTUAL_ENV"
WORKDIR /build
COPY . .
RUN python -m pip install --no-cache-dir .
WORKDIR /project
ENTRYPOINT ["specify"]
CMD ["--help"]
