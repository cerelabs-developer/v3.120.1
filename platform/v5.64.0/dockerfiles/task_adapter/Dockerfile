FROM python:3.9

ARG PIP_INDEX_URL
ARG PIP_TRUSTED_HOST
ARG PYTHONUNBUFFERED

ARG builddate
ARG task_adapter_ver="task_adapter==1.21.0"
ARG hygiene_check_correction_pre_invoke_action_lambda_ver="hygiene_check_correction_pre_invoke_action_lambda==1.1.0"
ARG hygiene_check_correction_lambda_ver="hygiene_check_correction_lambda==1.3.1"
ARG thinkghar_paid_report_generation_input_data_lambda_ver="thinkghar_paid_report_generation_input_data_lambda==1.0.0"
ARG upload_file_for_rag_output_lambda_ver="upload_file_for_rag_output_lambda==1.0.0"
ARG question_and_answer_usecase_output_lambda_ver="question_and_answer_usecase_output_lambda==1.0.2"
ARG thinkghar_paid_report_qa_json_output_lambda_ver="thinkghar_paid_report_qa_json_output_lambda==1.0.0"
ARG file_manager_preinvokation_lambda_ver="file_manager_preinvokation_lambda==1.0.1"
ARG hc_cab_preinvokation_lambda_ver="hc_cab_preinvokation_lambda==1.0.0"
ARG output_sop_hygiene_check_lambda_ver="output_sop_hygiene_check_lambda==1.0.0"
ARG file_manager_pre_invoke_for_tas_ver="file_manager_pre_invoke_for_tas==1.0.1"
ARG tas_cab_preinvokation_lambda_ver="tas_cab_preinvokation_lambda==1.0.0"
ARG output_training_assessment_sheet_lambda_ver="output_training_assessment_sheet_lambda==1.0.0"
ARG file_manager_preinvokation_lambda_for_SGC_ver="file_manager_preinvokation_lambda_for_SGC==1.0.1"
ARG sgc_semantic_section_cab_preinvokation_lambda_ver="sgc_semantic_section_cab_preinvokation_lambda==1.0.0"
ARG SGC_cab_preinvokation_lambda_ver="SGC_cab_preinvokation_lambda==1.0.0"
ARG output_sop_guideline_check_lambda_ver="output_sop_guideline_check_lambda==1.0.0"
ARG file_manager_SOP_extracts_preinvocation_lambda_ver="file_manager_SOP_extracts_preinvocation_lambda==1.0.1"
ARG responsibility_extracts_cab_preinvocation_lambda_ver="responsibility_extracts_cab_preinvocation_lambda==1.0.0"
ARG sop_extracts_CAB_preinvocation_lambda_ver="sop_extracts_CAB_preinvocation_lambda==1.0.0"
ARG output_sop_extracts_lambda_ver="output_sop_extracts_lambda==1.0.0"
ARG analyse_contract_cab_preinvokation_lambda_ver="analyse_contract_cab_preinvokation_lambda==1.0.1"
ARG file_manager_preinvokation_lambda_for_analyse_contract_ver="file_manager_preinvokation_lambda_for_analyse_contract==1.1.0"
ARG output_analyse_contract_lambda_ver="output_analyse_contract_lambda==1.1.0"


LABEL org.cerelabs.build-date="$builddate"
LABEL org.cerelabs.modulename="task_adapter"
LABEL org.cerelabs.packages="${task_adapter_ver}"
LABEL Maintainer="Harshad Yadav <harshad.yadav@cerelabs.com>, Charudatt Palvi <charudatt.palvi@cerelabs.com>, Anamay Potdar <anamay.potdar.cerelabs@gmail.com>, Karan Bhuchhda <karan.bhuchhda.cerelabs@gmail.com>,Om Awari <om.awari.cerelabs@gmail.com>"

RUN mkdir -p /Dtect/knowledge
RUN mkdir -p /Dtect/temporary
RUN mkdir -p /Dtect/intermediate

WORKDIR /Dtect

COPY . /Dtect/

ENV PIP_INDEX_URL=${PIP_INDEX_URL} \
	PIP_TRUSTED_HOST=${PIP_TRUSTED_HOST} \
	PYTHONUNBUFFERED=${PYTHONUNBUFFERED}

RUN pip3 install --no-cache-dir ${task_adapter_ver} \
	${hygiene_check_correction_pre_invoke_action_lambda_ver} \
	${hygiene_check_correction_lambda_ver} \
	${thinkghar_paid_report_generation_input_data_lambda_ver} \
	${upload_file_for_rag_output_lambda_ver} \
	${question_and_answer_usecase_output_lambda_ver} \
	${thinkghar_paid_report_qa_json_output_lambda_ver} \
	${file_manager_preinvokation_lambda_ver} \
	${hc_cab_preinvokation_lambda_ver} \
	${output_sop_hygiene_check_lambda_ver} \
	${file_manager_pre_invoke_for_tas_ver} \
	${tas_cab_preinvokation_lambda_ver} \
	${output_training_assessment_sheet_lambda_ver} \
	${file_manager_preinvokation_lambda_for_SGC_ver} \
	${sgc_semantic_section_cab_preinvokation_lambda_ver} \
	${SGC_cab_preinvokation_lambda_ver} \
	${output_sop_guideline_check_lambda_ver} \
	${file_manager_SOP_extracts_preinvocation_lambda_ver} \
	${responsibility_extracts_cab_preinvocation_lambda_ver} \
	${sop_extracts_CAB_preinvocation_lambda_ver} \
	${output_sop_extracts_lambda_ver} \
	${analyse_contract_cab_preinvokation_lambda_ver} \
	${file_manager_preinvokation_lambda_for_analyse_contract_ver} \
	${output_analyse_contract_lambda_ver}


# to resolve the error of python-pptx - Om Awari
# RUN pip3 install --no-cache-dir \
#     --index-url http://10.10.1.59:3141/cerelabs/beta \
#     --extra-index-url https://pypi.org/simple \
#     task_adapter==1.15.0 \
#     hygiene_check_correction_pre_invoke_action_lambda==1.0.2 \
#     hygiene_check_correction_lambda==1.3.0 \
#     thinkghar_paid_report_generation_input_data_lambda==1.0.0 \
#     upload_file_for_rag_output_lambda==1.0.0

CMD [ "python3", "/usr/local/lib/python3.9/site-packages/task_adapter/TaskAdapter.py" ]