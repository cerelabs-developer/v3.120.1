FROM python:3.9

ARG PIP_INDEX_URL
ARG PIP_TRUSTED_HOST
ARG PYTHONUNBUFFERED
ARG builddate
ARG kmc_ver="kmc==1.0.10"
ARG cms_ver="component_management_service==1.0.10"
ARG kas_ver="kas==1.1.0"


LABEL org.cerelabs.build-date="$builddate"
LABEL org.cerelabs.modulename="knowledge_service"
LABEL org.cerelabs.packages="${kmc_ver}"
LABEL Maintainer="Harshad Yadav <harshad.yadav.cerelabs@gmail.com>, Karan Bhuchhda <karan.bhuchhda.cerelabs@gmail.com>"

WORKDIR /Dtect

COPY run.sh /Dtect/

ENV PIP_INDEX_URL=${PIP_INDEX_URL} \
	PIP_TRUSTED_HOST=${PIP_TRUSTED_HOST} \
	PYTHONUNBUFFERED=${PYTHONUNBUFFERED}

RUN chmod +x run.sh
RUN pip3 install --no-cache-dir ${kmc_ver} \
	${cms_ver} \
	${kas_ver}

HEALTHCHECK --interval=15s --timeout=60s --start-period=60s --retries=3 \
	CMD curl --fail http://localhost:9019/heartbeat || exit 1 \
	&&  curl --fail http://localhost:65001/kmcservice/health/heartbeat || exit 1 \
	&&  curl --fail http://localhost:9516/kas/health/heartbeat || exit 1

CMD [ "bash", "run.sh"]
