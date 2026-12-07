FROM python:3.13-slim

WORKDIR /article_app

RUN pip install poetry

COPY pyproject.toml poetry.lock ./

RUN poetry config virtualenvs.create false

RUN poetry install --no-interaction --no-root

COPY . .

EXPOSE 8000

CMD ["poetry", "run", "gunicorn", "little_app_for_metrics.wsgi:application", "--bind", "0.0.0.0:8000"]

