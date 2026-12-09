FROM maven:3.9-eclipse-temurin-21-alpine as builder

COPY src /usr/src/app/src
COPY pom.xml /usr/src/app

RUN mvn -f /usr/src/app/pom.xml clean package

FROM eclipse-temurin:21-jre-alpine

COPY --from=builder /usr/src/app/target/my-app-*.jar /usr/app/my-app.jar

ENTRYPOINT ["java", "-jar", "/usr/app/my-app.jar"]
