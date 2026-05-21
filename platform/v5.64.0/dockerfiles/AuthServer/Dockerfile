FROM tomcat:9.0-jdk8-adoptopenjdk-openj9

ARG builddate
ARG AuthServer=v1.3.0

RUN mkdir -p /Logs \
		/QA_MappedFolder \
		/knowledge \
		/Temp \
		/tempfilepath


RUN DEBIAN_FRONTEND=noninteractive apt-get update && \
	apt-get -y install --no-install-recommends curl && \
	rm -rf /var/lib/apt/lists/*

LABEL org.cerelabs.build-date="$builddate"
LABEL org.cerelabs.modulename="AuthServer=${NotesBoard}"
LABEL org.cerelabs.packages=""
LABEL Maintainer="Harshad Yadav <harshad.yadav@cerelabs.com>, Lav Sharma <lav.sharma@cerelabs.com>"

COPY *.war /usr/local/tomcat/webapps/
COPY server.xml /usr/local/tomcat/conf

CMD ["catalina.sh", "run"]


