FROM python:3.9

ARG PIP_INDEX_URL
ARG PIP_TRUSTED_HOST
ARG PYTHONUNBUFFERED

ARG builddate
ARG adapter_data_access_service_ver="adapter_data_access_service==1.0.8"

LABEL org.cerelabs.build-date="$builddate"
LABEL org.cerelabs.modulename="adapter_data_access_service"
LABEL org.cerelabs.packages="${adapter_data_access_service_ver}"
LABEL Maintainer="Harshad Yadav <harshad.yadav.cerelabs@gmail.com>, Tanisha Chitnis <tanisha.chitnis.cerelabs@gmail.com>"

WORKDIR /Dtect

COPY . /Dtect/

ENV PIP_INDEX_URL=${PIP_INDEX_URL} \
	PIP_TRUSTED_HOST=${PIP_TRUSTED_HOST} \
	PYTHONUNBUFFERED=${PYTHONUNBUFFERED}

RUN pip3 install --no-cache-dir ${adapter_data_access_service_ver} 

CMD [ "python3", "/usr/local/lib/python3.9/site-packages//adapter_data_access_service/AdapterDAS.py" ]
