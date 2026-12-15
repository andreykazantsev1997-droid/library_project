FROM python:3.12-slim

WORKDIR /app

# Установка системных зависимостей
RUN apt-get update \
    && apt-get install -y gcc libpq-dev \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

# Создаем и даем права на директорию для статических файлов
RUN mkdir -p /app/staticfiles && chmod -R 755 /app/staticfiles

EXPOSE 8000

CMD ["sh", "-c", "python manage.py collectstatic --noinput && gunicorn config.wsgi:application --bind 0.0.0.0:8000"]




# # Указываем базовый образ
#
# FROM python:3.12-slim
#
# # Устанавливаем рабочую директорию в контейнере
# WORKDIR /app
#
# # Устанавливаем зависимости системы
# RUN apt-get update \
#     && apt-get install -y gcc libpq-dev \
#     && apt-get clean \
#     && rm -rf /var/lib/apt/lists/*
#
# # Копируем файл с зависимостями
# COPY requirements.txt ./
# # Устанавливаем зависимости Python
# RUN pip install --no-cache-dir -r requirements.txt
#
# # Копируем остальные файлы проекта в контейнер
# COPY . .
#
# # Определяем переменные окружения
# ENV SECRET_KEY = "django-insecure-z5^6y6=0t*e#nya#6oj3nubvk+5j4!5q@eu(4dw9par-7kt96*"
# ENV CELERY_BROKER_URL="redis://redis:6379/0"
# ENV CELERY_BACKEND="redis://redis:6379/0"
#
# # Создаем директорию для медиафайлов
# RUN mkdir -p /app/media
#
# # Открываем порт 8000 для взаимодействия с приложением
# EXPOSE 8000
#
# # Определяем команду для запуска приложения
# CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]