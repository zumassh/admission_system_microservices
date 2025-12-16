# Скрипт сборки Docker образов для всех микросервисов
Write-Host "=== Сборка Docker образов для всех микросервисов ===" -ForegroundColor Cyan

# Убедимся, что используем Docker из Minikube
minikube docker-env | Invoke-Expression
Write-Host "Используется Docker daemon от Minikube" -ForegroundColor Green

# Массив сервисов
$services = @(
    "discovery-service",
    "config-service",
    "auth-service",
    "service-management-service",
    "enrollment-service"
)

foreach ($service in $services) {
    Write-Host "Сборка $service..." -ForegroundColor Yellow

    # Проверяем, существует ли папка сервиса
    if (-not (Test-Path "microservices\$service")) {
        Write-Host "  Пропускаем: папка microservices\$service не найдена" -ForegroundColor Red
        continue
    }

    # Переходим в папку сервиса
    Push-Location "microservices\$service"

    # Собираем Maven проект
    Write-Host "  Сборка Maven проекта..." -ForegroundColor Gray
    mvn clean package -DskipTests

    # Собираем Docker образ
    Write-Host "  Сборка Docker образа..." -ForegroundColor Gray
    docker build -t "admission/$service:1.0.0" .

    # Возвращаемся обратно
    Pop-Location

    Write-Host "  ✓ $service собран и упакован в admission/$service:1.0.0" -ForegroundColor Green
}

Write-Host "`n=== Все образы собраны! ===" -ForegroundColor Cyan
Write-Host "Список образов:" -ForegroundColor Cyan
docker images | Select-String "admission/"