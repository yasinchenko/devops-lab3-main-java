# plain.Dockerfile — single-stage build (базовый образ с Maven + JDK)
FROM maven:3.8.5-openjdk-17-slim
WORKDIR /app

# Копируем описание проекта и исходники
COPY pom.xml .
COPY src ./src

# Сборка jar без тестов
RUN mvn -B clean package -DskipTests

# Копируем итоговый jar в рабочую директорию под именем app.jar
RUN cp /app/target/*.jar app.jar

# Точка входа
ENTRYPOINT ["java", "-jar", "app.jar"]
