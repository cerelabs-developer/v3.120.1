FROM python:3.9

ARG PIP_INDEX_URL
ARG PIP_TRUSTED_HOST
ARG PYTHONUNBUFFERED

# Install Chrome
RUN apt-get update && apt-get install -y wget gnupg && \
    wget https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb && \
    apt-get install -y ./google-chrome-stable_current_amd64.deb && \
    rm google-chrome-stable_current_amd64.deb && \
    rm -rf /var/lib/apt/lists/*

ARG builddate
ARG web_page_reader_adapter_ver="web_page_reader_adapter==1.0.2"

LABEL org.cerelabs.build-date="$builddate"
LABEL org.cerelabs.modulename="web_page_reader_adapter v1.0.1"
LABEL org.cerelabs.packages="${web_page_reader_adapter_ver}"
LABEL Maintainer="Om Awari <om.awari.cerelabs@gmail.com>"

RUN mkdir -p /Dtect/knowledge
RUN mkdir -p /Dtect/temporary
RUN mkdir -p /Dtect/intermediate

WORKDIR /Dtect

COPY . /Dtect

ENV PIP_INDEX_URL=${PIP_INDEX_URL} \
	PIP_TRUSTED_HOST=${PIP_TRUSTED_HOST} \
	PYTHONUNBUFFERED=${PYTHONUNBUFFERED}

RUN pip3 install --no-cache-dir ${web_page_reader_adapter_ver}

CMD [ "python3", "/usr/local/lib/python3.9/site-packages/web_page_reader_adapter/WebPageReaderAdapter.py" ]


