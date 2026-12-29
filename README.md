# Retail Sales Analysis with Hive and Spark SQL

Cleans 9,994 US retail sales records, loads them into HDFS, answers two business
questions, and compares query times in Hive (MapReduce) and Spark SQL on a
Google Cloud Hadoop/Spark cluster.

Completed in Spring 2021 for my Master's course ADTA 5240: Harvesting, Storing,
and Retrieving Data.

**Tools:** Apache Hadoop (HDFS), Hive, Spark SQL, Google Cloud, Excel, OpenRefine

## Data cleaning

- Replaced commas in `Product Name` with hyphens, so the comma-delimited Hive table reads correctly
- Restored leading zeros in four-digit zip codes
- Checked state names and zip codes for typos with OpenRefine clustering

The original cleaning was done in Excel and OpenRefine. `scripts/clean_sales_data.py`
was added later to make it repeatable.

## Results

**Top five states**

| State | Sales records | Distinct customers |
|---|---:|---:|
| California | 2,001 | 577 |
| New York | 1,128 | 415 |
| Texas | 985 | 370 |
| Pennsylvania | 587 | 257 |
| Washington | 506 | 224 |

The original query counts sales records, not unique customers. Ranked by
`COUNT(DISTINCT Customer)`, Illinois (237) replaces Washington in fifth place.

**Top ten zip codes by sales**

| Zip code | Total sales (USD) |
|---|---:|
| 10024 | 78,697.18 |
| 10035 | 77,357.89 |
| 10009 | 54,761.50 |
| 94122 | 52,667.47 |
| 10011 | 45,551.60 |
| 98105 | 41,838.01 |
| 98115 | 41,160.91 |
| 19134 | 39,390.29 |
| 32216 | 39,133.33 |
| 90049 | 37,961.01 |

## Hive vs Spark SQL

| Query | Hive | Spark SQL |
|---|---:|---:|
| Top states | 30.49 s | 14.61 s |
| Top zip codes | 1.82 s | 5.77 s |

Spark was about twice as fast on the first query, while Hive was faster on the
second. These are single runs on a small dataset, so they do not show that either
engine is faster in general. Caching and startup costs may affect the times.

![Hive results](images/hive_results.png)
![Spark SQL results](images/spark_results.png)

## How to run

1. The raw and cleaned data files are in `data/`.
2. `python3 scripts/clean_sales_data.py`
3. On the cluster: `bash scripts/load_to_hdfs.sh` (Google Cloud steps: `gcp/README.md`)
4. Set your username in `sql/01_create_table.hql`, then run `beeline -u jdbc:hive2://localhost:10000 -f sql/01_create_table.hql`
5. `beeline -u jdbc:hive2://localhost:10000 -f sql/02_queries.sql`
6. `spark-sql -f sql/02_queries.sql`
