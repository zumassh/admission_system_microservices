# Генерация микросервисов с Spring Boot 3.4.1

$services = @(
    @{
        Name = "config-service"
        Port = 8888
        Dependencies = "config-server,actuator,eureka-discovery-client"
    },
    @{
        Name = "auth-service"
        Port = 8081
        Dependencies = "web,data-jpa,postgresql,security,oauth2-resource-server,data-redis,actuator,config-client,eureka-discovery-client"
    },
    @{
        Name = "service-management-service"
        Port = 8082
        Dependencies = "web,data-jpa,postgresql,actuator,config-client,eureka-discovery-client,openfeign,kafka"
    },
    @{
        Name = "enrollment-service"
        Port = 8083
        Dependencies = "web,data-jpa,postgresql,actuator,config-client,eureka-discovery-client,openfeign,kafka"
    }
)

foreach ($service in $services) {
    Write-Host "Генерация $($service.Name)..." -ForegroundColor Green
    
    $params = @{
        type = "maven-project"
        language = "java"
        bootVersion = "3.4.1"
        baseDir = $service.Name
        groupId = "com.admission"
        artifactId = $service.Name
        name = $service.Name
        description = "$($service.Name) for Admission System"
        packageName = "com.admission.$($service.Name.Replace('-service',''))"
        packaging = "jar"
        javaVersion = "17"
        dependencies = $service.Dependencies
    }
    
    # Формируем URL
    $url = "https://start.spring.io/starter.zip"
    $queryString = ($params.GetEnumerator() | ForEach-Object { "$($_.Key)=$($_.Value)" }) -join '&'
    $fullUrl = "$url?$queryString"
    
    # Скачиваем
    $outputFile = "$($service.Name).zip"
    Invoke-WebRequest -Uri $fullUrl -OutFile $outputFile
    
    # Распаковываем
    if (Test-Path "microservices\$($service.Name)") {
        Remove-Item "microservices\$($service.Name)" -Recurse -Force
    }
    Expand-Archive -Path $outputFile -DestinationPath "microservices\" -Force
    Remove-Item $outputFile
    
    Write-Host "✓ $($service.Name) создан" -ForegroundColor Green
}

Write-Host "=== Все микросервисы сгенерированы! ===" -ForegroundColor Cyan