FROM maven:3.5-jdk-21-alpine as builder

COPY src /usr/src/app/src
COPY pom.xml /usr/src/app

RUN mvn -f /usr/src/app/pom.xml clean package

FROM java:21

COPY --from=builder /usr/src/app/target/my-app-1.0-SNAPSHOT.jar /usr/app/my-app.jar

ENTRYPOINT ["java", "/usr/app/my-app.jar"]
