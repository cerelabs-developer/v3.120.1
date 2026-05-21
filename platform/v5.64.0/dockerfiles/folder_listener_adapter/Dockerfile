FROM python:3.9

ARG PIP_INDEX_URL
ARG PIP_TRUSTED_HOST
ARG PYTHONUNBUFFERED

ARG builddate
ARG folder_listener_adapter_ver="folder_listener_adapter==1.3.0"

ARG create_content_lambda_ver="create_content_lambda==1.0.0"
ARG invoke_task_adapter_lambda_ver="invoke_task_adapter_lambda==1.0.0"

LABEL org.cerelabs.build-date="$builddate"
LABEL org.cerelabs.modulename="folder_listener_adapter v1.3.0"
LABEL org.cerelabs.packages="${folder_listener_adapter_ver}"
LABEL Maintainer="Lav Sharma <lav.sharma@cerelabs.com>"

WORKDIR /Dtect

COPY . /Dtect

ENV PIP_INDEX_URL=${PIP_INDEX_URL} \
	PIP_TRUSTED_HOST=${PIP_TRUSTED_HOST} \
	PYTHONUNBUFFERED=${PYTHONUNBUFFERED}

RUN pip3 install --no-cache-dir ${folder_listener_adapter_ver} \
	${create_content_lambda_ver} \
	${invoke_task_adapter_lambda_ver}

CMD [ "python3", "/usr/local/lib/python3.9/site-packages/folder_listener_adapter/FolderListenerAdapter.py" ]


