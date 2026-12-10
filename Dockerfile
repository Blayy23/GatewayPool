FROM tomcat:9.0-jdk21


RUN rm -rf /usr/local/tomcat/webapps/*
COPY ROOT.war /usr/local/tomcat/webapps/ROOT.war

COPY postgresql-42.7.4.jar /usr/local/tomcat/lib/

ENV CATALINA_OPTS="-Dorg.apache.tomcat.util.digester.PROPERTY_SOURCE=org.apache.tomcat.util.digester.EnvironmentPropertySource"

EXPOSE 8080
CMD ["catalina.sh", "run"]
