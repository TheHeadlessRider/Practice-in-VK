#!/usr/bin/env python3
"""
Health-check всех сервисов mini-Lakehouse.
Запускать из папки проекта после `docker compose up -d` (Python 3, без внешних зависимостей).
"""
import subprocess
import sys
import urllib.request


def check_http(name: str, url: str) -> bool:
    try:
        with urllib.request.urlopen(url, timeout=5) as resp:
            ok = resp.status == 200
            print(f"[{'OK' if ok else 'FAIL'}] {name}: HTTP {resp.status}")
            return ok
    except Exception as e:
        print(f"[FAIL] {name}: {e}")
        return False


def check_postgres() -> bool:
    try:
        result = subprocess.run(
            ["docker", "exec", "postgres", "pg_isready", "-U", "trino", "-d", "iceberg_catalog"],
            capture_output=True, text=True, timeout=10,
        )
        ok = result.returncode == 0
        print(f"[{'OK' if ok else 'FAIL'}] PostgreSQL: {result.stdout.strip() or result.stderr.strip()}")
        return ok
    except Exception as e:
        print(f"[FAIL] PostgreSQL: {e}")
        return False


def check_trino_catalogs() -> bool:
    try:
        result = subprocess.run(
            ["docker", "exec", "trino", "trino", "--execute", "SHOW CATALOGS"],
            capture_output=True, text=True, timeout=20,
        )
        ok = result.returncode == 0 and "iceberg" in result.stdout
        print(f"[{'OK' if ok else 'FAIL'}] Trino catalogs: {result.stdout.strip() or result.stderr.strip()}")
        return ok
    except Exception as e:
        print(f"[FAIL] Trino catalogs: {e}")
        return False


if __name__ == "__main__":
    checks = [
        check_http("Trino /v1/info", "http://localhost:8080/v1/info"),
        check_http("MinIO health", "http://localhost:9000/minio/health/live"),
        check_postgres(),
        check_trino_catalogs(),
    ]
    print()
    if all(checks):
        print("=== Все проверки пройдены ===")
        sys.exit(0)
    else:
        print("=== Есть ошибки, см. выше ===")
        sys.exit(1)
