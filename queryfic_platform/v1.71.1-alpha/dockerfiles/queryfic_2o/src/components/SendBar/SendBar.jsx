import React, {
  useImperativeHandle,
  useState,
  forwardRef,
  useEffect,
  useRef,
} from "react";
import { Input } from "antd";
import { SendOutlined } from "@ant-design/icons";
import styles from "./SendBar.module.css";
import { useSelector } from "react-redux";
import config from "../../data/config";
import chatbotFAQ from "../../data/chatbot_faq.json";
import UploadAnalyseContract from "../UploadAnalyseContractModal/UploadAnalyseContractModal";
import { useTaskSocketUpdates } from "../../hooks/useTaskSocketUpdates";
import UploadFileInHRBot from "../uploadFileInHRBot/uploadFileInHRBot";

const { TextArea } = Input;

const SendBar = forwardRef(
  (
    {
      onSend,
      placeholderText,
      type,
      setType,
      isChatExist,
      setIsHrChatBotFileUploadAllowed,
      clickedOnHRUplaod,
      setHROpenModal,
      onExpandChange,
    },
    ref,
  ) => {
    const [text, setText] = useState("");
    const [openFileUploadModal, setOpenModal] = useState(false);
    const [showAll, setShowAll] = useState(false);
    const [truncatedMap, setTruncatedMap] = useState({});
    const suggestionRefs = useRef({});
    const INITIAL_COUNT = 4;
    // const AllowedFunctions = localStorage.getItem("roleFunctions").split(',')
    const roleFunctions =
      localStorage.getItem("roleFunctions")?.split(",") || [];

    const currentApp = JSON.parse(localStorage.getItem("currentApp") || "{}");
    const appFunctions = currentApp.Functions?.split(",") || [];
    const currentAppName = currentApp.A_Name;
    const normalize = (arr) => arr.map((fn) => fn.trim());

    const AllowedFunctions = normalize(appFunctions).filter((fn) =>
      normalize(roleFunctions).includes(fn),
    );
    // console.log("AllowedFunctions", AllowedFunctions);

    const [isGetAnswerAllowed, setIsGetAnswerAllowed] = useState(
      AllowedFunctions.includes(config?.chat?.Get_Answer?.function),
    );

    const [isGetDocumentAllowed, setIsGetDocumentAllowed] = useState(
      AllowedFunctions.includes(config?.chat?.Get_Document?.function),
    );

    const [isAnalyseContractAllowed, setIsAnalyseContractAllowed] = useState(
      AllowedFunctions.includes(config?.chat?.Analyse_contract?.function),
    );

    const [isuggessionAllowed, setIsuggessionAllowed] = useState(
      AllowedFunctions.includes(config?.chat?.HR_Chatbot_Suggession?.function),
    );
    const toggleShowAll = () => {
      const next = !showAll;
      setShowAll(next);
      onExpandChange?.(next);
    };
    const suggestedQuestions = Array.isArray(chatbotFAQ[currentAppName])
      ? chatbotFAQ[currentAppName]
      : [];
    const visibleSuggestions = showAll
      ? suggestedQuestions
      : suggestedQuestions.slice(0, INITIAL_COUNT);

    const session = useSelector((state) => state.session.user);

    const handleSuggestionClick = (question) => {
      //currently default type selected to GET ANSWER
      onSend({ text: question, type: config?.chat?.Get_Answer?.value });

      setShowAll(false);
      onExpandChange?.(false);
    };
    useEffect(() => {
      setIsHrChatBotFileUploadAllowed(
        AllowedFunctions.includes(
          config?.chat?.HR_Chatbot_File_Upload?.function,
        ),
      );
    }, []);

    useEffect(() => {
      if (type == null && isGetAnswerAllowed) {
        setType(config?.chat?.Get_Answer?.value);
      } else if (type == null && isGetDocumentAllowed) {
        setType(config?.chat?.Get_Document?.value);
      }
    }, [isGetAnswerAllowed, isGetDocumentAllowed]);

    // Check which suggestion buttons are actually truncated (scrollWidth > clientWidth)
    // Re-runs when visible suggestions change OR when the container resizes
    useEffect(() => {
      const checkTruncation = () => {
        const map = {};
        Object.entries(suggestionRefs.current).forEach(([i, el]) => {
          if (el) {
            map[i] = el.scrollWidth > el.clientWidth;
          }
        });
        setTruncatedMap(map);
      };

      // Small delay so the DOM has painted before we measure
      const raf = requestAnimationFrame(checkTruncation);

      // Also re-check if the container is resized (e.g. window resize)
      const observer = new ResizeObserver(checkTruncation);
      Object.values(suggestionRefs.current).forEach((el) => {
        if (el) observer.observe(el);
      });

      return () => {
        cancelAnimationFrame(raf);
        observer.disconnect();
      };
    }, [visibleSuggestions]);

    // useTaskSocketUpdates({
    //   socketUrl: `ws://${config.TASK_DAS_WS}/ws/getData/websocket`,
    //   enabled: initialFetchDone.current,
    //   setTasks,
    //   selectedTask:"selectedTask",
    //   taskName:"taskName",
    //   UH_Id: session.userid,
    // });

    const submit = () => {
      if (!text.trim()) return;
      onSend({ text: text.trim(), type });
      setText("");
    };
    useImperativeHandle(ref, () => ({
      submit,
      hasText: () => !!text.trim(),
    }));

    return (
      <div
        className={`${styles.sendWrapper} ${
          isChatExist ? styles.chatBottom : styles.chatCenter
        }`}
      >
        <div className={styles.suggestions}>
          {/* {isuggessionAllowed && suggestedQuestions.map((q, i) => (
      <button
        key={i}
        className={styles.suggestionBtn}
        onClick={() => handleSuggestionClick(q)}
      >
        {q}
      </button>
    ))} */}
        </div>
        <div className={styles.modes}>
          {isGetAnswerAllowed && isGetDocumentAllowed && (
            <button
              className={`${styles.modeBtn} chatbot-font ${
                type == config?.chat?.Get_Answer?.value ? styles.active : ""
              }`}
              onClick={() => setType(config?.chat?.Get_Answer?.value)}
            >
              Get Answers
            </button>
          )}
          {isGetAnswerAllowed && isGetDocumentAllowed && (
            <button
              className={`${styles.modeBtn} ${
                type == config?.chat?.Get_Document?.value ? styles.active : ""
              }`}
              onClick={() => setType(config?.chat?.Get_Document?.value)}
            >
              Get Documents
            </button>
          )}
          {isAnalyseContractAllowed && (
            <button
              className={`${styles.modeBtn} ${styles.active}`}
              onClick={() => {
                setType(config?.chat?.Generic_QAFast?.value);
                setOpenModal(true);
              }}
            >
              Analyse Contract
            </button>
          )}
          {/* {isHrChatBotFileUploadAllowed &&
             <button
            className={styles.uploadBtn}
            onClick={() => {setHROpenModal(true)}}
          >
            Upload File
          </button>} */}
        </div>

        <div className={styles.inputWrapper}>
          <TextArea
            value={text}
            onChange={(e) => setText(e.target.value)}
            placeholder={placeholderText}
            autoSize={{ minRows: 1, maxRows: 6 }}
            onPressEnter={(e) => {
              if (!e.shiftKey) {
                e.preventDefault();
                submit();
              }
            }}
          />

          <button
            className={`${styles.sendIcon} ${
              text.trim() ? styles.sendIconActive : ""
            }`}
            onClick={submit}
            disabled={!text.trim()}
          >
            <SendOutlined />
          </button>
        </div>

        {config.companyPolicyToggle && (
          <div className={styles.disclaimer}>{config.companyPolicyTC}</div>
        )}

        {/* <div className={styles.suggestions}>
          {isuggessionAllowed &&
            suggestedQuestions.map((q, i) => (
              <button
                key={i}
                className={styles.suggestionBtn}
                onClick={() => handleSuggestionClick(q)}
              >
                {q}
              </button>
            ))}
        </div> */}

        <div className={styles.suggestions}>
          {isuggessionAllowed && (
            <>
              {visibleSuggestions.map((q, i) => {
                const isLast = i === visibleSuggestions.length - 1;
                const hasMore =
                  suggestedQuestions.length > INITIAL_COUNT && !showAll;

                if (isLast && hasMore) {
                  return (
                    <div key={i} className={styles.lastSuggestionCell}>
                      <button
                        className={styles.suggestionBtn}
                        onClick={() => handleSuggestionClick(q)}
                        data-full={truncatedMap[i] ? q : undefined}
                      >
                        <span
                          className={styles.suggestionBtnInner}
                          ref={(el) => (suggestionRefs.current[i] = el)}
                        >
                          {q}
                        </span>
                      </button>
                      <button
                        className={styles.moreBtn}
                        onClick={toggleShowAll}
                      >
                        +{suggestedQuestions.length - INITIAL_COUNT} More
                      </button>
                    </div>
                  );
                }

                return (
                  <button
                    key={i}
                    className={styles.suggestionBtn}
                    onClick={() => handleSuggestionClick(q)}
                    data-full={truncatedMap[i] ? q : undefined}
                  >
                    <span
                      className={styles.suggestionBtnInner}
                      ref={(el) => (suggestionRefs.current[i] = el)}
                    >
                      {q}
                    </span>
                  </button>
                );
              })}

              {/* Show Less appears after all items when expanded */}
              {showAll && suggestedQuestions.length > INITIAL_COUNT && (
                <button className={styles.moreBtn} onClick={toggleShowAll}>
                  Show Less
                </button>
              )}
            </>
          )}
        </div>
        {!config.companyPolicyToggle && (
          <div className={styles.disclaimer}>{config.companyPolicyTC}</div>
        )}

        <UploadAnalyseContract
          description={""}
          isOpen={openFileUploadModal}
          onClose={() => setOpenModal(false)}
          onSubmit={""}
          selectedTask={"Analyse Contract"}
          key="AnalyseContract"
        />

        <UploadFileInHRBot
          description={
            "Upload a policy document to make it accessible across the application for"
          }
          isOpen={clickedOnHRUplaod}
          onClose={() => setHROpenModal(false)}
          onSubmit={""}
          selectedTask={"Hr Chatbot Upload"}
          key="HrBotUpload"
        />
      </div>
    );
  },
);

export default SendBar;