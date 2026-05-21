FROM tomcat:9.0-jdk8-adoptopenjdk-openj9

ARG builddate
ARG queryfic_ver="v1.5.1"

RUN mkdir -p /Logs

ADD certificate-folder/*.crt /usr/local/share/ca-certificates
RUN update-ca-certificates 
RUN mkdir -p /temp_image_reference
RUN mkdir -p /knowledge


RUN DEBIAN_FRONTEND=noninteractive apt-get update && \
	apt-get -y install --no-install-recommends curl && \
	rm -rf /var/lib/apt/lists/*

#RUN adduser --disabled-password --gecos '' cerelabs
#RUN adduser cerelabs sudo
#RUN echo '%sudo ALL=(ALL) NOPASSWD:ALL' >> /etc/sudoers


LABEL org.cerelabs.build-date="$builddate"
LABEL org.cerelabs.modulename="queryfic=${queryfic_ver}"
LABEL org.cerelabs.packages=""
LABEL Maintainer="Harshad Yadav <harshad.yadav@cerelabs.com>, Lav Sharma <lav.sharma@cerelabs.com>"

COPY *.war /usr/local/tomcat/webapps/
COPY server.xml /usr/local/tomcat/conf
#USER cerelabs	
#RUN sudo mkdir -p /Dtect/clientdata
#RUN sudo -R 777 /Dtect/clientdata

#RUN cd /usr/local/tomcat/webapps && \
#curl -u shantanu:123 -O http://10.10.1.69/svn/studio/branches/${studio_ver}/release/Studio.war

# HEALTHCHECK --interval=15s --timeout=60s --start-period=60s --retries=3 CMD curl --fail http://localhost:8080/studio/ || exit 1

CMD ["catalina.sh", "run"]
