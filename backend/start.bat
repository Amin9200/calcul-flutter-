@echo off
cd /d "%~dp0"
where mvn >nul 2>nul
if %errorlevel%==0 (
  echo Maven found. Starting application on port 8090...
  mvn spring-boot:run
) else (
  where docker >nul 2>nul
  if %errorlevel%==0 (
    echo Maven not found. Trying Docker Compose...
    docker compose up --build
  ) else (
    echo Please install Java 17+ and Maven, or Docker Desktop.
    pause
  )
)
