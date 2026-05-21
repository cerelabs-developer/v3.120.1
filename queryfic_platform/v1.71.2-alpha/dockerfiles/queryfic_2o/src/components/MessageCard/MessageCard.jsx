import { useEffect, useState } from "react";
import {
  Card,
  Tooltip,
  Button,
  Input,
  message as antMessage,
  Modal,
} from "antd";
import {
  CopyOutlined,
  DeleteOutlined,
  CheckCircleOutlined,
  CloseCircleOutlined,
  CheckOutlined,
  LikeFilled,
  DislikeFilled,
  LikeOutlined,
  DislikeOutlined,
  InfoCircleOutlined,
  DownloadOutlined,
  FileDoneOutlined,
} from "@ant-design/icons";
import { useDispatch, useSelector } from "react-redux";
import {
  sendQuery,
  deleteQuestion,
  submitFeedback,
  applyFeedbackToMessage,
  updateMessage,
} from "../../store/chatSlice";
import styles from "./MessageCard.module.css";
import {
  downloadSingleFile,
  fetchTaskOutputFiles,
  formatTimestamp,
  isCybersecurityAssistantApp,
} from "../../utils/helper";
import ConfirmDelete from "../ConfirmDelete/ConfirmDelete";
import MarkdownRenderer from "../MarkdownRenderer/MarkdownRenderer";
import copy from "copy-to-clipboard";
import config from "../../data/config";

const { TextArea } = Input;

const getOutputFileName = (file, index = 0) =>
  file?.Output_name || file?.File_name || `Generated report ${index + 1}`;

