FROM python:3.9

ARG PIP_INDEX_URL
ARG PIP_TRUSTED_HOST
ARG PYTHONUNBUFFERED

ARG builddate
ARG invoke_lambda_ver="invoke_lambda==1.0.0"
ARG generate_project_data_widget_lambda_ver="generate_project_data_widget_lambda==1.0.1"
ARG preinvocation_for_sop_hygiene_check_lambda_ver="preinvocation_for_sop_hygiene_check_lambda==1.1.0"
ARG generate_semantic_section_widget_lambda_ver="generate_semantic_section_widget_lambda==1.1.0"
ARG sop_guidelines_check_widget_lambda_ver="sop_guidelines_check_widget_lambda==1.0.0"
ARG generate_training_assessment_sheet_widget_lambda_ver="generate_training_assessment_sheet_widget_lambda==1.2.0"
ARG generate_summary_widget_lambda_ver="generate_summary_widget_lambda==1.0.0"
ARG sop_hygiene_check_correction_widget_lambda_ver="sop_hygiene_check_correction_widget_lambda==1.0.1"
ARG generate_chronology_widget_lambda_ver="generate_chronology_widget_lambda==1.0.0"

LABEL org.cerelabs.build-date="$builddate"
LABEL org.cerelabs.modulename="invoke_lambda v1.0.0"
LABEL org.cerelabs.packages="${invoke_lambda_ver}"
LABEL Maintainer="Manali Yadav <manali.yadav@cerelabs.com>, Charudatt Palvi <charudatt.palvi.cerelabs@gmail.com>"

RUN mkdir -p /Dtect/temporary

WORKDIR /Dtect

COPY . /Dtect

ENV PIP_INDEX_URL=${PIP_INDEX_URL} \
	PIP_TRUSTED_HOST=${PIP_TRUSTED_HOST} \
	PYTHONUNBUFFERED=${PYTHONUNBUFFERED}

RUN pip3 install --no-cache-dir ${invoke_lambda_ver} \
	${generate_project_data_widget_lambda_ver} \
	${preinvocation_for_sop_hygiene_check_lambda_ver} \
	${generate_semantic_section_widget_lambda_ver} \
	${sop_guidelines_check_widget_lambda_ver} \
	${generate_training_assessment_sheet_widget_lambda_ver} \
	${generate_summary_widget_lambda_ver} \
	${sop_hygiene_check_correction_widget_lambda_ver} \
	${generate_chronology_widget_lambda_ver}

CMD [ "python3", "/usr/local/lib/python3.9/site-packages/invoke_lambda/InvokeLambda.py" ]


