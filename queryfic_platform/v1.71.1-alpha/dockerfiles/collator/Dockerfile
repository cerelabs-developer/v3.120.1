FROM tomcat:9.0-jdk8-adoptopenjdk-openj9

ARG builddate
ARG collator=v1.13.1

ADD certificate-folder/*.crt /usr/local/share/ca-certificates
RUN update-ca-certificates 
RUN mkdir -p /Logs
RUN mkdir -p /tempFolderpath
RUN mkdir -p /knowledge

# RUN DEBIAN_FRONTEND=noninteractive apt-get update && \
# 	apt-get -y install --no-install-recommends curl && \
# 	rm -rf /var/lib/apt/lists/*

RUN sed -i 's|http://|https://|g' /etc/apt/sources.list && \
    DEBIAN_FRONTEND=noninteractive apt-get update && \
    apt-get -y install --no-install-recommends curl && \
    rm -rf /var/lib/apt/lists/*

LABEL org.cerelabs.build-date="$builddate"
LABEL org.cerelabs.modulename="collator=${collator}"
LABEL org.cerelabs.packages=""
LABEL Maintainer="Harshad Yadav <harshad.yadav@cerelabs.com>, Komal Nerpagar <komal.nerpagar.cerelabs@gmail.com>, Lav Sharma <lav.sharma@cerelabs.com>, Charudatt Palvi <charudatt.palvi.cerelabs@gmail.com>"

COPY *.war /usr/local/tomcat/webapps/
COPY server.xml /usr/local/tomcat/conf

CMD ["catalina.sh", "run"]


