#!/usr/bin/env bash
# Health-check всех сервисов mini-Lakehouse.
# Запускать из папки проекта после `docker compose up -d`, дав сервисам ~30-60 сек на старт.

set -uo pipefail
FAIL=0

echo "== Trino (http://localhost:8080/v1/info) =="
if curl -sf http://localhost:8080/v1/info > /dev/null; then
    echo "OK"
else
    echo "FAIL: Trino не отвечает"; FAIL=1
fi

echo
echo "== MinIO (http://localhost:9000/minio/health/live) =="
if curl -sf http://localhost:9000/minio/health/live > /dev/null; then
    echo "OK"
else
    echo "FAIL: MinIO не отвечает"; FAIL=1
fi

echo
echo "== PostgreSQL =="
if docker exec postgres pg_isready -U trino -d iceberg_catalog > /dev/null 2>&1; then
    echo "OK"
else
    echo "FAIL: PostgreSQL не готов"; FAIL=1
fi

echo
echo "== Trino: список каталогов (должен быть iceberg и postgres) =="
if docker exec trino trino --execute "SHOW CATALOGS" 2>/dev/null | grep -q iceberg; then
    docker exec trino trino --execute "SHOW CATALOGS"
    echo "OK"
else
    echo "FAIL: каталог iceberg не найден"; FAIL=1
fi

echo
if [ "$FAIL" -eq 0 ]; then
    echo "=== Все проверки пройдены ==="
else
    echo "=== Есть ошибки, см. выше ==="
fi
exit $FAIL
