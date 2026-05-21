FROM python:3.9

ARG PIP_INDEX_URL
ARG PIP_TRUSTED_HOST
ARG PYTHONUNBUFFERED

ARG builddate
ARG conversation_service_ver="conversation_service==1.13.0"

LABEL org.cerelabs.build-date="$builddate"
LABEL org.cerelabs.modulename="conversation_service v1.13.0"
LABEL org.cerelabs.packages="${conversation_service_ver}"
LABEL Maintainer="Harshad Yadav <harshad.yadav@cerelabs.com>, Karan Bhuchhda <karan.bhuchhda.cerelabs@gmail.com>, Anamay Potdar <anamay.potdar.cerelabs@gmail.com>"

WORKDIR /Dtect

COPY . /Dtect

ENV PIP_INDEX_URL=${PIP_INDEX_URL} \
	PIP_TRUSTED_HOST=${PIP_TRUSTED_HOST} \
	PYTHONUNBUFFERED=${PYTHONUNBUFFERED}

RUN pip3 install --no-cache-dir ${conversation_service_ver}

CMD [ "python3", "/usr/local/lib/python3.9/site-packages/conversation_service/ConversationService.py" ]


