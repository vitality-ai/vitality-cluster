# Stack is defined in ../docker-compose.yml (personal root). This Makefile runs it explicitly.
COMPOSE ?= $(shell docker compose version >/dev/null 2>&1 && echo "docker compose" || echo "docker-compose")

.PHONY: up down build logs

up:
	cd .. && $(COMPOSE) -f docker-compose.yml up -d --build

down:
	cd .. && $(COMPOSE) -f docker-compose.yml down

build:
	cd .. && $(COMPOSE) -f docker-compose.yml build

logs:
	cd .. && $(COMPOSE) -f docker-compose.yml logs -f
