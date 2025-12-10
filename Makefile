.PHONY: help install dev build build-nocache up down logs

help:
	@echo "Comandos disponibles:"
	@echo "  make install        - Instalar dependencias en local"
	@echo "  make dev            - Levantar FastAPI local (sin Docker)"
	@echo "  make build          - Construir imagen Docker usando caché"
	@echo "  make build-nocache  - Construir imagen Docker sin caché + levantar contenedor"
	@echo "  make up             - Levantar stack con docker-compose"
	@echo "  make down           - Bajar stack"
	@echo "  make logs           - Ver logs del contenedor"

install:
	pip install -r requirements.txt

dev:
	uvicorn app.main:app --reload

build:
	docker build -t convoc-agent-api:latest .

build-nocache:
	docker-compose down
	docker build --no-cache -t convoc-agent-api:latest .
	docker-compose up --build -d

up:
	docker-compose up --build -d

down:
	docker-compose down

logs:
	docker logs -f convoc-agent-api
