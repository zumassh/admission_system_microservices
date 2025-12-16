#!/bin/bash

echo "Создание namespace..."
kubectl create namespace slobodyanyuk-admission-system 2>/dev/null || echo "Namespace уже существует"

echo "Применение конфигураций баз данных..."

echo "1. Применение auth-db..."
kubectl apply -f k8s/databases/auth-db.yaml

echo "2. Применение service-db..."
kubectl apply -f k8s/databases/service-db.yaml

echo "3. Применение enrollment-db..."
kubectl apply -f k8s/databases/enrollment-db.yaml

echo "4. Применение redis..."
kubectl apply -f k8s/infra/redis.yaml

echo "Проверка состояния подов..."
sleep 5
kubectl get pods -n slobodyanyuk-admission-system -w

echo "Проверка PersistentVolumeClaims..."
kubectl get pvc -n slobodyanyuk-admission-system

echo "Проверка сервисов..."
kubectl get svc -n slobodyanyuk-admission-system