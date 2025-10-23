# Senior Data Scientist Interview Environment (Simple)

Minimal, fast environment you can run via **Docker** or **micromamba**, with **PostgreSQL** and **JupyterLab**.
Includes: a tiny coding exercise, pytest, and SQL challenges with a seeded DB.

## 1) Quick start — Docker
```bash
docker compose up -d
```
Open:
- JupyterLab → http://localhost:8888 (token: `dev`)
- Adminer → http://localhost:8080 (System: PostgreSQL, Server: `postgres`, User: `ds`, Password: `ds`, DB: `dsdb`)

DB URL (host): `postgresql://ds:ds@localhost:5432/dsdb`

Reset DB (drop volume + re-seed):
```bash
docker compose down -v && docker compose up -d
```

## 2) Quick start — micromamba (local)
```bash
micromamba env create -f environment.yml
micromamba activate sds
# start postgres via docker (recommended)
docker compose up -d postgres adminer
jupyter lab
```

## 3) Layout
```
.
├── docker-compose.yml
├── docker/
│   └── Dockerfile
├── environment.yml
├── .gitignore
├── .env.example
├── notebooks/
│   └── 01_sql_warmup.ipynb
├── src/
│   ├── __init__.py
│   ├── utils/
│   │   └── db.py
│   └── algos/
│       └── two_sum.py
├── tests/
│   └── test_two_sum.py
├── sql/
│   ├── init/
│   │   ├── 01_schema.sql
│   │   └── 02_seed.sql
│   ├── challenges/
│   │   ├── 1_basic.sql
│   │   └── 2_advanced.sql
│   └── queries.sql
└── system-design/
    └── README.md
```

## 4) Use in the interview (10‑minute setup)
1. `docker compose up -d`
2. Open JupyterLab and run `notebooks/01_sql_warmup.ipynb`
3. SQL tasks in `sql/challenges/`
4. Coding in `src/` + run tests with `pytest -q`
5. Push to a **public** GitHub repo at the end.
