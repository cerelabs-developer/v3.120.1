FROM python:3.9

ARG PIP_INDEX_URL
ARG PIP_TRUSTED_HOST
ARG PYTHONUNBUFFERED

ARG builddate
ARG notification_helper_ver="notification_helper==1.0.1"


LABEL org.cerelabs.build-date="$builddate"
LABEL org.cerelabs.modulename="notification_helper"
LABEL org.cerelabs.packages="${notification_helper_ver}"
LABEL Maintainer="Harshad Yadav <harshad.yadav.cerelabs@gmail.com>"

WORKDIR /Dtect

COPY . /Dtect/

RUN mkdir -p /Dtect/knowledge /Dtect/temp

ENV PIP_INDEX_URL=${PIP_INDEX_URL} \
	PIP_TRUSTED_HOST=${PIP_TRUSTED_HOST} \
	PYTHONUNBUFFERED=${PYTHONUNBUFFERED}

RUN pip3 install --no-cache-dir ${notification_helper_ver}

CMD [ "python3", "/usr/local/lib/python3.9/site-packages/notification_helper/NotificationHelper.py" ]
