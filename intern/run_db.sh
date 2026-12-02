#!/bin/sh
# Mục 4.1.3 – chạy PostgreSQL bằng image có sẵn. Viết lệnh bên dưới.
# Script phải chạy được nhiều lần liên tiếp mà không lỗi.

docker rm -f pg-csv >/dev/null 2>&1 || true

docker run -d \
  --name pg-csv \
  --restart unless-stopped \
  -e POSTGRES_DB=baocao \
  -e POSTGRES_USER=baocao \
  -e POSTGRES_PASSWORD=csv2026 \
  -p 5435:5432 \
  -v pgdata-csv:/var/lib/postgresql/data \
  postgres:15-alpine

i=0
while [ "$i" -lt 30 ]; do
  if docker exec pg-csv pg_isready -U baocao -d baocao >/dev/null 2>&1; then
    break
  fi
  i=$((i + 1))
  sleep 1
done
