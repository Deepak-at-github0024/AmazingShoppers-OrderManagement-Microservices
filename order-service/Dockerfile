FROM eclipse-temurin:21-jre
WORKDIR /app.jar
copy target/*.jar app.jar
EXPOSE 8081
ENTRYPOINT ["java","-jar","app.jar"]