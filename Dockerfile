FROM maven:latest AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn -B package


FROM eclipse-temurin:21-jre-alpine
RUN apk upgrade --no-cache
COPY --from=build app/target/app.jar .
RUN addgroup -S appgroup && adduser -S appuser -G appgroup
USER appuser
ENTRYPOINT [ "java" ]
CMD [ "-jar", "app.jar" ]