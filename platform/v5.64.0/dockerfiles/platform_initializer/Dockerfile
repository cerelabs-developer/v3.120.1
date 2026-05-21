FROM python:3.9-slim

ARG PIP_INDEX_URL
ARG PIP_TRUSTED_HOST
ARG PYTHONUNBUFFERED
ARG builddate
ARG platform_initializer_ver="platform_initializer==5.0.4"


LABEL org.cerelabs.build-date="$builddate"
LABEL org.cerelabs.modulename="platform_initializer"
LABEL org.cerelabs.packages="${platform_initializer_ver}"
LABEL Maintainer="Harshad Yadav <harshad.yadav.cerelabs@gmail.com>"

WORKDIR /Dtect

COPY . /Dtect/

ENV PIP_INDEX_URL=${PIP_INDEX_URL} \
    PIP_TRUSTED_HOST=${PIP_TRUSTED_HOST} \
    PYTHONUNBUFFERED=${PYTHONUNBUFFERED}

RUN pip3 install --no-cache-dir ${platform_initializer_ver}

CMD [ "python3", "/usr/local/lib/python3.9/site-packages/platform_initializer/PlatformInitializer.py" ]
