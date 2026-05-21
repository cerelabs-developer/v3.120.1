FROM python:3.9

ARG PIP_INDEX_URL
ARG PIP_TRUSTED_HOST
ARG PYTHONUNBUFFERED

ARG builddate
ARG cab_generate_on_demand_content_ver="cab_generate_on_demand_content==1.36.0"
ARG odcs_generic_lambda_ver="odcs_generic_lambda==1.3.0"
ARG generic_qa_extract_lambda_ver="generic_qa_extract_lambda==1.1.0"
ARG generic_question_based_extract_lambda_ver="generic_question_based_extract_lambda==1.2.1"
ARG contract_comparison_lambda_for_godrej_ver="contract_comparison_lambda_for_godrej==1.3.0"
ARG generic_annual_report_lambda_ver="generic_annual_report_lambda==1.3.0"
ARG generic_contract_comparison_lambda_ver="generic_contract_comparison_lambda==1.3.0"
ARG odcs_ingest_html_from_query_lambda_ver="odcs_ingest_html_from_query_lambda==1.1.0"
ARG process_user_query_without_rag_lambda_ver="process_user_query_without_rag_lambda==1.3.0"
ARG generic_question_bank_extract_lambda_ver="generic_question_bank_extract_lambda==1.3.0"
ARG ld_chronology_lambda_ver="ld_chronology_lambda==1.7.0"
ARG reference_finder_lambda_ver="reference_finder_lambda==1.0.0"
ARG ld_org_chart_general_lambda_ver="ld_org_chart_general_lambda==1.3.0"
ARG generic_assessment_sheet_extract_lambda_ver="generic_assessment_sheet_extract_lambda==1.0.0"
ARG generic_comparison_using_topic_lambda_ver="generic_comparison_using_topic_lambda==1.2.0"
ARG add_file_to_content_lambda_ver="add_file_to_content_lambda==1.0.0"
ARG extract_information_using_predefined_questions_lambda_ver="extract_information_using_predefined_questions_lambda==1.0.0"
ARG upload_file_to_folder_browser_lambda_ver="upload_file_to_folder_browser_lambda==1.3.0"
ARG generic_highlights_extract_lambda_ver="generic_highlights_extract_lambda==1.1.0"
ARG sop_hygiene_check_lambda_ver="sop_hygiene_check_lambda==1.5.0"
ARG rb_cab_preinvocation_for_sop_hygiene_check_lambda_ver="rb_cab_preinvocation_for_sop_hygiene_check_lambda==1.0.0"
ARG rb_save_conversation_lambda_ver="rb_save_conversation_lambda==1.0.0"
ARG rb_upload_file_to_project_bench_lambda_ver="rb_upload_file_to_project_bench_lambda==1.1.0"
ARG generate_semantic_sections_lambda_ver="generate_semantic_sections_lambda==1.3.0"
ARG sop_guidelines_check_lambda_ver="sop_guidelines_check_lambda==1.3.0"
ARG generate_training_assessment_sheet_lambda_ver="generate_training_assessment_sheet_lambda==1.3.0"
ARG generate_sop_summary_lambda_lambda_ver="generate_sop_summary_lambda==1.1.0"
ARG extract_list_of_fields_lambda_ver="extract_list_of_fields_lambda==1.1.0"
ARG independent_claim_identifier_lambda_ver="independent_claim_identifier_lambda==1.5.0"
ARG identify_patent_category_lambda_ver="identify_patent_category_lambda==1.5.0"
ARG generate_patent_focus_lambda_ver="generate_patent_focus_lambda==1.9.0"
ARG decimer_detect_extract_lambda_ver="decimer_detect_extract_lambda==1.10.0" 
ARG perform_text_2_sql_lambda_ver="perform_text_2_sql_lambda==1.1.0"
ARG pharsights_consolidate_output_lambda_ver="pharsights_consolidate_output_lambda==1.3.0"
ARG download_uspto_patent_lambda_ver="download_uspto_patent_lambda==1.0.3"
ARG thinkghar_primary_questionnaire_lambda_ver="thinkghar_primary_questionnaire_lambda==1.2.0"
ARG generate_listing_lambda_ver="generate_listing_lambda==1.7.0"
ARG thinkghar_paid_report_generation_lambda_ver="thinkghar_paid_report_generation_lambda==1.0.1"
ARG thinkghar_paid_report_qa_lambda_ver="thinkghar_paid_report_qa_lambda==1.1.0"
ARG responsibility_extracts_lambda_ver="responsibility_extracts_lambda==1.2.0"
ARG sop_extracts_lambda_ver="sop_extracts_lambda==1.2.0"
ARG analyse_contract_lambda_ver="analyse_contract_lambda==1.0.0"



LABEL org.cerelabs.build-date="$builddate"
LABEL org.cerelabs.modulename="cab_generate_on_demand_content"
LABEL org.cerelabs.packages="${cab_generate_on_demand_content_ver}"
LABEL Maintainer="Harshad Yadav <harshad.yadav@cerelabs.com>, Lav Sharma <lav.sharma@cerelabs.com>, Charudatt Palvi <charudatt.palvi.cerelabs@gmail.com>, Anamay Potdar <anamay.potdar.cerelabs@gmail.com>,Om Awari <om.awari.cerelabs@gmail.com>, Bhavin Jain <bhavin.jain.cerelabs@gmail.com>, Harshal Pawar <harshal.pawar.cerelabs@gmail.com> "

