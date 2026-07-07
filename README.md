# Mini-Lakehouse — Домашнее задание, Этап 1

Локальный мини-стек Data Lakehouse на Docker Compose: Trino + Iceberg + MinIO (S3) + PostgreSQL (метакаталог + демо-OLTP-таблица для федеративного JOIN).

## Схема сервисов

| Сервис    | Роль                                   | Порты                          |
|-----------|----------------------------------------|---------------------------------|
| trino     | SQL-движок, читает Iceberg + Postgres  | 8080 (HTTP UI / API)            |
| minio     | S3-хранилище Iceberg-таблиц            | 9000 (S3 API), 9001 (Web UI)    |
| postgres  | Метакаталог Iceberg (JDBC) + customers | 5432                             |
| mc        | Разовая инициализация бакетов MinIO    | —                                |

Поток данных: `SQL (Trino)` → таблица `iceberg.demo.orders` → файлы Parquet в бакете `warehouse` (MinIO) → метаданные снапшотов в PostgreSQL (JDBC-каталог Iceberg).

## Структура репозитория

```
mini-lakehouse/
├── docker-compose.yml
├── trino/catalog/
│   ├── iceberg.properties      # JDBC-каталог Iceberg + доступ к MinIO (S3)
│   └── postgres.properties     # каталог для JOIN с обычной таблицей Postgres
├── postgres/init/
│   └── 001_customers.sql       # демо-таблица customers, создаётся при первом старте
├── sql/
│   ├── create_table.sql        # CREATE SCHEMA + CREATE TABLE iceberg.demo.orders
│   ├── insert.sql              # загрузка демо-данных
│   ├── select_join.sql         # федеративный JOIN iceberg + postgres
│   └── time_travel.sql         # Time Travel по snapshot_id / timestamp
├── healthcheck/
│   ├── check_all.sh            # health-check всех сервисов (bash + curl)
│   └── check_all.py            # то же самое на Python
└── README.md
```

## Запуск

Требуется Docker Desktop с запущенным Docker Engine.

```bash
cd mini-lakehouse
docker compose up -d
```

Первый запуск качает образы и может занять несколько минут. Дайте сервисам 30-60 секунд после старта, прежде чем проверять health-check.

## Health-check

```bash
bash healthcheck/check_all.sh
# или
python3 healthcheck/check_all.py
```

Ожидаемый результат — везде `OK`, в списке каталогов Trino есть `iceberg` и `postgres`.

Ручная проверка отдельных сервисов:

- Trino: `curl http://localhost:8080/v1/info`
- MinIO: `curl http://localhost:9000/minio/health/live`
- PostgreSQL: `docker exec postgres pg_isready -U trino -d iceberg_catalog`
- MinIO Web UI: http://localhost:9001 (логин/пароль: `minioadmin` / `minioadmin`)
- Trino Web UI: http://localhost:8080

## Выполнение SQL-скриптов

Через Trino CLI внутри контейнера:

```bash
docker exec -it trino trino --file /dev/stdin < sql/create_table.sql
docker exec -it trino trino --file /dev/stdin < sql/insert.sql
docker exec -it trino trino --file /dev/stdin < sql/select_join.sql
docker exec -it trino trino --file /dev/stdin < sql/time_travel.sql
```

Либо интерактивно:

```bash
docker exec -it trino trino
```

и вставлять запросы из файлов вручную (для `time_travel.sql` сначала нужно посмотреть `snapshot_id`/`committed_at` первым запросом, затем раскомментировать и подставить значения во второй).

**Важно про синтаксис Time Travel:** в презентации курса используется запись `FOR SYSTEM_TIME AS OF` — это синтаксис ANSI SQL/SQL Server. Реальный Trino использует `FOR TIMESTAMP AS OF` и `FOR VERSION AS OF`. В `sql/time_travel.sql` используется корректный для Trino синтаксис.

## Что проверяет это задание (чек-лист Этапа 1)

- [ ] Health-check каждого сервиса проходит (`healthcheck/check_all.sh`)
- [ ] `CREATE TABLE ... WITH (type='iceberg')` — выполнено (`sql/create_table.sql`)
- [ ] `INSERT` данных — выполнено (`sql/insert.sql`)
- [ ] `SELECT` с `JOIN` (федеративный запрос Iceberg + PostgreSQL) — выполнено (`sql/select_join.sql`)
- [ ] Time Travel запрос — выполнено (`sql/time_travel.sql`)
- [ ] Скриншот MinIO UI с бакетами `warehouse`/`raw`
- [ ] Скриншот Trino UI с выполненным запросом

## Скриншоты

_Добавьте сюда после запуска:_

1. MinIO UI (localhost:9001) — список бакетов и файлов в `warehouse/demo/orders/`
2. Trino UI (localhost:8080) — вкладка Query с выполненным `select_join.sql`

## Известные ограничения

- Стек рассчитан на локальную разработку/демонстрацию, не на продакшн (пароли в открытом виде, один узел каждого сервиса).
- Версия `trinodb/trino:435` зафиксирована для воспроизводимости; при использовании другой версии некоторые свойства каталога (`hive.s3.*` vs `fs.native-s3.*`) могут отличаться — см. официальную документацию Trino под вашу версию.
