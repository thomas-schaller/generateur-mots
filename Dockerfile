# syntax=docker/dockerfile:1
FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /workspace
COPY pom.xml ./
COPY word-generator-domain ./word-generator-domain
COPY word-generator-application ./word-generator-application
COPY word-generator-infrastructure ./word-generator-infrastructure
COPY word-generator-bootstrap ./word-generator-bootstrap
RUN --mount=type=cache,target=/root/.m2 mvn -B -ntp -DskipTests package

FROM eclipse-temurin:21-jre-alpine
RUN apk add --no-cache curl && addgroup -g 10001 app && adduser -D -u 10001 -G app app
WORKDIR /app
COPY --from=build /workspace/word-generator-bootstrap/target/word-generator-bootstrap-1.0.0-SNAPSHOT.jar app.jar
COPY --chown=10001:10001 categories/ /app/categories/
ENV SERVER_PORT=8080 WORD_GENERATOR_PATH=/app/categories
USER 10001:10001
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=5s --start-period=30s --retries=5 CMD curl -fsS http://localhost:8080/api/words/categories || exit 1
ENTRYPOINT ["java", "-jar", "/app/app.jar"]
