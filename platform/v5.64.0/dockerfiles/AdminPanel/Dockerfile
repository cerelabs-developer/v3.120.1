FROM tomcat:9.0-jdk8-adoptopenjdk-openj9

ARG builddate
ARG AdminPanel=v1.3.1

ADD certificate-folder/*.crt /usr/local/share/ca-certificates
RUN update-ca-certificates 
RUN mkdir -p /Logs 

RUN DEBIAN_FRONTEND=noninteractive apt-get update && \
	apt-get -y install --no-install-recommends curl && \
	rm -rf /var/lib/apt/lists/*

LABEL org.cerelabs.build-date="$builddate"
LABEL org.cerelabs.modulename="AdminPanel=${AdminPanel}"
LABEL org.cerelabs.packages=""
LABEL Maintainer="Harshad Yadav <harshad.yadav@cerelabs.com>"

COPY *.war /usr/local/tomcat/webapps/
COPY server.xml /usr/local/tomcat/conf

CMD ["catalina.sh", "run"]


