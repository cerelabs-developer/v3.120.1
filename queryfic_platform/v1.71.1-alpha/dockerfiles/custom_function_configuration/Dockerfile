FROM tomcat:9.0-jdk8-adoptopenjdk-openj9

ARG builddate
ARG custom_function_configuration_ver="v1.8.1"

RUN mkdir -p /Logs

ADD certificate-folder/*.crt /usr/local/share/ca-certificates
RUN update-ca-certificates 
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
LABEL org.cerelabs.modulename="CustomFunctionConfiguration=${custom_function_configuration_ver}"
LABEL org.cerelabs.packages=""
LABEL Maintainer="Komal Nerpagar <komal.nerpagar.cerelabs@gmail.com>, Lav Sharma <lav.sharma@cerelabs.com>, Charudatt palvi <charudatt.palvi.cerelabs@gmail.com>"

COPY *.war /usr/local/tomcat/webapps/
COPY server.xml /usr/local/tomcat/conf

CMD ["catalina.sh", "run"]
