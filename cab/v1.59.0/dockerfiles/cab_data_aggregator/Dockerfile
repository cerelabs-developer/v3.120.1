FROM python:3.9

ARG PIP_INDEX_URL
ARG PIP_TRUSTED_HOST
ARG PYTHONUNBUFFERED

ARG builddate
ARG cab_data_aggragator_ver="cab_data_aggregator==1.6.0"
ARG cab_custom_output_lambda_ver="cab_custom_output_lambda==1.0.0"
ARG cab_pdf_output_lambda_ver="cab_pdf_output_lambda==1.5.0"
ARG cab_qna_output_lambda_ver="cab_qna_output_lambda==1.2.0"
ARG metric_consumption_output_ver="metric_consumption_output==1.0.0"
ARG cab_xls_output_for_canara_robeco_lambda_ver="cab_xls_output_for_canara_robeco_lambda==1.2.0"
ARG cab_doc_output_lambda_ver="cab_doc_output_lambda==1.3.0"
ARG cab_png_output_lambda_ver="cab_png_output_lambda==1.1.0"
ARG cab_generate_content_data_lambda_ver="cab_generate_content_data_lambda==1.1.0"
ARG cab_progressbar_output_lambda_ver="cab_progressbar_output_lambda==1.2.0"
ARG update_content_details_lambda_ver="update_content_details_lambda==1.5.1"  
ARG cab_json_output_lambda_ver="cab_json_output_lambda==1.0.1" 


LABEL org.cerelabs.build-date="$builddate"
LABEL org.cerelabs.modulename="cab_data_aggragator"
LABEL org.cerelabs.packages="${cab_data_aggragator_ver}"
LABEL Maintainer="Harshad Yadav <harshad.yadav@cerelabs.com>, Lav Sharma <lav.sharma@cerelabs.com>, Charudatt Palvi <charudatt.palvi.cerelabs@gmail.com>, Anamay Potdar <anamay.potdar.cerelabs@gmail.com>,  Om Awari <om.awari.cerelabs@gmail.com>"

WORKDIR /Dtect

COPY . /Dtect/

RUN mkdir -p /Dtect/knowledge

ENV PIP_INDEX_URL=${PIP_INDEX_URL} \
	PIP_TRUSTED_HOST=${PIP_TRUSTED_HOST} \
	PYTHONUNBUFFERED=${PYTHONUNBUFFERED}

RUN apt-get update && apt-get install pandoc -y

RUN pip3 install --no-cache-dir ${cab_data_aggragator_ver} \
	${cab_custom_output_lambda_ver}\
	${cab_pdf_output_lambda_ver}\
	${cab_qna_output_lambda_ver}\
	${metric_consumption_output_ver} \
	${cab_xls_output_for_canara_robeco_lambda_ver} \
	${cab_doc_output_lambda_ver} \
	${cab_png_output_lambda_ver} \
	${cab_generate_content_data_lambda_ver} \
	${cab_progressbar_output_lambda_ver} \
	${update_content_details_lambda_ver} \ 
	${cab_json_output_lambda_ver}

CMD ["python3", "/usr/local/lib/python3.9/site-packages/cab_data_aggregator/CABDataAggregator.py" ]