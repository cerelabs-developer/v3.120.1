FROM python:3.9

ARG PIP_INDEX_URL
ARG PIP_TRUSTED_HOST
ARG PYTHONUNBUFFERED

ARG builddate
ARG killbill_service_wrapper_ver="killbill_service_wrapper==1.0.0"

LABEL org.cerelabs.build-date="$builddate"
LABEL org.cerelabs.modulename="killbill_service_wrapper v1.0.0"
LABEL org.cerelabs.packages="${killbill_service_wrapper_ver}"
LABEL Maintainer="Harshad Yadav <harshad.yadav@cerelabs.com>"

WORKDIR /Dtect

# COPY . /Dtect

ENV PIP_INDEX_URL=${PIP_INDEX_URL} \
	PIP_TRUSTED_HOST=${PIP_TRUSTED_HOST} \
	PYTHONUNBUFFERED=${PYTHONUNBUFFERED}

RUN pip3 install --no-cache-dir ${killbill_service_wrapper_ver}

CMD [ "python3", "/usr/local/lib/python3.9/site-packages/killbill_service_wrapper/KillbillAPIs.py" ]


