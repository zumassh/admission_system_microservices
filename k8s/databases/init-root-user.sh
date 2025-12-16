#!/bin/bash
# Скрипт для создания пользователя root в PostgreSQL

cat > /docker-entrypoint-initdb.d/init-root.sql << 'EOF'
CREATE USER root WITH SUPERUSER PASSWORD 'root_pass123';

-- CREATE DATABASE root;

ALTER USER root CREATEDB CREATEROLE;

ALTER USER root WITH LOGIN;
EOF

echo "Скрипт создания пользователя root готов"