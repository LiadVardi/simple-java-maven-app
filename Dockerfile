FROM maven:3.9-eclipse-temurin-21-alpine as builder

COPY src /usr/src/app/src
COPY pom.xml /usr/src/app

RUN mvn -f /usr/src/app/pom.xml clean package

FROM eclipse-temurin:21-jre-alpine

COPY --from=builder /usr/src/app/target/my-app-1.0.0.jar /usr/app/my-app.jar

ENTRYPOINT ["java", "/usr/app/my-app.jar"]
