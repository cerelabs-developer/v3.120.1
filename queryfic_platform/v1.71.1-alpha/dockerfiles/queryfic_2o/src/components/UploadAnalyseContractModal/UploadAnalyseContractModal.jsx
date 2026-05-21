import axios from "axios";
import { useState, useEffect } from "react";
import styles from "./UploadAnalyseContractModal.module.css";
import {
  fetchTaskOutputFiles,
  validateFileType,
  textToBase64_1,
  sleep,
} from "../../utils/helper";
import { useSelector, useDispatch } from "react-redux";
import {
  addMessage,
  setCurrentChat,
  clearTempMessages,
  updateMessage,
  loadChats,
} from "../../store/chatSlice";

import { v4 as uuidv4 } from "uuid";
import config from "../../data/config";
import { selectUnifiedMessages } from "../../store/selectors/chatSelectors";

const ANALYSE_POLL_INTERVAL_MS = 5000;
const ANALYSE_MAX_POLL_ATTEMPTS = 6000;

const wait = (ms) => new Promise((resolve) => setTimeout(resolve, ms));

const logError = (label, error, extra = {}) => {
  console.error(label, {
    message: error?.message,
    stack: error?.stack,
    response: error?.response?.data,
    status: error?.response?.status,
    ...extra,
  });
};

const getCompletedStepCount = (steps) =>
  steps.filter((step) =>
    String(step?.Status || "")
      .toLowerCase()
      .includes("completed"),
  ).length;

const getOrderValue = (step) =>
  Number(
    step?.Order ??
      step?.Task_Order ??
      step?.TaskOrder ??
      step?.Execution_Order ??
      step?.Sequence ??
      0,
  );

const getStepCountFromOrders = (steps = []) => {
  const orderValues = steps.map(getOrderValue).filter((order) => order > 0);

  if (orderValues.length) {
    return Math.max(...orderValues);
  }

  return steps.length;
};

const getUsecaseProfileName = (taskOutput) =>
  taskOutput?.Function_Name ||
  taskOutput?.FunctionName ||
  taskOutput?.Usecase_Profile_Name ||
  taskOutput?.UsecaseProfileName ||
  "";

const fetchTaskChainOrderCount = async (profileName) => {
  if (!profileName) return 0;

  try {
    const response = await axios.get(
      `${config.TASK}/taskadapter/task_ui_config_taskchain`,
      {
        params: {
          pstr_usecase_profile_name: profileName,
        },
      },
    );

    const chain = response.data?.content || [];

    if (!Array.isArray(chain) || !chain.length) return 0;

    return getStepCountFromOrders(chain) || chain.length;
  } catch (err) {
    logError("Failed to fetch task chain order count", err, {
      profileName,
    });
    return 0;
  }
};

const getTaskRunState = (taskOutput) => {
  const taskStatus = String(
    taskOutput?.TaskStatus || taskOutput?.Status || "",
  ).toLowerCase();

  const steps = Array.isArray(taskOutput?.Data) ? taskOutput.Data : [];

  const isChainingComplete =
    taskOutput?.Is_Chaining_Completed === true ||
    taskOutput?.Is_Chaining_Completed === "true";

  const hasFailedStep = steps.some((step) =>
    String(step?.Status || "")
      .toLowerCase()
      .includes("failed"),
  );

  const allStepsCompleted =
    steps.length > 0 &&
    steps.every((step) =>
      String(step?.Status || "")
        .toLowerCase()
        .includes("completed"),
    );

  if (
    taskStatus.includes("failed") ||
    taskStatus.includes("error") ||
    hasFailedStep
  ) {
    return "failed";
  }

  if (
    taskStatus.includes("completed") &&
    (isChainingComplete || !steps.length || allStepsCompleted)
  ) {
    return "completed";
  }

  if (isChainingComplete && allStepsCompleted) {
    return "completed";
  }

  return "running";
};

const getProgressMessage = ({ completedCount, totalCount }) => {
  const hasTotal = totalCount > 0;

  if (completedCount < 0) {
    return "Analyzing contract";
  }

  if (hasTotal && completedCount >= Math.ceil(totalCount / 2)) {
    return "Generating contract analysis report";
  }

  return "Preparing contract analysis report";
};

