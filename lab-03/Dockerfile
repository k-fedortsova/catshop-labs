
FROM python:3.12-slim

WORKDIR /app

RUN useradd --system --uid 10001 --create-home appuser \
    && mkdir -p /data \
    && chown -R appuser:appuser /data

COPY requirements.txt /app/requirements.txt

RUN pip install --no-cache-dir -r requirements.txt

COPY app.py /app/app.py

ENV PORT=8080 \
    PYTHONUNBUFFERED=1 \
    COUNTER_FILE=/data/visits.txt

USER 10001:10001

EXPOSE 8080

CMD ["python", "app.py"]
