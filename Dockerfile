# ==============================================================================
# Estágio 1: Build da aplicação (Java 21 + Maven)
# ==============================================================================
FROM maven:3.9-eclipse-temurin-21-alpine AS build

WORKDIR /app

COPY pom.xml .
RUN mvn dependency:go-offline -B

COPY src ./src
RUN mvn clean package -DskipTests -B

FROM eclipse-temurin:21-jre-alpine AS runtime

RUN apk add --no-cache tzdata && \
    addgroup -S sigebom && \
    adduser -S sigebom -G sigebom

ENV TZ=America/Sao_Paulo \
    PORT=8080 \
    JAVA_OPTS="-XX:MaxRAMPercentage=75.0 -XX:+UseSerialGC -Djava.security.egd=file:/dev/./urandom"

WORKDIR /app

COPY --from=build --chown=sigebom:sigebom /app/target/*.jar /app/app.jar

USER sigebom

EXPOSE 8080

ENTRYPOINT ["sh", "-c", "exec java $JAVA_OPTS -Dserver.port=${PORT:-8080} -jar /app/app.jar"]