const getDownloadableOutputFiles = async (contextKey) => {
  try {
    const files = await fetchTaskOutputFiles(contextKey);

    return (Array.isArray(files) ? files : [files]).filter(
      (file) => file?.File_base64 && (file?.File_name || file?.Output_name),
    );
  } catch (err) {
    logError("Failed to fetch analysis output files", err, {
      contextKey,
    });
    return [];
  }
};

const pollAnalyseCompletion = async (contextKey, onProgress) => {
  let taskChainOrderCount = 0;

  for (let attempt = 0; attempt < ANALYSE_MAX_POLL_ATTEMPTS; attempt += 1) {
    await wait(attempt === 0 ? 1000 : ANALYSE_POLL_INTERVAL_MS);

    let response;

    try {
      response = await axios.get(
        `${config.TASK}/task_adapter/get_all_task_outputs_ext`,
        {
          params: {
            tr_context_key: contextKey,
          },
        },
      );
    } catch (pollApiErr) {
      logError("Polling API request failed", pollApiErr, {
        contextKey,
        attempt,
      });

      // throw new Error("Unable to fetch analysis progress.");
    }

    const taskState = getTaskRunState(response.data);

    const steps = Array.isArray(response.data?.Data) ? response.data.Data : [];

    if (!taskChainOrderCount) {
      taskChainOrderCount = await fetchTaskChainOrderCount(
        getUsecaseProfileName(response.data),
      );
    }

    const completedCount = getCompletedStepCount(steps);

    const totalCount = taskChainOrderCount || getStepCountFromOrders(steps);

    onProgress?.(
      getProgressMessage({
        completedCount,
        totalCount,
        taskState,
      }),
    );

    if (taskState === "completed") {
      return {
        taskOutput: response.data,
        completedCount,
        totalCount,
      };
    }

    if (taskState === "failed") {
      throw new Error("Contract analysis failed.");
    }
  }

  throw new Error("Contract analysis is taking longer than expected.");
};

