# daffleshop (dbt mesh consumer)

This dbt project consumes public models from `../jaffleshop`, focusing on order and revenue analytics.

## Quick start

```bash
cd /Users/n45413/dev/daffleshop
source .venv/bin/activate
export DBT_PROFILES_DIR=/Users/n45413/dev/daffleshop/.dbt
dbt deps
dbt run
dbt test
dbt docs generate
```
