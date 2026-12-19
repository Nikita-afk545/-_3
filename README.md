# ДЗ 3: Базовый SQL, DDL/Блокировки и Edge Cases

## Описание
Домашняя работа по семинару 3. Включает 10 базовых SQL-запросов (DML),
практический эксперимент с блокировками в PostgreSQL (Docker + две сессии psql)
и описание проблем `DEFAULT VALUE`.

## Состав репозитория

| Файл | Что внутри |
|---|---|
| `queries_basic.sql` | 10 SQL-запросов: 3 с фильтрацией/сортировкой, 3 с агрегацией, 4 с JOIN |
| `compose.yaml` | Конфигурация PostgreSQL 16 в Docker (`container_name: postgres-db`, БД `demo`) |
| `01_lock_wait.png` | Скриншот: `ALTER TABLE` зависает, пока первая сессия держит транзакцию |
| `02_lock_resolved.png` | Скриншот: команда `ALTER TABLE` выполняется после `COMMIT` |