const UploadAnalyseContract = ({ isOpen, onClose, selectedTask }) => {
  const [file, setFile] = useState(null);
  const [textValue, setTextValue] = useState("");
  const [inputType, setInputType] = useState("file");
  const [taskName, setTaskName] = useState(selectedTask || "");
  const [error, setError] = useState("");
  const [loading, setLoading] = useState(false);

  const currentSingleChat = useSelector(selectUnifiedMessages);

  const dispatch = useDispatch();

  const userData = useSelector((state) => state.session.user);

  const currentApp = useSelector((s) => s.chat.currentApp);

  const currentChatId = useSelector((s) => s.chat.currentChatId);

  let metadata = {};

  try {
    metadata = JSON.parse(currentApp?.A_Metadata || "{}");
  } catch (err) {
    logError("Failed to parse metadata", err);
    metadata = {};
  }

  useEffect(() => {
    if (isOpen) {
      setFile(null);
      setTextValue("");
      setInputType("file");
      setTaskName(selectedTask || "");
      setError("");
      setLoading(false);
    }
  }, [isOpen, selectedTask]);

  if (!isOpen) return null;

  const generateUUID = (fileName) => {
    const nameWithoutExt = fileName.replace(/\.[^/.]+$/, "");
    return `${nameWithoutExt}_${uuidv4()}`;
  };

  const handleSubmit = async (e) => {
    e.preventDefault();

    if (loading) return;

    setError("");
    setLoading(true);

    try {
      let fileToProcess = file;

      if (inputType === "text") {
        if (!textValue.trim()) {
          setError("Text cannot be empty.");
          setLoading(false);
          return;
        }

        const blob = new Blob([textValue], {
          type: "text/plain",
        });

        fileToProcess = new File([blob], "input.txt", {
          type: "text/plain",
        });
      }

      if (!fileToProcess) {
        setError("Please provide input.");
        setLoading(false);
        return;
      }

      const reader = new FileReader();

      reader.onload = async () => {
        let conversationKey;
        let messageId;

        try {
          const base64String = reader.result.split(",")[1];

          const { extension, err } = validateFileType(
            fileToProcess.name,
            taskName,
          );

          if (err) {
            setError(err);
            setFile(null);
            setLoading(false);
            return;
          }

          if (!userData?.accessToken) {
            throw new Error("Access token not found.");
          }

          const isConversationLevel =
            metadata?.QueryRootLevel?.toLowerCase() === "conversation";

          conversationKey = currentChatId;

          if (!conversationKey) {
            conversationKey = uuidv4();

            dispatch(setCurrentChat(conversationKey));

            dispatch(clearTempMessages(conversationKey));
          }

          messageId = `analyse_${Date.now()}`;

          dispatch(
            addMessage({
              chatId: conversationKey,
              message: {
                id: messageId,
                question: `Analyse Contract: ${fileToProcess.name}`,
                contextKey: null,
                conversationContextKey: conversationKey,
                answer: "",
                isLoading: true,
                isComplete: false,
                datetime: new Date().toISOString(),
                queryType: "Analyse Contract",
                intermediateMessage: "Uploading contract for analysis",
              },
            }),
          );

          handleClose();

          const new_uuid = generateUUID(fileToProcess.name);

          const encodedText = textToBase64_1(
            JSON.stringify({
              Text: `Analyse Contract: ` + fileToProcess.name,
              DataObjectUUID: [],
              base64String: base64String,
            }),
          );

          const payload = {
            TaskMetaData: {
              Agent_Name: "4_Cybersecurity_Assistant_Chatbot",
              Show_Report: true,
              User_Id: userData?.userid,
              Folder_Path: metadata?.QueryRoot,
              Data_Object_UUID: new_uuid,
              Pagewise_Segmentation: "True",
              Document_Type: "Other",
              Document_Title: fileToProcess.name.split(".")[0],
              File_Name: fileToProcess.name,
              DocumentUUID: [new_uuid],
              Conversation_Context_Key: conversationKey,
              Source_of_documents: true,
            },

            AccessToken: userData.accessToken,
            TaskFunction: "Analyse_Contract",
            UH_Id: userData.userid,
            TaskContextKey: uuidv4(),

            Task: [
              {
                Object: encodedText,
                ObjectSourceFileName: fileToProcess.name,
                ObjectFormat: extension,
              },
            ],

            TaskType_Id: 2,
          };

          if (isConversationLevel) {
            const appName = currentApp?.A_Name;

            const isNewConversation = !currentSingleChat?.length;

            let existing = {};

            try {
              const raw = localStorage.getItem("conversationUUID");

              const parsed = JSON.parse(raw);

              if (
                parsed !== null &&
                typeof parsed === "object" &&
                !Array.isArray(parsed)
              ) {
                existing = parsed;
              }
            } catch (storageErr) {
              logError(
                "Failed to parse conversationUUID from localStorage",
                storageErr,
              );

              existing = {};
            }

            const conversationUUID = currentChatId;

            if (isNewConversation && !existing[appName]) {
              existing[appName] = conversationUUID;

              localStorage.setItem(
                "conversationUUID",
                JSON.stringify(existing),
              );
            }

            payload.TaskMetaData.Folder_Path = `${metadata?.QueryRoot}/${conversationUUID}`;
          }

          let response;

          try {
            response = await axios.post(
              `${config.TASK}/task_adapter/process`,
              payload,
            );

            console.log("Contract analysis API response:", response?.data);
          } catch (apiErr) {
            logError("Contract analysis API failed", apiErr, {
              payload,
              fileName: fileToProcess?.name,
            });

            throw new Error(
              apiErr?.response?.data?.message ||
                "Failed to start contract analysis.",
            );
          }

          const data = response.data;

          const contextKey =
            data?.ContextKey || data?.Response?.[0]?.ContextKey;

          if (!contextKey) {
            throw new Error("ContextKey not received from analysis request.");
          }

          dispatch(
            updateMessage({
              chatId: conversationKey,
              messageId,
              updates: {
                contextKey,
                intermediateMessage: "Preparing analysis report",
              },
            }),
          );

          try {
            const getChatsUrl = `${config.CHAT}/user_chats`;

            if (getChatsUrl && payload?.UH_Id) {
              await sleep(5000);

              dispatch(
                loadChats({
                  chatUrl: getChatsUrl,
                  userId: payload?.UH_Id,
                  AgentName: payload?.TaskMetaData?.Agent_Name,
                }),
              );
            }
          } catch (chatErr) {
            logError("Error while loading chats", chatErr);
          }

          pollAnalyseCompletion(contextKey, (progressMessage) => {
            dispatch(
              updateMessage({
                chatId: conversationKey,
                messageId,
                updates: {
                  intermediateMessage: progressMessage,
                },
              }),
            );
          })
            .then(async () => {
              const downloadableFiles =
                await getDownloadableOutputFiles(contextKey);
              const hasDownloadableFiles = downloadableFiles.length > 0;

              dispatch(
                updateMessage({
                  chatId: conversationKey,
                  messageId,
                  updates: {
                    answer: hasDownloadableFiles
                      ? ""
                      : "Contract analysis completed, but no downloadable report was returned.",
                    downloadableFiles,
                    isLoading: false,
                    isComplete: true,
                    intermediateMessage: null,
                  },
                }),
              );
            })
            .catch((pollErr) => {
              logError("Polling contract analysis failed", pollErr, {
                contextKey,
              });

              dispatch(
                updateMessage({
                  chatId: conversationKey,
                  messageId,
                  updates: {
                    answer:
                      pollErr?.message ||
                      "Contract analysis could not be completed.",
                    isLoading: false,
                    isComplete: false,
                    intermediateMessage: null,
                    error: pollErr?.message,
                  },
                }),
              );
            });
        } catch (err) {
          logError("Error during contract analysis flow", err, {
            fileName: fileToProcess?.name,
            taskName,
            conversationKey,
            messageId,
          });

          if (conversationKey && messageId) {
            dispatch(
              updateMessage({
                chatId: conversationKey,
                messageId,
                updates: {
                  answer: "Contract analysis could not be started.",
                  isLoading: false,
                  isComplete: false,
                  intermediateMessage: null,
                  error: err?.message,
                },
              }),
            );
          }

          setError(err?.message || "Something went wrong.");
        } finally {
          setLoading(false);
        }
      };

      reader.onerror = (event) => {
        logError("FileReader failed while reading file", event, {
          fileName: fileToProcess?.name,
          fileType: fileToProcess?.type,
          fileSize: fileToProcess?.size,
        });

        setError("Failed to read file.");
        setLoading(false);
      };

      try {
        reader.readAsDataURL(fileToProcess);
      } catch (readErr) {
        logError("Failed to initiate file reading", readErr, {
          fileName: fileToProcess?.name,
        });

        setError("Unable to process selected file.");
        setLoading(false);
      }
    } catch (err) {
      logError("Unexpected error in handleSubmit", err);

      setError("An error occurred.");
      setLoading(false);
    }
  };

  const handleClose = () => {
    onClose();
  };

  return (
    <div className={styles.modalOverlay}>
      <div className={styles.modalContent}>
        <div className={styles.title}>Analyse Contract</div>

        <form onSubmit={handleSubmit}>
          <div className={styles.optionGroup}>
            <div
              className={`${styles.optionBtn} ${
                inputType === "file" ? styles.selected : ""
              }`}
              onClick={() => {
                setInputType("file");
                setTextValue("");
              }}
            >
              Add File
            </div>

            <div
              className={`${styles.optionBtn} ${
                inputType === "text" ? styles.selected : ""
              }`}
              onClick={() => {
                setInputType("text");
                setFile(null);
              }}
            >
              Add Text
            </div>
          </div>

          <div className={styles.formGroup}>
            <label style={{ marginBottom: "10px" }}>
              <span className={styles.required}>*</span>

              {inputType === "file" ? "Select Contract" : "Enter text"}
            </label>

            {inputType === "file" ? (
              <>
                <input
                  type="file"
                  id="fileUpload"
                  onChange={(e) => setFile(e.target.files[0])}
                  hidden
                />

                <label htmlFor="fileUpload" className={styles.fileWrapper}>
                  <span>{file ? file.name : "No file selected"}</span>

                  <span className={styles.fileBtn}>Browse</span>
                </label>
              </>
            ) : (
              <input
                type="text"
                className={styles.input}
                placeholder="Enter text"
                value={textValue}
                onChange={(e) => setTextValue(e.target.value)}
              />
            )}
          </div>

          {error && <p className={styles.errorText}>{error}</p>}

          <div className={styles.actions}>
            <button
              type="button"
              className={styles.analyse}
              onClick={handleClose}
              disabled={loading}
            >
              Cancel
            </button>

            <button type="submit" className={styles.analyse} disabled={loading}>
              {loading ? "Processing..." : "Analyse"}
            </button>
          </div>
        </form>
      </div>
    </div>
  );
};

export default UploadAnalyseContract;
