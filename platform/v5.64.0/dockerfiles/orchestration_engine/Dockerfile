FROM python:3.9

ARG PIP_INDEX_URL
ARG PIP_TRUSTED_HOST
ARG PYTHONUNBUFFERED
ARG builddate
ARG orchestration_engine_ver="orchestration-engine==v5.2.1"

LABEL org.cerelabs.build-date="$builddate"
LABEL org.cerelabs.modulename="orchestration_engine"
LABEL org.cerelabs.packages="${orchestration_engine_ver}"
LABEL Maintainer="Harshad Yadav <harshad.yadav.cerelabs@gmail.com>, Karan Bhuchhda <karan.bhuchhda.cerelabs@gmail.com>"

WORKDIR /Dtect

COPY . /Dtect/

RUN chmod +x wait-for-it.sh

ENV PIP_INDEX_URL=${PIP_INDEX_URL} \
    PIP_TRUSTED_HOST=${PIP_TRUSTED_HOST} \
    PYTHONUNBUFFERED=${PYTHONUNBUFFERED}

RUN pip3 install --no-cache-dir ${orchestration_engine_ver}


CMD [ "python3", "/usr/local/lib/python3.9/site-packages/orchestration_engine/OrchestrationEngine.py" ]
