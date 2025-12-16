# Упрощенный деплой в Minikube
Write-Host "=== Деплой системы в Minikube ===" -ForegroundColor Cyan

# 1. Включим Docker из Minikube
minikube docker-env | Invoke-Expression

# 2. Соберем простые образы (без сборки Java)
$services = @(
    @{Name="discovery"; Port="8761"},
    @{Name="config"; Port="8888"},
    @{Name="auth"; Port="8081"},
    @{Name="service-management"; Port="8082"},
    @{Name="enrollment"; Port="8083"}
)

foreach ($svc in $services) {
    Write-Host "Создание образа для $($svc.Name)-service..." -ForegroundColor Yellow

    # Создаем простой Dockerfile
    @"
FROM openjdk:17-jdk-slim
WORKDIR /app
RUN echo 'public class App { public static void main(String[] args) { System.out.println("$($svc.Name)-service starting..."); } }' > App.java && javac App.java
EXPOSE $($svc.Port)
CMD ["java", "App"]
"@ | Out-File -FilePath "Dockerfile-$($svc.Name).tmp" -Encoding UTF8

    docker build -t "admission/$($svc.Name)-service:1.0.0" -f "Dockerfile-$($svc.Name).tmp" .
    Remove-Item "Dockerfile-$($svc.Name).tmp"
}

Write-Host "`n=== Образы созданы! ===" -ForegroundColor Green
docker images | Select-String "admission/"

Write-Host "`nДля запуска создайте K8s манифесты или используйте готовые" -ForegroundColor Yellow