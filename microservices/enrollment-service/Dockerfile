FROM openjdk:17-jdk-slim
LABEL authors="Zuma"
WORKDIR /app
COPY target/enrollment-service-*.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]