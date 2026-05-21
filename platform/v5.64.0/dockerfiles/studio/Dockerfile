FROM tomcat:9.0-jdk8-adoptopenjdk-openj9

# -------------------------------------------------------
# For python package installation
# -------------------------------------------------------
ARG PIP_INDEX_URL
ARG PIP_TRUSTED_HOST
ARG PYTHONUNBUFFERED

ARG builddate
ARG studio_ver="v5.0.45"
ARG run_bot_ver="run_bot==1.0.2"

RUN mkdir -p /Logs
RUN mkdir -p /EmailTemplate

ADD certificate-folder/*.crt /usr/local/share/ca-certificates
RUN update-ca-certificates 
RUN mkdir -p /readandstorefilepath \
	/Dtect/clientdata \ 
	/Dtect/knowledge

# RUN DEBIAN_FRONTEND=noninteractive apt-get update && \
# 	apt-get -y install --no-install-recommends curl && \
# 	rm -rf /var/lib/apt/lists/*

# -------------------------------------------------------
# Install Required Packages (Python + minimal tools)
# -------------------------------------------------------
RUN apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y \
        python3 \
        python3-pip \
        curl \
    && ln -sf /usr/bin/python3 /usr/bin/python \
    && ln -sf /usr/bin/pip3 /usr/bin/pip \
    && rm -rf /var/lib/apt/lists/*


ENV PIP_INDEX_URL=${PIP_INDEX_URL} \
PIP_TRUSTED_HOST=${PIP_TRUSTED_HOST} \
PYTHONUNBUFFERED=${PYTHONUNBUFFERED}

# -------------------------------------------------------
# Install Python package
# -------------------------------------------------------
RUN pip3 install --no-cache-dir ${run_bot_ver}
#RUN adduser --disabled-password --gecos '' cerelabs
#RUN adduser cerelabs sudo
#RUN echo '%sudo ALL=(ALL) NOPASSWD:ALL' >> /etc/sudoers


LABEL org.cerelabs.build-date="$builddate"
LABEL org.cerelabs.modulename="studio=${studio_ver}"
LABEL org.cerelabs.packages=""
LABEL Maintainer="Harshad Yadav <harshad.yadav.cerelabs@gmail.com>"

COPY *.war /usr/local/tomcat/webapps/
COPY data/EmailTemplate/*.html /EmailTemplate/
COPY server.xml /usr/local/tomcat/conf
#USER cerelabs	
#RUN sudo mkdir -p /Dtect/clientdata
#RUN sudo -R 777 /Dtect/clientdata

#RUN cd /usr/local/tomcat/webapps && \
#curl -u shantanu:123 -O http://10.10.1.69/svn/studio/branches/${studio_ver}/release/Studio.war

# HEALTHCHECK --interval=15s --timeout=60s --start-period=60s --retries=3 CMD curl --fail http://localhost:8080/studio/ || exit 1

# CMD ["catalina.sh", "run"]
# -------------------------------------------------------
# Startup Script
# -------------------------------------------------------
COPY start_studio.sh /start_studio.sh
RUN chmod +x /start_studio.sh

# -------------------------------------------------------
# Entry Point
# -------------------------------------------------------
ENTRYPOINT ["/start_studio.sh"]
