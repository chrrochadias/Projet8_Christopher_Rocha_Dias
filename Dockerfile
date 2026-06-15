FROM python:3.11-slim

RUN pip install dbt-postgres

WORKDIR /dbt
COPY project8_crd/ /dbt/

RUN mkdir -p /root/.dbt
COPY profiles_prod.yml /root/.dbt/profiles.yml

ENTRYPOINT ["dbt", "run"]