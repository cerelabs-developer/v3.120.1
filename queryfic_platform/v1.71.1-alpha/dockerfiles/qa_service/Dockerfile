FROM python:3.9

ARG PIP_INDEX_URL
ARG PIP_TRUSTED_HOST
ARG PYTHONUNBUFFERED

ARG builddate
ARG qa_service_ver="qa_service==2.20.2"

ARG vib_filter_and_search_vectors_lambda_ver="vib-filter-and-search-vectors-lambda==1.4.1"
ARG vib_generate_prompt_lambda_ver="vib-generate-prompt-lambda==1.9.2"
ARG vib_ollama_generate_prompt_lambda_ver="vib-ollama-generate-prompt-lambda==1.6.1"
ARG vib_response_formatter_lambda_ver="vib-response-formatter-lambda==1.2.0"
ARG qa_retrieve_schema_for_tabular_data_ver="qa-retrieve-schema-for-tabular-data==1.4.0"
ARG qa_ollama_retrieve_schema_for_tabular_data_ver="qa-ollama-retrieve-schema-for-tabular-data==1.4.0"
ARG qa_response_formatter_for_sql_data_ver="qa-response-formatter-for-sql-data==1.4.0"
ARG qa_ollama_response_formatter_for_sql_data_ver="qa-ollama-response-formatter-for-sql-data==1.3.0"
ARG qa_retrieve_sql_query_for_tabular_data_ver="qa-retrieve-sql-query-for-tabular-data==1.4.0"
ARG qa_ollama_retrieve_sql_query_for_tabular_data_ver="qa-ollama-retrieve-sql-query-for-tabular-data==1.4.0"
ARG generate_text_embedding_using_ada_002_lambda_ver="generate-text-embedding-using-ada-002-lambda==1.2.0"
ARG generate_text_embedding_using_gte_large_lambda_ver="generate-text-embedding-using-gte-large-lambda==1.1.0"
ARG query_gpt_lambda_ver="query_gpt_lambda==1.5.0"
ARG query_ollama_lambda_ver="query_ollama_lambda==1.4.0"
ARG retrieve_rows_using_sql_query_for_excel_lambda_ver="retrieve_rows_using_sql_query_for_excel_lambda==1.0.0"
ARG crt_multi_hop_qna_lambda_ver="crt_multi_hop_qna_lambda==1.2.0"
ARG generate_summary_of_question_and_answer_lambda="generate_summary_of_question_and_answer_lambda==1.1.0"
ARG metadata_retrieval_lambda_ver="metadata_retrieval_lambda==1.4.0"
ARG document_searchability_consolidate_output_lambda_ver="document_searchability_consolidate_output_lambda==1.5.0"
ARG embedding_search_retrieval_lambda_ver="embedding_search_retrieval_lambda==1.2.0"
ARG generate_text_embedding_using_qwen3_embedding_model_lambda_ver="generate_text_embedding_using_qwen3_embedding_model_lambda==1.0.0"
ARG topic_detection_lambda_ver="topic_detection_lambda==1.0.0"

LABEL org.cerelabs.build-date="$builddate"
LABEL org.cerelabs.modulename="qa_service"
LABEL org.cerelabs.packages="${qa_service_ver}"
LABEL Maintainer="Lav Sharma <lav.sharma@cerelabs.com>, Charudatt Palvi <charudatt.palvi@cerelabs.com>, Anamay Potdar <anamay.potdar.cerelabs@gmail.com>, Karan Bhuchhda <karan.bhuchhda.cerelabs@gmail.com>"

# --------------------------------------------------
# Install Chrome + Required System Dependencies
# --------------------------------------------------
RUN apt-get update && apt-get install -y \
	wget \
	curl \
	unzip \
	gnupg \
	ca-certificates \
	fonts-liberation \
	libnss3 \
	libatk-bridge2.0-0 \
	libgtk-3-0 \
	libgbm1 \
	libasound2 \
	libx11-xcb1 \
	libxcomposite1 \
	libxdamage1 \
	libxrandr2 \
	xdg-utils \
	poppler-utils \
	libreoffice \
	libreoffice-writer \
	libreoffice-calc \
	libreoffice-impress \
	--no-install-recommends \
	&& rm -rf /var/lib/apt/lists/*

# Install Google Chrome
RUN wget -q -O - https://dl.google.com/linux/linux_signing_key.pub | gpg --dearmor -o /usr/share/keyrings/google.gpg \
	&& echo "deb [arch=amd64 signed-by=/usr/share/keyrings/google.gpg] http://dl.google.com/linux/chrome/deb/ stable main" \
	> /etc/apt/sources.list.d/google.list \
	&& apt-get update \
	&& apt-get install -y google-chrome-stable \
	&& rm -rf /var/lib/apt/lists/*

# Tell Selenium where Chrome is
ENV CHROME_BIN=/usr/bin/google-chrome

RUN mkdir -p /Dtect/temporary
RUN mkdir -p /Dtect/intermediate
RUN mkdir -p /Dtect/bm25_index

WORKDIR /Dtect

COPY . /Dtect/

RUN mkdir -p /Dtect/knowledge

ENV PIP_INDEX_URL=${PIP_INDEX_URL} \
	PIP_TRUSTED_HOST=${PIP_TRUSTED_HOST} \
	PYTHONUNBUFFERED=${PYTHONUNBUFFERED}

RUN pip3 install --no-cache-dir ${qa_service_ver} \
	${vib_filter_and_search_vectors_lambda_ver} \
	${vib_generate_prompt_lambda_ver} \
	${vib_response_formatter_lambda_ver} \
	${qa_retrieve_schema_for_tabular_data_ver} \
	${qa_response_formatter_for_sql_data_ver} \
	${qa_retrieve_sql_query_for_tabular_data_ver} \
	${generate_text_embedding_using_ada_002_lambda_ver} \
	${generate_text_embedding_using_gte_large_lambda_ver} \
	${query_gpt_lambda_ver} \
	${retrieve_rows_using_sql_query_for_excel_lambda_ver} \
	${vib_ollama_generate_prompt_lambda_ver} \
	${qa_ollama_response_formatter_for_sql_data_ver} \
	${qa_ollama_retrieve_schema_for_tabular_data_ver} \
	${qa_ollama_retrieve_sql_query_for_tabular_data_ver} \
	${query_ollama_lambda_ver} \
	${crt_multi_hop_qna_lambda_ver} \
	${generate_summary_of_question_and_answer_lambda} \
	${metadata_retrieval_lambda_ver} \
	${document_searchability_consolidate_output_lambda_ver} \
	${embedding_search_retrieval_lambda_ver} \
	${generate_text_embedding_using_qwen3_embedding_model_lambda_ver} \
	${topic_detection_lambda_ver}


RUN python3 -m spacy download en_core_web_sm

CMD [ "python3", "/usr/local/lib/python3.9/site-packages/qa_service/QAService.py" ]
