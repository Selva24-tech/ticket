FROM python:3.12-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY app.py .
COPY templates/ templates/

ENV DB_PATH=/data/bookings.db
EXPOSE 8089

CMD ["gunicorn", "--bind", "0.0.0.0:8089", "--workers", "2", "app:app"]
