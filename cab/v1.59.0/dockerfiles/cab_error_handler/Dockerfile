FROM python:3.9

ARG PIP_INDEX_URL
ARG PIP_TRUSTED_HOST
ARG PYTHONUNBUFFERED

ARG builddate
ARG cab_error_handler_ver="cab_error_handler==2.0.0"


LABEL org.cerelabs.build-date="$builddate"
LABEL org.cerelabs.modulename="cab_error_handler"
LABEL org.cerelabs.packages="${cab_error_handler_ver}"
LABEL Maintainer="Harshad Yadav <harshad.yadav@cerelabs.com>"

WORKDIR /Dtect

COPY . /Dtect/

RUN mkdir -p /Dtect/knowledge

ENV PIP_INDEX_URL=${PIP_INDEX_URL} \
	PIP_TRUSTED_HOST=${PIP_TRUSTED_HOST} \
	PYTHONUNBUFFERED=${PYTHONUNBUFFERED}

RUN pip3 install --no-cache-dir ${cab_error_handler_ver}

CMD ["python3", "/usr/local/lib/python3.9/site-packages/cab_error_handler/CABErrorHandler.py" ]