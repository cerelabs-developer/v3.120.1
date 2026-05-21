import { detectDocumentAnswer, extractDocumentsFromHtml, fileToBase64 } from "../../utils/helper";

export const selectUnifiedMessages = (state) => {
  const chatId = state.chat.currentChatId;

  const apiMessages = state.chat.currentSingleChat?.sck_data || [];
  const localMessages = state.chat.messages[chatId] || [];

  // Create sets to detect duplicates from local messages
  const localDatetimes = new Set(localMessages.map((m) => m.datetime));
  const localQuestions = new Set(
    localMessages.map((m) => (m.question || "").trim())
  );

  // Filter out API messages that are already represented in localMessages
  const filteredApi = apiMessages.filter((m) => {
    if (!m) return false;
    const dt = m.datetime;
    const q = (m.question || "").trim();
    if (localDatetimes.has(dt)) return false;
    if (q && localQuestions.has(q)) return false;
    return true;
  });

  // normalize API messages
  const normalizedApi = filteredApi.map((m) => {
    const isDocument = detectDocumentAnswer(m.answer);
    const derivedDocuments = m.references?.length
      ? m.references.map((ref) => ({
        title: ref.DocumentTitle,
        url: ref.FilePath,
      }))
      : isDocument
        ? extractDocumentsFromHtml(m.answer)
        : [];
    return {
      id: m.datetime,
      question: m.question,
      answer: m.answer,
      isLoading: false,
      isComplete: true,
      datetime: m.datetime,
      contextKey:
        m.contextKey || m.ContextKey || m.t_context_key || m.T_Context_Key,
      conversationContextKey:
        m.conversationContextKey || m.Conversation_Context_Key,
      queryType: m.queryType || "Get Answer",
      derivedQueryType: isDocument ? "documents" : "answer",
      derivedDocuments: derivedDocuments,
      is_feedback_positive: m.is_feedback_positive,
      references: m.references,
      intermediateMessage: m.intermediateMessage,
      downloadableFiles: m.downloadableFiles,
      fileBase64:m.file_base64,
      fileName:m.file_name,
    }
  }
  );

  // normalize local messages (keep isLoading / isComplete)
  const normalizedLocal = localMessages.map((m) => {
    const isDocument = detectDocumentAnswer(m.answer);
    const derivedDocuments = m.references?.length
      ? m.references.map((ref) => ({
        title: ref.DocumentTitle,
        url: ref.FilePath,
      }))
      : isDocument
        ? extractDocumentsFromHtml(m.answer)
        : [];
    return {
      id: m.id || m.datetime,
      question: m.question,
      answer: m.answer,
      isLoading: !!m.isLoading,
      isComplete: !!m.isComplete,
      datetime: m.datetime,
      contextKey:
        m.contextKey || m.ContextKey || m.t_context_key || m.T_Context_Key,
      conversationContextKey:
        m.conversationContextKey || m.Conversation_Context_Key,
      queryType: m.queryType || "answer",
      derivedQueryType: isDocument ? "documents" : "answer",
      derivedDocuments: derivedDocuments,
      is_feedback_positive: m.is_feedback_positive,
      references: m.references,
      intermediateMessage: m.intermediateMessage,
      downloadableFiles: m.downloadableFiles,
      fileBase64:m.file_base64,
      fileName:m.file_name,
    }
  });

  // Return API messages first (historical), then local streaming messages
  return [...normalizedApi, ...normalizedLocal];
};
