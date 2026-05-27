FROM tomcat:10.0-jdk17-openjdk-slim
COPY . /usr/local/tomcat/webapps/ROOT/
EXPOSE 8080
CMD ["catalina.sh", "run"]
