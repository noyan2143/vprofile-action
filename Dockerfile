FROM maven:3.9-eclipse-temurin-11 AS BUILD_IMAGE
WORKDIR /app
COPY ./ vprofile-project
RUN cd vprofile-project && mvn -B clean install



FROM tomcat:9-jre11
LABEL "Project"="Vprofile"
LABEL "Author"="Imran"
RUN rm -rf /usr/local/tomcat/webapps/*
COPY --from=BUILD_IMAGE vprofile-project/target/vprofile-v2.war /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080
CMD ["catalina.sh", "run"]
