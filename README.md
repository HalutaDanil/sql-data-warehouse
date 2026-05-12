<div align="center">

# SQL Data Warehouse

**[English](#english) | [Русский](#русский)**

</div>

---

<a name="english"></a>
## 🇬🇧 English

A team project building a data warehouse from scratch: designing layers, handling slowly changing dimensions, and writing analytical queries across historical data.

### What was done

| Task | What & Why |
|------|-----------|
| Warehouse Schema | Designed a layered DWH schema: ODS (operational data store), DDS (detailed data store), and DM (data marts). Separated raw ingestion from analytics. |
| SCD Type 1 | Implemented Slowly Changing Dimension Type 1: overwrite old values with new ones. Simple but loses history. |
| SCD Type 2 | Implemented SCD Type 2: tracked history with `valid_from` / `valid_to` dates. Preserved full historical timeline. |
| ETL Process | Wrote SQL-based ETL to extract from source, transform, and load into DWH layers. Learned data cleaning and deduplication. |
| Analytical Queries | Built reports across time dimensions. Aggregated historical data for trend analysis. |

### Key takeaways
- A **Data Warehouse** is not just a big database — it is a structured system with distinct layers and purposes.
- **SCD Type 2** is the most common pattern for tracking historical changes in dimensions.
- ETL is where most real-world data projects spend their time: cleaning, transforming, and reconciling source data.

### Tech Stack

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?style=flat-square&logo=postgresql&logoColor=white) ![SQL](https://img.shields.io/badge/SQL-336791?style=flat-square)

---

<div align="center">
  <img src="https://capsule-render.vercel.app/api?type=rect&color=0:58a6ff,50:1f6feb,100:0969da&height=2&section=header&text=&fontSize=1"/>
</div>

<a name="русский"></a>
## 🇷🇺 Русский

Командный проект по построению хранилища данных с нуля: проектирование слоёв, обработка медленно меняющихся измерений и написание аналитических запросов по историческим данным.

### Что было сделано

| Задача | Что и зачем |
|--------|-------------|
| Схема хранилища | Спроектирована многослойная схема DWH: ODS (операционное хранилище), DDS (детальное хранилище) и DM (витрины данных). Разделение сырой загрузки и аналитики. |
| SCD Type 1 | Реализовано Slowly Changing Dimension Type 1: перезапись старых значений новыми. Просто, но теряется история. |
| SCD Type 2 | Реализовано SCD Type 2: отслеживание истории через `valid_from` / `valid_to`. Сохранена полная историческая временная линия. |
| ETL-процесс | Написан SQL-based ETL для извлечения из источника, трансформации и загрузки в слои DWH. Изучена очистка и дедупликация данных. |
| Аналитические запросы | Построены отчёты по временным измерениям. Агрегация исторических данных для анализа трендов. |

### Ключевые выводы
- **Хранилище данных** — это не просто большая база, а структурированная система с различными слоями и назначениями.
- **SCD Type 2** — самый распространённый паттерн для отслеживания исторических изменений в измерениях.
- ETL — это то, где реальные проекты данных проводят большую часть времени: очистка, трансформация и сверка исходных данных.

### Стек технологий

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?style=flat-square&logo=postgresql&logoColor=white) ![SQL](https://img.shields.io/badge/SQL-336791?style=flat-square)

---

<div align="center">

*Project from portfolio | Проект из портфолио*

</div>
