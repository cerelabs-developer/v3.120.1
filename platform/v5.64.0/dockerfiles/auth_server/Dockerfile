FROM python:3.9

ARG PIP_INDEX_URL
ARG PIP_TRUSTED_HOST
ARG PYTHONUNBUFFERED

ARG builddate
ARG auth_server_ver="auth_server==2.5.0"

LABEL org.cerelabs.build-date="$builddate"
LABEL org.cerelabs.modulename="auth_server v2.5.0"
LABEL Maintainer="Harshad Yadav <harshad.yadav@cerelabs.com>, Lav Sharma <lav.sharma@cerelabs.com>, Charudatt Palvi <charudatt.palvi@cerelabs.com>"

WORKDIR /Dtect

COPY . /Dtect

ENV PIP_INDEX_URL=${PIP_INDEX_URL} \
	PIP_TRUSTED_HOST=${PIP_TRUSTED_HOST} \
	PYTHONUNBUFFERED=${PYTHONUNBUFFERED}

RUN pip3 install --no-cache-dir ${auth_server_ver}

CMD [ "python3", "/usr/local/lib/python3.9/site-packages/auth_server/AuthServer.py" ]


