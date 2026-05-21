FROM python:3.9

ARG PIP_INDEX_URL
ARG PIP_TRUSTED_HOST
ARG PYTHONUNBUFFERED

ARG builddate
ARG queryfic_task_manager_ver="queryfic_task_manager==1.1.0"
ARG vib_filter_vectors_lambda_ver="vib_filter_vectors_lambda==1.0.5"
ARG vib_generate_prompt_lambda_ver="vib_generate_prompt_lambda==1.8.0"
ARG vib_generate_summary_prompt_lambda_ver="vib_generate_summary_prompt_lambda==1.0.1"
ARG vib_response_formatter_for_summary_lambda_ver="vib_response_formatter_for_summary_lambda==1.0.1"
ARG vib_response_formatter_lambda_ver="vib_response_formatter_lambda==1.0.5"
ARG vib_search_similarity_vectors_lambda_ver="vib_search_similarity_vectors_lambda==1.0.3"
ARG vib_generate_summary_bullet_prompt_lambda_ver="vib_generate_summary_bullet_prompt_lambda==1.0.1"
ARG vib_filter_and_search_vectors_lambda_ver="vib_filter_and_search_vectors_lambda==1.0.3"
ARG crt_multi_hop_qna_lambda_ver="crt_multi_hop_qna_lambda==1.2.0"

LABEL org.cerelabs.build-date="$builddate"
LABEL org.cerelabs.modulename="queryfic_task_manager v1.1.0"
LABEL org.cerelabs.packages="${queryfic_task_manager_ver} \
	${vib_filter_vectors_lambda_ver} \
	${vib_generate_prompt_lambda_ver} \
	${vib_generate_summary_prompt_lambda_ver} \
	${vib_response_formatter_for_summary_lambda_ver} \
	${vib_response_formatter_lambda_ver} \
	${vib_search_similarity_vectors_lambda_ver} \
	${vib_generate_summary_bullet_prompt_lambda_ver} \
	${vib_filter_and_search_vectors_lambda_ver} \
	${crt_multi_hop_qna_lambda_ver}"
LABEL Maintainer="Ashish Pal <ashish.pal.cerelabs@gmail.com>"

WORKDIR /Dtect

COPY . /Dtect

ENV PIP_INDEX_URL=${PIP_INDEX_URL} \
	PIP_TRUSTED_HOST=${PIP_TRUSTED_HOST} \
	PYTHONUNBUFFERED=${PYTHONUNBUFFERED}

RUN pip3 install typing-extensions==4.5.0 pydantic-core==0.42.0 -i http://10.10.1.59:3141/cerelabs/beta --trusted-host 10.10.1.59

RUN pip3 install --no-cache-dir ${queryfic_task_manager_ver} \
	${vib_filter_vectors_lambda_ver} \
	${vib_generate_prompt_lambda_ver} \
	${vib_generate_summary_prompt_lambda_ver} \
	${vib_response_formatter_for_summary_lambda_ver} \
	${vib_response_formatter_lambda_ver} \
	${vib_search_similarity_vectors_lambda_ver} \
	${vib_generate_summary_bullet_prompt_lambda_ver} \
	${vib_filter_and_search_vectors_lambda_ver} \
	${crt_multi_hop_qna_lambda_ver}

CMD [ "python3", "/usr/local/lib/python3.9/site-packages/queryfic_task_manager/QueryficTaskManager.py" ]


