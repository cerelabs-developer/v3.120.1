FROM python:3.9

ARG PIP_INDEX_URL
ARG PIP_TRUSTED_HOST
ARG PYTHONUNBUFFERED

ARG builddate
ARG ingestion_das_ver="ingestion_das==1.0.3"

LABEL org.cerelabs.build-date="$builddate"
LABEL org.cerelabs.modulename="ingestion_das v1.0.3"
LABEL org.cerelabs.packages="${ingestion_das_ver}"
LABEL Maintainer="Lav Sharma <lav.sharma@cerelabs.com>"

WORKDIR /Dtect

COPY . /Dtect

ENV PIP_INDEX_URL=${PIP_INDEX_URL} \
	PIP_TRUSTED_HOST=${PIP_TRUSTED_HOST} \
	PYTHONUNBUFFERED=${PYTHONUNBUFFERED}

RUN pip3 install --no-cache-dir ${ingestion_das_ver}

CMD [ "python3", "/usr/local/lib/python3.9/site-packages/ingestion_das/IngestionDAS.py" ]


