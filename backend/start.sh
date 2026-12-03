#!/usr/bin/env bash
cd "$(dirname "$0")"
if command -v mvn >/dev/null 2>&1; then mvn spring-boot:run
elif command -v docker >/dev/null 2>&1; then docker compose up --build
else echo 'Install Java 17+ and Maven, or Docker.'; fi
