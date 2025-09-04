# Includes
include .envs/.mlflow-common
include .envs/.mlflow-dev
include .envs/.postgres
export

# Vars
DOCKER_COMPOSE_RUN  := docker compose run --rm mlflow-server
DOCKER_COMPOSE_EXEC := docker compose exec mlflow-server

# Optional: target-specific var (only for this target)
lock-dependencies: BUILD_POETRY_LOCK := /poetry.lock.build

.PHONY: build up down exec-in lock-dependencies

build:
	# build images
	docker compose build

up:
	# start stack
	docker compose up -d

down:
	# stop stack
	docker compose down

exec-in: up
	# open a shell in the running container (adjust container name if needed)
	docker exec -it local-mlflow-tracking-server bash

lock-dependencies:
	# if a prebuilt lock exists, copy it; otherwise, create one with poetry
	$(DOCKER_COMPOSE_RUN) bash -lc 'if [ -e "$(BUILD_POETRY_LOCK)" ]; then cp "$(BUILD_POETRY_LOCK)" ./poetry.lock; else poetry lock; fi'

   