WORKDIR /Dtect

COPY . /Dtect/	

RUN mkdir -p /Dtect/knowledge

# Prevent debconf from trying to use dialog/tty
ENV DEBIAN_FRONTEND=noninteractive

# Disable dpkg post-install triggers (libreoffice-common fix)
RUN echo 'DPkg::Post-Invoke {"exit 0";};' > /etc/apt/apt.conf.d/99no-postinvoke

# Update package lists and install graphviz and libreoffice 
RUN apt-get update && apt-get install -y \
	graphviz \
	libreoffice \
	libreoffice-writer \
	libreoffice-impress \
	libreoffice-calc \
	libreoffice-style-colibre \
	fonts-dejavu \
	fontconfig \
	libgl1 \
	libxinerama1 \
	libxrender1 \
	libxext6 \
	&& rm -rf /var/lib/apt/lists/*


# RUN apt-get update && apt-get install -y --fix-missing \
# 	graphviz \
# 	libreoffice \
# 	libreoffice-writer \
# 	libreoffice-impress \
# 	libreoffice-calc \
# 	fonts-dejavu \
# 	&& rm -rf /var/lib/apt/lists/*

# Install Chrome
RUN apt-get update && apt-get install -y wget gnupg && \
	wget -q -O /usr/share/keyrings/google-linux-signing-keyring.gpg https://dl.google.com/linux/linux_signing_key.pub && \
	echo "deb [arch=amd64 signed-by=/usr/share/keyrings/google-linux-signing-keyring.gpg] http://dl.google.com/linux/chrome/deb/ stable main" \
	> /etc/apt/sources.list.d/google-chrome.list && \
	apt-get update && \
	apt-get install -y google-chrome-stable && \
	rm -rf /var/lib/apt/lists/*
# Install Chrome directly from Google .deb
# RUN apt-get update && apt-get install -y wget gnupg && \
# 	wget https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb && \
# 	apt-get install -y ./google-chrome-stable_current_amd64.deb && \
# 	rm google-chrome-stable_current_amd64.deb && \
# 	rm -rf /var/lib/apt/lists/*


ENV PIP_INDEX_URL=${PIP_INDEX_URL} \
	PIP_TRUSTED_HOST=${PIP_TRUSTED_HOST} \
	PYTHONUNBUFFERED=${PYTHONUNBUFFERED}

RUN pip3 install --no-cache-dir ${cab_generate_on_demand_content_ver} \
	${odcs_generic_lambda_ver} \
	${generic_qa_extract_lambda_ver} \
	${generic_question_based_extract_lambda_ver}\
	${contract_comparison_lambda_for_godrej_ver}\
	${generic_annual_report_lambda_ver}\
	${generic_contract_comparison_lambda_ver}\
	${odcs_ingest_html_from_query_lambda_ver}\
	${process_user_query_without_rag_lambda_ver}\
	${generic_question_bank_extract_lambda_ver} \
	${ld_chronology_lambda_ver} \
	${reference_finder_lambda_ver} \
	${ld_org_chart_general_lambda_ver} \
	${generic_assessment_sheet_extract_lambda_ver} \
	${generic_comparison_using_topic_lambda_ver} \
	${add_file_to_content_lambda_ver} \
	${extract_information_using_predefined_questions_lambda_ver} \
	${upload_file_to_folder_browser_lambda_ver} \
	${generic_highlights_extract_lambda_ver} \
	${sop_hygiene_check_lambda_ver} \
	${rb_cab_preinvocation_for_sop_hygiene_check_lambda_ver} \
	${rb_save_conversation_lambda_ver} \
	${rb_upload_file_to_project_bench_lambda_ver} \
	${generate_semantic_sections_lambda_ver} \
	${sop_guidelines_check_lambda_ver} \
	${generate_training_assessment_sheet_lambda_ver} \
	${generate_sop_summary_lambda_lambda_ver} \
	${extract_list_of_fields_lambda_ver} \
	${independent_claim_identifier_lambda_ver} \
	${identify_patent_category_lambda_ver} \
	${generate_patent_focus_lambda_ver} \
	${decimer_detect_extract_lambda_ver} \
	${perform_text_2_sql_lambda_ver} \
	${pharsights_consolidate_output_lambda_ver} \
	${download_uspto_patent_lambda_ver} \
	${thinkghar_primary_questionnaire_lambda_ver} \
	${generate_listing_lambda_ver} \
	${thinkghar_paid_report_generation_lambda_ver} \
	${thinkghar_paid_report_qa_lambda_ver} \
	${responsibility_extracts_lambda_ver} \
	${sop_extracts_lambda_ver} \
	${analyse_contract_lambda_ver}


CMD ["python3", "/usr/local/lib/python3.9/site-packages/cab_generate_on_demand_content/CABGenerateOndemandContent.py" ]