FROM openjdk:17-jdk-slim
LABEL authors="Zuma"
WORKDIR /app
COPY target/discovery-service-*.jar app.jar
EXPOSE 8761
ENTRYPOINT ["java", "-jar", "app.jar"]