FROM python:3.9

ARG PIP_INDEX_URL
ARG PIP_TRUSTED_HOST
ARG PYTHONUNBUFFERED

ARG builddate
ARG publish_rabbitmq_message_ver="publish_rabbitmq_message==1.0.0"

LABEL org.cerelabs.build-date="$builddate"
LABEL org.cerelabs.modulename="publish_rabbitmq_message v1.0.0"
LABEL org.cerelabs.packages="${publish_rabbitmq_message_ver}"
LABEL Maintainer="Charudatt Palvi <charudatt.palvi.cerelabs@gmail.com>"

WORKDIR /Dtect

COPY . /Dtect

ENV PIP_INDEX_URL=${PIP_INDEX_URL} \
	PIP_TRUSTED_HOST=${PIP_TRUSTED_HOST} \
	PYTHONUNBUFFERED=${PYTHONUNBUFFERED}

RUN pip3 install --no-cache-dir ${publish_rabbitmq_message_ver}

CMD [ "python3", "/usr/local/lib/python3.9/site-packages/publish_rabbitmq_message/PublishRabbitMQMessage.py" ]


