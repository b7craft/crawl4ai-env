# Makefile for docker compose (crawl4ai)
# Usage examples:
#   make up
#   make logs
#   make pull
#   make restart
#   make sh
#   make URL=https://example.com crawl

SHELL := /bin/bash

# ---- Config ----
COMPOSE_FILES ?= -f docker-compose.yaml
# If you have overrides, do:
# COMPOSE_FILES ?= -f docker-compose.yaml -f docker-compose.override.yaml

ENV_FILE_PATH ?= .llm.env
ENV_FILE      := --env-file $(ENV_FILE_PATH)

DC := docker compose $(COMPOSE_FILES) $(ENV_FILE)

SERVICE ?= crawl4ai

# ---- Phonies ----
.PHONY: help up down restart stop start pull ps logs config sh exec top stats rm-orphans build recreate

help:
	@echo "Targets:"
	@echo "  up            Start services in background"
	@echo "  down          Stop and remove containers/network"
	@echo "  restart       Restart services"
	@echo "  pull          Pull images"
	@echo "  ps            Show status"
	@echo "  logs          Follow logs (SERVICE=$(SERVICE))"
	@echo "  config        Show merged compose config"
	@echo "  sh            Shell into SERVICE=$(SERVICE)"
	@echo "  exec CMD=...  Exec command in SERVICE"
	@echo "  top           Show processes"
	@echo "  stats         Show container stats"
	@echo "  rm-orphans    Remove orphan containers"
	@echo "  recreate      Recreate containers (no deps)"
	@echo "  crawl URL=... Quick crawl test via curl + jq"

up:
	@$(DC) up -d

down:
	@$(DC) down

stop:
	@$(DC) stop

start:
	@$(DC) start

restart:
	@$(DC) restart

pull:
	@$(DC) pull

ps:
	@$(DC) ps

logs:
	@$(DC) logs -f $(SERVICE)

config:
	@$(DC) config

sh:
	@$(DC) exec -it $(SERVICE) sh

exec:
	@if [ -z "$(CMD)" ]; then \
		echo "ERROR: specify CMD, e.g. make exec CMD='ls -la'"; \
		exit 1; \
	fi
	@$(DC) exec -it $(SERVICE) $(CMD)

top:
	@$(DC) top

stats:
	@docker stats --no-stream $$(docker ps --filter "name=$(SERVICE)" --format "{{.Names}}")

rm-orphans:
	@$(DC) down --remove-orphans

recreate:
	@$(DC) up -d --no-deps --force-recreate $(SERVICE)

# Quick API test (requires curl + jq on host)
URL ?= https://example.com
crawl:
	@curl -sS -X POST http://localhost:11235/crawl \
	  -H "Content-Type: application/json" \
	  -d '{"urls":["$(URL)"]}' | jq

