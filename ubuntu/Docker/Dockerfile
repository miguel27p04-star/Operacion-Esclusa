FROM python:3.12-slim

WORKDIR /app

RUN groupadd -g 10001 appuser && \
    useradd -u 10001 -g 10001 -M -s /usr/sbin/nologin appuser && \
    mkdir -p /data && \
    chown appuser:appuser /data

COPY app.py /app/app.py

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

USER 10001:10001

EXPOSE 8080

CMD ["python", "app.py"]
