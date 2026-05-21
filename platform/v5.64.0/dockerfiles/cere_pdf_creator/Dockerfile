FROM python:3.9

ARG PIP_INDEX_URL
ARG PIP_TRUSTED_HOST
ARG PYTHONUNBUFFERED

ARG builddate
ARG cere_pdf_creator_ver="cere_pdf_creator==1.1.0"

LABEL org.cerelabs.build-date="$builddate"
LABEL org.cerelabs.modulename="cere_pdf_creator v1.1.0"
LABEL Maintainer="Amish Palkar <amish.palkar.cerelabs@gmail.com>"

WORKDIR /Dtect

COPY . /Dtect

RUN mkdir -p /Dtect/knowledge \
			/temp_folder_path

ENV PIP_INDEX_URL=${PIP_INDEX_URL} \
	PIP_TRUSTED_HOST=${PIP_TRUSTED_HOST} \
	PYTHONUNBUFFERED=${PYTHONUNBUFFERED}

RUN apt-get update && apt-get install -y \
    fonts-noto-core \
    fonts-noto-extra \
    fonts-noto-ui-core \
    fonts-lohit-deva \
    fonts-freefont-ttf \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

RUN pip3 install --no-cache-dir ${cere_pdf_creator_ver}

CMD [ "python3", "/usr/local/lib/python3.9/site-packages/cere_pdf_creator/CerePdfCreator.py" ]