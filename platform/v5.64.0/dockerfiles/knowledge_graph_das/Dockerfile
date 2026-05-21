FROM python:3.9

ARG PIP_INDEX_URL
ARG PIP_TRUSTED_HOST
ARG PYTHONUNBUFFERED

ARG builddate
ARG knowledge_graph_das_ver="knowledge_graph_das==1.3.0"

LABEL org.cerelabs.build-date="$builddate"
LABEL org.cerelabs.modulename="knowledge_graph_das v1.3.0"
LABEL Maintainer="Lav Sharma <lav.sharma@cerelabs.com>, Komal Nerpagar <komal.nerpagar.cerelabs@gmail.com>"

WORKDIR /Dtect

COPY . /Dtect

ENV PIP_INDEX_URL=${PIP_INDEX_URL} \
	PIP_TRUSTED_HOST=${PIP_TRUSTED_HOST} \
	PYTHONUNBUFFERED=${PYTHONUNBUFFERED}

RUN pip3 install --no-cache-dir ${knowledge_graph_das_ver}

CMD [ "python3", "/usr/local/lib/python3.9/site-packages/knowledge_graph_das/KnowledgeGraphDas.py" ]


