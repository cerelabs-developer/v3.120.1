FROM python:3.9

ARG PIP_INDEX_URL
ARG PIP_TRUSTED_HOST
ARG PYTHONUNBUFFERED

ARG builddate
ARG collator_service_ver="collator_service==1.14.0"

LABEL org.cerelabs.build-date="$builddate"
LABEL org.cerelabs.modulename="collator_service v1.14.0"
LABEL org.cerelabs.packages="${collator_service_ver}"
LABEL Maintainer="Lav Sharma <lav.sharma@cerelabs.com>, Charudatt Palvi <charudatt.palvi@cerelabs.com>"

RUN mkdir -p /Dtect/knowledge
RUN mkdir -p /Dtect/temporary

WORKDIR /Dtect

COPY . /Dtect

ENV PIP_INDEX_URL=${PIP_INDEX_URL} \
	PIP_TRUSTED_HOST=${PIP_TRUSTED_HOST} \
	PYTHONUNBUFFERED=${PYTHONUNBUFFERED}

RUN pip3 install --no-cache-dir -r requirements.txt
# RUN pip3 install --no-cache-dir ${collator_service_ver}

CMD [ "python3", "/usr/local/lib/python3.9/site-packages/collator_service/CollatorService.py" ]


