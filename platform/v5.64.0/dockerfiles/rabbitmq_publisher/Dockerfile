FROM python:3.9

ARG PIP_INDEX_URL
ARG PIP_TRUSTED_HOST
ARG PYTHONUNBUFFERED

ARG builddate

ARG rabbitmq_publisher_ver="rabbitmq_publisher==5.1.0"
ARG default_decide_transactions_ver="default_decide_transactions_lambda==1.0.0"

LABEL org.cerelabs.build-date="$builddate"
LABEL org.cerelabs.modulename="rabbitmq_publisher"
LABEL org.cerelabs.packages="${rabbitmq_publisher_ver}"
LABEL Maintainer="Harshad Yadav <harshad.yadav.cerelabs@gmail.com>"

WORKDIR /Dtect

COPY start.sh /Dtect/

RUN chmod +x ./start.sh

ENV PIP_INDEX_URL=${PIP_INDEX_URL} \
	PIP_TRUSTED_HOST=${PIP_TRUSTED_HOST} \
	PYTHONUNBUFFERED=${PYTHONUNBUFFERED}

RUN	pip3 install --no-cache-dir ${rabbitmq_publisher_ver} ${default_decide_transactions_ver}

CMD [ "bash", "start.sh"]
