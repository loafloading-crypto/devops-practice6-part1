#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$PROJECT_DIR"

echo "[1/4] Проверка Docker"
command -v docker >/dev/null 2>&1 || { echo "Docker не найден"; exit 1; }
docker info >/dev/null 2>&1 || { echo "Docker daemon недоступен"; exit 1; }

echo "[2/4] Проверка конфигурации"
docker compose config >/dev/null

echo "[3/4] Применение целевого состояния"
docker compose up -d

echo "[4/4] Текущее состояние"
docker compose ps

echo "Готово: http://localhost:8080"
