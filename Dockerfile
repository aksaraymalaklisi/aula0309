FROM python:3.12-slim

ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    PIP_NO_CACHE_DIR=1

# O professor não criou uma workdir chamada cacharro.
WORKDIR /cacharro

# Considerado opcional pelo professor, mas é útil
RUN python -m pip install --upgrade pip

COPY requirements.txt .

# Anteriormente, havia --no-cache-dir aqui, mas o professor preferiu usar a variável PIP_NO_CACHE_DIR.
RUN pip install -r requirements.txt

COPY app ./app

EXPOSE 8000

CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]