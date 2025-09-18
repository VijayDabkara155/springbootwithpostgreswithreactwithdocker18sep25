#!/bin/bash
set -e

echo "⏳ Waiting for MySQL..."
until nc -z db 3306; do
  sleep 2
done

echo "✅ Starting Spring Boot app..."
exec java -jar target/*.jar

