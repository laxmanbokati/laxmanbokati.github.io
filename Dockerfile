FROM python:3.11-slim

ARG QUARTO_VERSION=1.9.37
ENV PATH="/opt/quarto/bin:${PATH}"

RUN apt-get update && apt-get install -y --no-install-recommends \
        curl ca-certificates \
    && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL -o /tmp/quarto.tar.gz \
        "https://github.com/quarto-dev/quarto-cli/releases/download/v${QUARTO_VERSION}/quarto-${QUARTO_VERSION}-linux-amd64.tar.gz" \
    && mkdir -p /opt/quarto \
    && tar -xzf /tmp/quarto.tar.gz -C /opt/quarto --strip-components=1 \
    && rm /tmp/quarto.tar.gz

RUN pip install --no-cache-dir jupyter nbformat nbclient

WORKDIR /site
EXPOSE 4848
CMD ["quarto", "preview", "--host", "0.0.0.0", "--port", "4848", "--no-browser"]
