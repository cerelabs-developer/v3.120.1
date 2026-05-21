FROM python:3.9

ARG PIP_INDEX_URL
ARG PIP_TRUSTED_HOST
ARG PYTHONUNBUFFERED

ARG builddate
ARG billing_management_das_ver="billing_management_das==1.2.0"

LABEL org.cerelabs.build-date="$builddate"
LABEL org.cerelabs.modulename="billing_management_das v1.2.0"
LABEL org.cerelabs.packages="${billing_management_das_ver}"
LABEL Maintainer="Harshad Yadav <harshad.yadav@cerelabs.com>, Charudatt Palvi <charudatt.palvi.cerelabs@gmail.com"

WORKDIR /Dtect

COPY . /Dtect

ENV PIP_INDEX_URL=${PIP_INDEX_URL} \
	PIP_TRUSTED_HOST=${PIP_TRUSTED_HOST} \
	PYTHONUNBUFFERED=${PYTHONUNBUFFERED}

RUN pip3 install --no-cache-dir ${billing_management_das_ver}

CMD [ "python3", "/usr/local/lib/python3.9/site-packages/billing_management_das/BillingManagementDAS.py" ]


