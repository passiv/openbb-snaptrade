FROM python:3.12.16-slim-trixie

# `apt-get upgrade` pulls in Debian security fixes (openssl, perl, util-linux,
# zlib, ...) published after the base image was built.
RUN apt-get update && \
    apt-get upgrade -y && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY requirements.txt .
# pip is only needed to install requirements; drop it so its CVEs don't ship.
RUN pip install --no-cache-dir -r requirements.txt && \
    pip uninstall -y pip

COPY openbb_snaptrade ./openbb_snaptrade

EXPOSE 8069

CMD ["python", "-m", "openbb_snaptrade.app"]
