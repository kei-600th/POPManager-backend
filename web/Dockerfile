FROM python:3.11-slim

WORKDIR /code

# uv + netcat をインストール
RUN apt-get update && \
    apt-get install -y netcat-openbsd && \
    rm -rf /var/lib/apt/lists/* && \
    pip install --upgrade pip && \
    pip install uv

# pyproject.toml を先にコピーして依存関係だけ先に解決（キャッシュ効かせるため）
COPY pyproject.toml .
RUN uv pip install -r pyproject.toml --system

# Djangoコードをコピー
COPY ./myproject /code/myproject

WORKDIR /code/myproject
