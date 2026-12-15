FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

COPY server.py check_access.py ./
COPY web ./web
COPY docker ./docker

EXPOSE 8776

CMD ["sh", "-c", "python docker/proxy.py 8776 8775 & exec python server.py --data-dir /app/runtime"]