const MessageCard = ({ message, handleMessageClick, cId }) => {
  const dispatch = useDispatch();
  const currentChatId = useSelector((s) => s.chat.currentChatId);
  const currentApp = useSelector((s) => s.chat.currentApp);
  const [editing, setEditing] = useState(false);
  const [editText, setEditText] = useState(message.question || "");
  const [questionCopy, setQuestionCopy] = useState(false);
  const [answerCopy, setAnswerCopy] = useState(false);
  const [downloadLoading, setDownloadLoading] = useState(false);
  const [feedback, setFeedback] = useState(
    message.is_feedback_positive ?? null,
  );
  const [feedbackModalOpen, setFeedbackModalOpen] = useState(false);
  const [feedbackText, setFeedbackText] = useState(
    message.feedback_remark || "",
  );

  useEffect(() => {
    setFeedback(message.is_feedback_positive ?? null);
    setFeedbackText(message.feedback_remark || "");
  }, [message.is_feedback_positive, message.feedback_remark]);

  const copyToClipboard = (text) => {
    copy(text || "");
  };

  const normalizeMessageType = (value = "") =>
    String(value)
      .toLowerCase()
      .replace(/[\s_-]+/g, "");

  const normalizedQueryType = normalizeMessageType(message.queryType);
  const normalizedQuestion = String(message.question || "").toLowerCase();
  const isAnalyseContractMessage =
    normalizedQueryType === "analysecontract" ||
    normalizedQuestion.startsWith("analyse contract:");
  const downloadableFiles = Array.isArray(message.downloadableFiles)
    ? message.downloadableFiles
    : [];
  const showAnalysisDownload =
    isAnalyseContractMessage &&
    !!message.id &&
    (isCybersecurityAssistantApp(currentApp) ||
      normalizedQueryType === "analysecontract");
  const hasFile =
    typeof message.fileBase64 === "string" && message.fileBase64.trim() !== "";

  const hasValidAnswer =
    typeof message.answer === "string" && message.answer.trim() !== "";

  const hasAnalysisFiles =
    isAnalyseContractMessage && downloadableFiles.length > 0;

  const shouldShowLoading =
    !!message.isLoading && !hasValidAnswer && !hasFile && !hasAnalysisFiles;
  const canShowAnalysisDownloadButton = showAnalysisDownload;

  const shouldDisableAnalysisDownload = !hasAnalysisFiles && !hasFile;

  const onDelete = async (e) => {
    e.stopPropagation();

    ConfirmDelete({
      title: "Delete Question?",
      content:
        "Are you sure you want to delete this question? This action cannot be undone.",
      onConfirm: async () => {
        await dispatch(
          deleteQuestion({
            deleteChatUrl: `${config.CHAT}/delete_questions`,
            body: {
              c_id: cId,
              question_ids: [message.datetime],
              t_context_key: "",
            },
            chatId: currentChatId,
            messageId: message.datetime,
          }),
        ).unwrap();
      },
      successMessage: "Delete Question successfully",
      errorMessage: "Delete Question failed",
    });
  };
  const handleSubmit = () => {
    sendFeedback(false, feedbackText.trim());
    setFeedbackModalOpen(false);
  };
  const sendFeedback = async (value, remark = null) => {
    try {
      const payload = {
        Conversation_UUID: currentChatId,
        Question_Id: message.datetime,
        Is_Feedback_True: value,
        Feedback_Remark: remark,
        Question: message.question,
      };
      const res = await dispatch(
        submitFeedback({
          url: `${config.CHAT}/add_feedback_response_for_chat_card`,
          payload,
        }),
      );
      console.log(res, "res=============");
      if (res && res?.payload?.message) {
        antMessage.error(res?.payload?.message);
      }
      if (res && res?.payload?.cIntResponseData?.updated) {
        console.log(
          "Updated Feedback",
          res?.payload?.cIntResponseData?.updated,
        );
        dispatch(
          applyFeedbackToMessage({
            conversation_uuid: currentChatId,
            datetime: message.datetime,
            is_feedback_positive: value,
            feedback_remark: remark,
          }),
        );
        //  await dispatch(
        //     getSingleChatThunk({
        //       chatUrl: apiurl.CHAT_API.getSingleChat,
        //       conversation_uuid: currentChatId,
        //     })
        //   );
        // setFeedback(value);
        if (value === null) {
          // antMessage.success("Feedback removed");
        } else if (value === true) {
          // antMessage.success("Thank you for submitting feedback!");
        } else {
          antMessage.success("Thank you for submitting feedback!");
        }
      }
    } catch (err) {
      console.error("Feedback failed", err);
      antMessage.error("Feedback failed");
    } finally {
      setFeedbackText(null);
    }
  };

  const onCancelEdit = (e) => {
    e.stopPropagation();
    setEditing(false);
  };

  const onSaveEdit = async (e) => {
    e.stopPropagation();
    dispatch(
      updateMessage({
        chatId: currentChatId,
        messageId: message.id,
        updates: { question: editText, isLoading: true, isComplete: false },
      }),
    );
    setEditing(false);
    dispatch(
      sendQuery({
        chatId: currentChatId,
        text: editText,
        type: message.queryType || "answer",
        messageId: message.id,
      }),
    );
  };

  const renderAnswer = (message) => {
    const hasFile =
      typeof message.fileBase64 === "string" &&
      message.fileBase64.trim() !== "";

    if (hasFile) {
      const filesToShow = [
        {
          File_base64: message.fileBase64,
          File_name: message.fileName || "Download File",
          Display_name:
            message.fileName?.replace(/\.[^/.]+$/, "") || "Download File",
        },
      ];

      return (
        <div className={styles.analysisFileList}>
          {filesToShow.map((file, index) => (
            <Tooltip
              title="Download file"
              key={`${getOutputFileName(file, index)}-${index}`}
            >
              <button
                type="button"
                className={styles.analysisFileButton}
                disabled={downloadLoading}
                onClick={(e) =>
                  handleDownloadAnalysis(e, file?.File_base64 ? file : null)
                }
              >
                <FileDoneOutlined />

                <span>
                  {file?.Display_name || getOutputFileName(file, index)}
                </span>
              </button>
            </Tooltip>
          ))}
        </div>
      );
    }

    return (
      <>
        {/* <div className={styles.qnaAnswerDate}>
          {formatTimestamp(message.datetime)}
        </div> */}

        <div className={styles.qnaAnswerRow}>
          <div className={`${styles.qnaAnswer} markdown-body`}>
            <MarkdownRenderer content={message.answer} />
          </div>
        </div>
      </>
    );
  };

  const renderDocuments = (message) => {
    if (!message.documents?.length) return null;

    return (
      <div className={styles.qnaDocList}>
        {message.documents.map((doc) => (
          <span
            key={doc.id}
            className={styles.docTitle}
            onClick={(e) => {
              e.stopPropagation();
              window.open(doc.url, "_blank");
            }}
          >
            {doc.title}
          </span>
        ))}
      </div>
    );
  };

  // const getLoadingText = () => {
  //   const isDocument = message.queryType === config?.chat?.Get_Document?.value;

  //   if (isDocument) {
  //     if (loadingStage < 5) return "Searching documents";
  //     return "Ranking based on relevance";
  //   }

  //   // Get Answer
  //   if (loadingStage < 5) return "Analyzing your query";
  //   if (loadingStage < 10) return "Finding the most relevant results";
  //   return "Preparing your response";
  // };

  const getLoadingText = () => {
    if (message.intermediateMessage) {
      return message.intermediateMessage;
    } else return "Analyzing your request ...";
  };

  const handleCopy = async (e, text, isAnswer) => {
    e.stopPropagation();

    try {
      copyToClipboard(text);

      isAnswer ? setAnswerCopy(true) : setQuestionCopy(true);

      setTimeout(() => {
        isAnswer ? setAnswerCopy(false) : setQuestionCopy(false);
      }, 1500);
    } catch (err) {
      console.error("Copy failed", err);
    }
  };

  const handleDownloadAnalysis = async (e, requestedFile = null) => {
    e.stopPropagation();

    if (downloadLoading) return;

    setDownloadLoading(true);

    try {
      // FILE BUTTON CLICK
      if (requestedFile) {
        downloadSingleFile(requestedFile);
        return;
      }

      // TOP-RIGHT BUTTON CLICK
      if (!message.contextKey) {
        antMessage.warning("File is unavailable.");
        return;
      }

      const files = await fetchTaskOutputFiles(message.contextKey);

      const fileList = (Array.isArray(files) ? files : [files]).filter(
        (item) => item?.File_base64 && (item?.File_name || item?.Output_name),
      );

      if (!fileList.length) {
        antMessage.warning("No downloadable file is available yet.");
        return;
      }

      // download all
      fileList.forEach(downloadSingleFile);

      dispatch(
        updateMessage({
          chatId: currentChatId,
          messageId: message.id,
          updates: {
            downloadableFiles: fileList,
          },
        }),
      );
    } catch (err) {
      console.error("Download failed", err);
      antMessage.error("Download failed");
    } finally {
      setDownloadLoading(false);
    }
  };

  const renderAnalysisFiles = () => {
    if (!showAnalysisDownload || !downloadableFiles.length) {
      return null;
    }

    return (
      <div className={styles.analysisFileList}>
        {downloadableFiles.map((file, index) => (
          <Tooltip
            title="Download file"
            key={`${getOutputFileName(file, index)}-${index}`}
          >
            <button
              type="button"
              className={styles.analysisFileButton}
              disabled={downloadLoading}
              onClick={(e) => handleDownloadAnalysis(e, file)}
            >
              <FileDoneOutlined />

              <span>{getOutputFileName(file, index)}</span>
            </button>
          </Tooltip>
        ))}
      </div>
    );
  };

  const renderAnalysisFallback = () => {
    if (!isAnalyseContractMessage) return null;

    if (hasAnalysisFiles || hasFile) {
      return null;
    }

    return (
      <div className={styles.qnaAnswerRow}>
        <div className={`${styles.qnaAnswer} markdown-body`}>
          {config.file_errormsg}
        </div>
      </div>
    );
  };

  const renderQnAFallback = () => {
    if (isAnalyseContractMessage) return null;

    if (hasValidAnswer || hasFile) {
      return null;
    }

    return (
      <div className={styles.qnaAnswerRow}>
        <div className={`${styles.qnaAnswer} markdown-body`}>
          {config.response_errormsg}
        </div>
      </div>
    );
  };

  const contentFile = hasFile
    ? [
        {
          File_base64: message.fileBase64,
          File_name: message.fileName || "Download File",
          Display_name:
            message.fileName?.replace(/\.[^/.]+$/, "") || "Download File",
        },
      ]
    : [];

  return (
    <Card className={styles.qnaCard} variant="borderless">
      {/* QUESTION HEADER */}
      <div className={styles.qnaMeta}>{formatTimestamp(message.datetime)}</div>
      <div className={styles.qnaHeader}>
        {/* Left: Avatar + Question */}
        <div className={styles.qnaHeaderLeft}>
          <img
            src={config.userIcon}
            className={styles.userIcon}
            alt="user"
            fill="white"
            style={{ cursor: "pointer" }}
          />

          <>
            {editing ? (
              <TextArea
                value={editText}
                onChange={(e) => {
                  e.stopPropagation();
                  setEditText(e.target.value);
                }}
                autoSize={{ minRows: 1, maxRows: 6 }}
                className="ant-input-textarea"
              />
            ) : (
              <div className={`${styles.qnaQuestion} chatbot-font`}>
                {message.question}
              </div>
            )}
          </>
          {/* Right: Action Buttons */}
          <div className={styles.qnaHeaderRight}>
            {!editing ? (
              <>
                <Tooltip title={questionCopy ? "Copied!" : "Copy"}>
                  <Button
                    size="small"
                    type="text"
                    icon={questionCopy ? <CheckOutlined /> : <CopyOutlined />}
                    onClick={(e) => handleCopy(e, message.question, false)}
                    className={`gpt-copy-btn ${questionCopy ? "copied" : ""}`}
                  />
                </Tooltip>
              </>
            ) : (
              <>
                <Tooltip title="Save">
                  <Button
                    size="small"
                    type="primary"
                    icon={<CheckCircleOutlined />}
                    onClick={onSaveEdit}
                  />
                </Tooltip>
                <Tooltip title="Cancel">
                  <Button
                    size="small"
                    icon={<CloseCircleOutlined />}
                    onClick={onCancelEdit}
                  />
                </Tooltip>
              </>
            )}
          </div>
        </div>
      </div>

      {/* ANSWER BODY */}
      <div className={styles.qnaBody}>
        {shouldShowLoading ? (
          <div className={styles.qnaLoadingContainer}>
            <div className={styles.loadingSpinner}></div>
            <div className={styles.qnaLoadingText}>
              {getLoadingText(message.queryType)}
              {message.intermediateMessage && (
                <span className={styles.dots}>...</span>
              )}
              {/* <span className={styles.dots}>...</span> */}
            </div>
          </div>
        ) : (
          <>
            {/* ANSWER (shared for both types) */}
            {(hasValidAnswer || hasFile) && renderAnswer(message)}

            {/* DOCUMENTS (only when type === documents) */}
            {message.queryType === "documents" && renderDocuments(message)}

            {renderAnalysisFiles()}
            {renderAnalysisFallback()}
            {renderQnAFallback()}
          </>
        )}

        {/* ACTIONS (always same) */}
        <div className={styles.qnaDocCta}>
          <div
            className={`${styles.qnaActions} ${
              message.isLoading ? styles.disabled : ""
            }`}
            onClick={(e) => e.stopPropagation()}
          >
            {/* FEEDBACK SECTION */}
            <div className={styles.feedbackActions}>
              {/* THUMBS UP */}
              {feedback !== false && (
                <Tooltip title="Good response">
                  <Button
                    size="small"
                    type="text"
                    icon={
                      feedback == true ? (
                        <LikeFilled
                          style={{
                            color: "white",
                          }}
                        />
                      ) : (
                        <LikeOutlined />
                      )
                    }
                    onClick={(e) => {
                      e.stopPropagation();
                      if (message.isLoading) return;
                      if (feedback === true) {
                        sendFeedback(null); // clear
                      } else {
                        sendFeedback(true); // set positive
                      }
                    }}
                  />
                </Tooltip>
              )}

              {/* THUMBS DOWN */}
              {feedback !== true && (
                <Tooltip title="Bad response">
                  <Button
                    size="small"
                    type="text"
                    icon={
                      feedback == false ? (
                        <DislikeFilled
                          style={{
                            color: "white",
                          }}
                        />
                      ) : (
                        <DislikeOutlined />
                      )
                    }
                    onClick={(e) => {
                      e.stopPropagation();
                      if (feedback == false) {
                        sendFeedback(null); // clear
                        return;
                      }
                      if (message.isLoading) return;
                      setFeedbackModalOpen(true);
                    }}
                  />
                </Tooltip>
              )}
            </div>
            {!isAnalyseContractMessage &&
              message.queryType !== "Get Document" &&
              message.queryType !== "documents" &&
              message.derivedQueryType !== "documents" && (
                <Tooltip title="View Sources">
                  <Button
                    size="small"
                    type="text"
                    icon={<InfoCircleOutlined style={{ color: "#9ca3af" }} />}
                    onClick={(e) => {
                      e.stopPropagation();
                      handleMessageClick(message);
                    }}
                  />
                </Tooltip>
              )}
            {(!isAnalyseContractMessage || hasValidAnswer) && (
              <Tooltip title={answerCopy ? "Copied!" : "Copy"}>
                <Button
                  size="small"
                  type="text"
                  icon={answerCopy ? <CheckOutlined /> : <CopyOutlined />}
                  onClick={(e) => handleCopy(e, message.answer, true)}
                  className={`gpt-copy-btn ${answerCopy ? "copied" : ""}`}
                />
              </Tooltip>
            )}

            {canShowAnalysisDownloadButton && (
              <Tooltip
                title={downloadLoading ? "Preparing download" : "Download file"}
              >
                <Button
                  size="small"
                  type="text"
                  icon={<DownloadOutlined />}
                  loading={downloadLoading}
                  disabled={shouldDisableAnalysisDownload}
                  onClick={(e) =>
                    handleDownloadAnalysis(e, contentFile[0] || null)
                  }
                />
              </Tooltip>
            )}

            <Tooltip title="Delete">
              <Button
                size="small"
                icon={<DeleteOutlined />}
                onClick={(e) => {
                  if (message.isLoading) return;
                  onDelete(e);
                }}
              />
            </Tooltip>
          </div>
        </div>
      </div>

      <Modal
        centered
        title={
          <span style={{ fontSize: "16px", fontWeight: 500 }}>
            Share Feedback
          </span>
        }
        open={feedbackModalOpen}
        onCancel={() => setFeedbackModalOpen(false)}
        destroyOnHidden
        className={styles.feedbackModal}
        okButtonProps={
          {
            // disabled: !feedbackText?.trim(),   // disable if empty
          }
        }
        footer={null}
      >
        <TextArea
          rows={3}
          placeholder="Tell us what went wrong..."
          value={feedbackText}
          onChange={(e) => setFeedbackText(e.target.value)}
          className={`${styles.input} ${styles.feedbackBox}`}
          onPressEnter={(e) => {
            e.preventDefault(); // prevent newline
            // if (!feedbackText?.trim()) return;
            sendFeedback(false, feedbackText.trim());
            setFeedbackModalOpen(false);
          }}
        />

        <div className={styles.submitWrapper}>
          <button className={styles.submitBtn} onClick={handleSubmit}>
            Submit
          </button>
        </div>
      </Modal>
    </Card>
    // <></>
  );
};
export default MessageCard;
