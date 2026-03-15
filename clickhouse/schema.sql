-- Схема таблицы для ClickHouse
-- Создайте таблицу для хранения логов веб-сервера

-- Пример структуры (необходимо дополнить):
CREATE TABLE IF NOT EXISTS server_logs
(
    -- Используйте подходящие типы данных ClickHouse
    -- Выберите подходящий движок (например, MergeTree)
    -- Укажите ORDER BY для оптимизации запросов
    timestamp DATETIME,
    user_id UInt32,
    endpoint String,
    response_time_ms UInt32,
    status_code UInt16
) ENGINE = MergeTree()
ORDER BY (endpoint, timestamp);
