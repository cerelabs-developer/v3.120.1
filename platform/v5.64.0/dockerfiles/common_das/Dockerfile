FROM python:3.9

ARG PIP_INDEX_URL
ARG PIP_TRUSTED_HOST
ARG PYTHONUNBUFFERED

ARG builddate
ARG common_das_ver="common_das==1.40.0"

LABEL org.cerelabs.build-date="$builddate"
LABEL org.cerelabs.modulename="common_das v1.40.0"
LABEL org.cerelabs.packages="${common_das_ver}"
LABEL Maintainer="Lav Sharma <lav.sharma@cerelabs.com>, Komal Nerpagar <komal.nerpagar.cerelabs@gmail.com>, Tanay Phatak <tanay.phatak.cerelabs@gmail.com>, Charudatt Palvi <charudatt.palvi.cerelabs@gmail.com>, Karan Bhuchhda <karan.bhuchhda.cerelabs@gmail.com>, Tanisha Chitnis <tanisha.chitnis.cerelabs@gmail.com>, Charudatt Palvi <charudatt.palvi@cerelabs.com>"

RUN mkdir -p /Dtect/temporary
RUN mkdir -p /Dtect/intermediate

WORKDIR /Dtect

COPY . /Dtect

ENV PIP_INDEX_URL=${PIP_INDEX_URL} \
	PIP_TRUSTED_HOST=${PIP_TRUSTED_HOST} \
	PYTHONUNBUFFERED=${PYTHONUNBUFFERED}

RUN pip3 install --no-cache-dir ${common_das_ver}

HEALTHCHECK --interval=15s --timeout=60s --start-period=60s --retries=3 \
	CMD curl --fail http://localhost:5019/health || exit 1

CMD [ "python3", "/usr/local/lib/python3.9/site-packages/common_das/CommonDas.py" ]


