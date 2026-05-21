FROM python:3.9

ARG PIP_INDEX_URL
ARG PIP_TRUSTED_HOST
ARG PYTHONUNBUFFERED

ARG builddate
ARG task_adapter_das_ver="task_adapter_das==1.1.0"

LABEL org.cerelabs.build-date="$builddate"
LABEL org.cerelabs.modulename="task_adapter_das"
LABEL org.cerelabs.packages="${task_adapter_das_ver}"
LABEL Maintainer="Harshad Yadav <harshad.yadav.cerelabs@gmail.com>, Karan Bhuchhda <karan.bhuchhda.cerelabs@gmail.com>, Charudatt Palvi <charudatt.palvi@cerelabs.com>"

WORKDIR /Dtect

COPY . /Dtect/

ENV PIP_INDEX_URL=${PIP_INDEX_URL} \
	PIP_TRUSTED_HOST=${PIP_TRUSTED_HOST} \
	PYTHONUNBUFFERED=${PYTHONUNBUFFERED}

RUN pip3 install --no-cache-dir ${task_adapter_das_ver} 

CMD [ "python3", "/usr/local/lib/python3.9/site-packages/task_adapter_das/TaskAdapterDAS.py" ]
