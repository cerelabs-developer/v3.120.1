FROM python:3.9

ARG PIP_INDEX_URL
ARG PIP_TRUSTED_HOST
ARG PYTHONUNBUFFERED

ARG builddate
ARG dtectapi_ver="d-tect_api==5.1.1"
ARG default_decide_transactions_ver="default_decide_transactions_lambda==1.0.0"

LABEL org.cerelabs.build-date="$builddate"
LABEL org.cerelabs.modulename="dtectapi"
LABEL org.cerelabs.packages="${dtectapi_ver}"
LABEL Maintainer="Harshad Yadav <harshad.yadav.cerelabs@gmail.com>, Karan Bhuchhda <karan.bhuchhda.cerelabs@gmail.com>"

WORKDIR /Dtect

COPY . /Dtect/

ENV PIP_INDEX_URL=${PIP_INDEX_URL} \
	PIP_TRUSTED_HOST=${PIP_TRUSTED_HOST} \
	PYTHONUNBUFFERED=${PYTHONUNBUFFERED}

RUN pip3 install --no-cache-dir ${dtectapi_ver} ${default_decide_transactions_ver} \
	fastapi-utils==0.2.1

CMD [ "python3", "/usr/local/lib/python3.9/site-packages/dtect_api/main.py" ]
