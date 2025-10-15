# multi-stage.Dockerfile — двухэтапная сборка (builder + легкий рантайм)
# -------- Стадия сборки --------
FROM maven:3.8.5-openjdk-17-slim AS build
WORKDIR /app

COPY pom.xml .
COPY src ./src

RUN mvn -B clean package -DskipTests

# -------- Стадия запуска --------
FROM eclipse-temurin:17.0.14_7-jre-jammy
WORKDIR /app

# Переносим собранный jar с предыдущей стадии
COPY --from=build /app/target/*.jar /app/app.jar

ENTRYPOINT ["java", "-jar", "app.jar"]
