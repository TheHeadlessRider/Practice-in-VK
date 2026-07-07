-- Служебные таблицы JDBC-каталога Iceberg.
-- Начиная с Trino 414+ они больше не создаются автоматически при инициализации
-- каталога (см. https://github.com/trinodb/trino/issues/20419), поэтому создаём вручную.
-- Схема соответствует SchemaVersion.V0 (используется по умолчанию, если не задано
-- iceberg.jdbc-catalog.schema-version=V1) — см. org.apache.iceberg.jdbc.JdbcUtil.

CREATE TABLE IF NOT EXISTS iceberg_tables (
    catalog_name                 VARCHAR(255) NOT NULL,
    table_namespace               VARCHAR(255) NOT NULL,
    table_name                    VARCHAR(255) NOT NULL,
    metadata_location             VARCHAR(1000),
    previous_metadata_location    VARCHAR(1000),
    PRIMARY KEY (catalog_name, table_namespace, table_name)
);

CREATE TABLE IF NOT EXISTS iceberg_namespace_properties (
    catalog_name     VARCHAR(255) NOT NULL,
    namespace        VARCHAR(255) NOT NULL,
    property_key     VARCHAR(255),
    property_value   VARCHAR(1000),
    PRIMARY KEY (catalog_name, namespace, property_key)
);
