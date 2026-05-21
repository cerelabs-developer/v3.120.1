FROM tomcat:8.5.50-jdk8-adoptopenjdk-openj9

ARG builddate
ARG OSS_ver="v5.2.0"
ARG DAS_ver="v5.0.0-beta-1.0.40"

RUN DEBIAN_FRONTEND=noninteractive apt-get update && \
	apt-get -y install --no-install-recommends curl && \
	rm -rf /var/lib/apt/lists/*

RUN mkdir -p /ObjectStore/Logs \
	/ObjectStore/Local_Store \
	/ObjectStore/temp


HEALTHCHECK --interval=15s --timeout=60s --start-period=60s --retries=3 \
	CMD curl --fail http://localhost:8080/ObjectStoreService/webapi/ObjStoreServices/checkOSSHealth || exit 1 \
	&&  curl --fail http://localhost:8080/DataAccessService/webapi/DataAccessService/checkDASHealth || exit 1

LABEL org.cerelabs.build-date="$builddate"
LABEL org.cerelabs.modulename=""
LABEL org.cerelabs.packages="ObjectStoreService=${OSS_ver} \
	DataAccessService=${DAS_ver}"
LABEL Maintainer="Harshad Yadav <harshad.yadav.cerelabs@gmail.com>, Charudatt Palvi <charudatt.palvi@cerelabs.com>"

COPY DataAccessService.war /usr/local/tomcat/webapps/

COPY ObjectStoreService.war /usr/local/tomcat/webapps/

CMD ["catalina.sh", "run"]
