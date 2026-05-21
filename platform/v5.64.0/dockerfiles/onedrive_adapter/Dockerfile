FROM python:3.9

ARG PIP_INDEX_URL
ARG PIP_TRUSTED_HOST
ARG PYTHONUNBUFFERED

ARG builddate
ARG onedrive_adapter_ver="onedrive_adapter==1.1.0"

LABEL org.cerelabs.build-date="$builddate"
LABEL org.cerelabs.modulename="onedrive_adapter v1.1.0"
LABEL org.cerelabs.packages="${onedrive_adapter_ver}"
LABEL Maintainer="Tanisha Chitnis <tanisha.chitnis.cerelabs@gmail.com>"

RUN mkdir -p /Dtect/knowledge
RUN mkdir -p /Dtect/temporary
RUN mkdir -p /Dtect/intermediate

WORKDIR /Dtect

COPY . /Dtect

ENV PIP_INDEX_URL=${PIP_INDEX_URL} \
	PIP_TRUSTED_HOST=${PIP_TRUSTED_HOST} \
	PYTHONUNBUFFERED=${PYTHONUNBUFFERED}

RUN pip3 install --no-cache-dir ${onedrive_adapter_ver}

CMD [ "python3", "/usr/local/lib/python3.9/site-packages/onedrive_adapter/OneDriveAdapter.py" ]
