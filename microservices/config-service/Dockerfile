FROM openjdk:17-jdk-slim
LABEL authors="Zuma"
WORKDIR /app
COPY target/config-service-*.jar app.jar
EXPOSE 8888
ENTRYPOINT ["java", "-jar", "app.jar"]