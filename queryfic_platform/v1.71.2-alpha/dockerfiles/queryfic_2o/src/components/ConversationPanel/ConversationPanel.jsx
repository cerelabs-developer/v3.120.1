import { useEffect, useRef, useState } from "react";
import { useSelector, useDispatch } from "react-redux";
import {
  CloseOutlined,
  ArrowDownOutlined,
  UploadOutlined,
} from "@ant-design/icons";
import { message } from "antd";
import SendBar from "../SendBar/SendBar";
import MessageCard from "../MessageCard/MessageCard";
import {
  addMessage,
  setCurrentChat,
  startQnaStreaming,
  clearTempMessages,
} from "../../store/chatSlice";
import styles from "./ConversationPanel.module.css";
import { selectUnifiedMessages } from "../../store/selectors/chatSelectors";
import FooterPage from "../Footer/Footer";
import { textToBase64 } from "../../utils/helper";
import { buildCreateNewChatPayload } from "../../utils/helper";
import { v4 as uuidv4 } from "uuid";
import config from "../../data/config";
import { getAllDocumentUUIDsFromFolder } from "../../utils/apiHelper";

const ConversationPanel = (props) => {
  const dispatch = useDispatch();
  const messagesEndRef = useRef(null);
  const scrollContainerRef = useRef(null);
  const isUserNearBottomRef = useRef(true);
  const prevChatIdRef = useRef(null);
  const currentChatId = useSelector((s) => s.chat.currentChatId);
  const presentChatObj = useSelector((state) => state.chat.currentSingleChat);
  const currentSingleChat = useSelector(selectUnifiedMessages);
  // Sources panel state
  const [chatStarted, setChatStarted] = useState(false);
  const [showSources, setShowSources] = useState(false);
  const [currentSources, setCurrentSources] = useState([]);
  const [activeSourceMessageId, setActiveSourceMessageId] = useState(null);
  const currentApp = useSelector((s) => s.chat.currentApp);
  const [isHrChatBotFileUploadAllowed, setIsHrChatBotFileUploadAllowed] =
    useState(false);
  const [uploadButtonHRClicked, setUploadButtonHRClicked] = useState(false);
  const [queryType, setQueryType] = useState(null);
  const isChatStreaming = useSelector(
    (s) => !!(s.chat.streamingChats && s.chat.streamingChats[currentChatId]),
  );
  const session = useSelector((state) => state.session.user);
  const sendBarRef = useRef(null);
  const [suggestionsExpanded, setSuggestionsExpanded] = useState(false);
  const [showRestorePopup, setShowRestorePopup] = useState(false);
  const [pendingConversationId, setPendingConversationId] = useState(null);

const getStoredUUID = (appName) => {
  try {
    const raw = localStorage.getItem('conversationUUID');
    if (!raw) return null;
    const parsed = JSON.parse(raw);
    if (typeof parsed !== 'object' || Array.isArray(parsed)) return null;
    return parsed[appName] || null;
  } catch {
    return null;
  }
};

const setStoredUUID = (appName, uuid) => {
  const existing = JSON.parse(localStorage.getItem('conversationUUID') || '{}');
  existing[appName] = uuid;
  localStorage.setItem('conversationUUID', JSON.stringify(existing));
};

const clearStoredUUID = (appName) => {
  const existing = JSON.parse(localStorage.getItem('conversationUUID') || '{}');
  delete existing[appName];
  localStorage.setItem('conversationUUID', JSON.stringify(existing));
};

  useEffect(() => {
    const handleKeyDown = (e) => {
      // Ignore when typing inside textarea
      if (e.target.tagName === "TEXTAREA") return;

      if (e.key === "Enter") {
        if (sendBarRef.current?.hasText()) {
          e.preventDefault();
          sendBarRef.current.submit();
        }
      }
    };

    document.addEventListener("keydown", handleKeyDown);
    return () => document.removeEventListener("keydown", handleKeyDown);
  }, []);

// Initialize conversation on mount
useEffect(() => {
  if (!currentChatId) {
    const newId = uuidv4();
    dispatch(setCurrentChat(newId));
  }
}, []);

useEffect(() => {
  if (!currentApp?.A_Name) return;
  const newId = uuidv4();
  dispatch(setCurrentChat(newId));
}, [currentApp?.A_Name]);

// Monitor for new chat creation (when currentChatId becomes null) AND check for stored draft
useEffect(() => {
  const metadata = JSON.parse(currentApp?.A_Metadata || "{}");
  const appName = currentApp?.A_Name;
  const isConversationLevel = metadata?.QueryRootLevel?.toLowerCase() === "conversation";
  
  if (isConversationLevel && !currentChatId) {
    const storedId = getStoredUUID(appName);  // ✅ app-specific
    
    if (storedId) {
      setPendingConversationId(storedId);
      setShowRestorePopup(true);
    } else {
      const newId = uuidv4();
      dispatch(setCurrentChat(newId));
    }
  } else if (!isConversationLevel && !currentChatId) {
    const newId = uuidv4();
    dispatch(setCurrentChat(newId));
  }
}, [currentChatId, currentApp]);

// Check for stored draft when chat has no messages
useEffect(() => {
  const metadata = JSON.parse(currentApp?.A_Metadata || "{}");
  const appName = currentApp?.A_Name;
  const isConversationLevel = metadata?.QueryRootLevel?.toLowerCase() === "conversation";
  
  if (isConversationLevel && currentChatId) {
    const storedId = getStoredUUID(appName);  // ✅ app-specific
    const hasMessages = currentSingleChat && currentSingleChat.length > 0;
    
    if (storedId && !hasMessages && storedId !== currentChatId && !showRestorePopup) {
      setPendingConversationId(storedId);
      setShowRestorePopup(true);
    }
  }
}, [currentApp, currentChatId, currentSingleChat, showRestorePopup]);

  useEffect(() => {
  if (!currentChatId) {
    setChatStarted(false);
    return;
  }

  if (!currentSingleChat?.length) return;

    // If chat changed, scroll to bottom
    if (prevChatIdRef.current !== currentChatId) {
      setShowSources(false);
      setCurrentSources([]);
      setActiveSourceMessageId(null);
      prevChatIdRef.current = currentChatId;
      isUserNearBottomRef.current = true;
      setTimeout(() => {
        const el = scrollContainerRef.current;
        if (!el) return;
        el.scrollTo({ top: el.scrollHeight, behavior: "smooth" });
      }, 100);
    }
  }, [currentChatId, currentSingleChat]);

  // Auto-scroll during streaming if user is near bottom
  // Auto-scroll during streaming if user is near bottom
  useEffect(() => {
    if (!isChatStreaming) return;
    if (!isUserNearBottomRef.current) return;

    const el = scrollContainerRef.current;
    if (!el) return;
    el.scrollTo({ top: el.scrollHeight, behavior: "smooth" });
  }, [currentSingleChat, isChatStreaming]);

  const closeSources = () => {
    setShowSources(false);
    setActiveSourceMessageId(null);
  };
  console.log(currentSources, activeSourceMessageId, "activeSourceMessageId");

  const handleMessageClick = (message) => {
    if (!message.derivedDocuments?.length) {
      setShowSources(false);
      return;
    }

    setCurrentSources(message.derivedDocuments);
    setActiveSourceMessageId(message.datetime);
    setShowSources(true);
  };
  const onSend = async ({ text, type }) => {
    try {
      //  return;
      setShowSources(false);
      setCurrentSources([]);
      setActiveSourceMessageId(null);
      const isNewChat = !currentChatId;
      const conversationKey = isNewChat ? uuidv4() : currentChatId;

      if (isNewChat) {
        dispatch(setCurrentChat(conversationKey));
        dispatch(clearTempMessages(conversationKey));
      }

      const messageId = `qna_${Date.now()}`;
      //  return;

      const metadata = JSON.parse(currentApp?.A_Metadata || "{}");

      console.log("uudi dlist found", metadata.QueryRoot);
      // const allfolderDocumentsUuids = await getAllDocumentUUIDsFromFolder(
      //   metadata.QueryRoot,
      //   session.accessToken,
      // );
      
      let allfolderDocumentsUuids = [];

      if (metadata?.QueryRootLevel?.toLowerCase() === "conversation") {
        // conversation level — fetch from subfolder only — block if empty
        allfolderDocumentsUuids = await getAllDocumentUUIDsFromFolder(
          `${metadata.QueryRoot}/${conversationKey}`,
          session.accessToken,
          console.log('The queryroot is - ', `${metadata.QueryRoot}/${conversationKey}`)
        );
        if (!allfolderDocumentsUuids.length) {
          message.warning("No documents available. Please upload a document to start asking questions.");
          return;
        }
      } else if (metadata?.QueryRootLevel?.toLowerCase() === "app") {
        // app level — fetch from root folder — block if empty
        allfolderDocumentsUuids = await getAllDocumentUUIDsFromFolder(
          metadata.QueryRoot,
          session.accessToken,
        );
        if (!allfolderDocumentsUuids.length) {
          message.warning("No documents available. Please upload a document to start asking questions.");
          return;
        }
      } else {
        // knowledge level — pass whatever comes back including empty — backend handles it
        allfolderDocumentsUuids = await getAllDocumentUUIDsFromFolder(
          metadata.QueryRoot,
          session.accessToken,
        );
            }
      // Clear localStorage on successful query (conversation now in DB)
      const isConversationLevel = metadata?.QueryRootLevel?.toLowerCase() === "conversation";
      if (isConversationLevel && currentChatId) {
        const storedId = getStoredUUID(currentApp?.A_Name);  // ✅ app-specific
        if (storedId === currentChatId) {
          clearStoredUUID(currentApp?.A_Name);  // ✅ only clears this app's entry
        }
      }
      
      setChatStarted(true);
      // return;
      const encodedText = textToBase64(
        JSON.stringify({
          Text: text,
          DataObjectUUID: allfolderDocumentsUuids,
        }),
      );

      console.log(encodedText, "EncodedTextt");
      // Check condition and add key

      const msg_data = {
        agentName: currentApp?.AgentName,
        encodedObject: encodedText,
        userId: session.userid,
        accessToken: session.accessToken,
        conversationContextKey: conversationKey,
        queryType: type,
      };
      if (
        config.conversationDataSourceType[
          metadata.QueryRootLevel?.toLowerCase()
        ]
      ) {
        msg_data.Conversation_Data_Source_Type =
          config.conversationDataSourceType[
            metadata.QueryRootLevel?.toLowerCase()
          ];
      }

      const payload = buildCreateNewChatPayload(msg_data);

      //else payload.Conversation_Data_Source_Type ="Knowledge Base";

      console.log(payload, "updated payload");
      // Add message immediately
      dispatch(
        addMessage({
          chatId: conversationKey,
          message: {
            id: messageId,
            question: text,
            answer: "",
            isLoading: true,
            isComplete: false,
            datetime: new Date().toISOString(),
            queryType: type,
          },
        }),
      );
      // Auto-scroll to bottom when sending message
      isUserNearBottomRef.current = true;
      setTimeout(() => {
        const el = scrollContainerRef.current;
        if (el) {
          el.scrollTo({ top: el.scrollHeight, behavior: "smooth" });
        }
      }, 100);

      // Start streaming
      dispatch(
        startQnaStreaming({
          generateUrl: `${config.TASK}/task_adapter/process`,
          streamUrl: `${config.TASK}/task_adapter/qna_stream_output`,
          payload,
          chatId: conversationKey,
          messageId,
          isNewChat,
          getChatsUrl: `${config.CHAT}/user_chats`,
          pollUrl: `${config.TASK}/task_adapter/get_all_task_outputs`,
          singleChat: `${config.CHAT}/read_row_using_conversation_uuid`,
          agentName: currentApp?.AgentName,
        }),
      );
    } catch (err) {
      console.error("Send failed", err);
    }
  };
  const scrollToBottom = () => {
    const el = scrollContainerRef.current;
    if (!el) return;

    el.scrollTo({ top: el.scrollHeight, behavior: "smooth" });
    isUserNearBottomRef.current = true;
    props.toggleShowSource(false);
  };
  console.log(currentSingleChat, "currentSingleChat", currentChatId);
  console.log(isUserNearBottomRef.current, "isUserNearBottomRef");
  return (
    <>
      <div className={styles.conversationRoot}>
        <div
          style={{
            display: "flex",
            justifyContent: "center",
            height: "calc(100vh - 150px)",
          }}
        >
          {/* MAIN CONTENT AREA */}
          <div
            style={{
              flex: 1,
              display: "flex",
              flexDirection: "column",
            }}
          >
            <div
              className={`${styles.conversationContent} ${(currentChatId && (chatStarted || currentSingleChat?.length > 0)) ? styles.conversationContentFull : ""} ${suggestionsExpanded ? styles.conversationContentCompact : ""}`}
              ref={scrollContainerRef}
              onScroll={() => {
                const el = scrollContainerRef.current;
                if (!el) return;

                const threshold = 120; // px from bottom
                const isNearBottom =
                  el.scrollHeight - el.scrollTop - el.clientHeight < threshold;

                isUserNearBottomRef.current = isNearBottom;
                props.toggleShowSource(!isNearBottom);
              }}
            >
              {isHrChatBotFileUploadAllowed && (
                <button
                  className={styles.uploadBtn}
                  onClick={() => setUploadButtonHRClicked(true)}
                >
                  <UploadOutlined className={styles.uploadBtnIcon} />
                  Add File
                </button>
              )}
              {(!chatStarted && !currentSingleChat?.length) ? (
                <div className={styles.welcomeBox}>
                  <h2 className={styles.welcomeTitle}>
                    {config?.chatbotWelcomeTitle}
                    <span className={styles.welcomeUser}>
                      {session?.username?.charAt(0).toUpperCase() +
                        session?.username?.slice(1)}
                    </span>
                  </h2>

                  <p className={styles.welcomeSubtitle}>
                    {config?.chatBotDescription}
                  </p>
                </div>
              ) : (
                <div className={styles.qnaList}>
                  {currentSingleChat?.map((m) => (
                    <MessageCard
                      key={m?.datetime}
                      message={m}
                      handleMessageClick={handleMessageClick}
                      setQueryType={setQueryType}
                      cId={presentChatObj?.C_Id}
                      Conversation_UUID={presentChatObj?.Conversation_UUID}
                      isChatStreaming={isChatStreaming}
                    />
                  ))}
                  <div ref={messagesEndRef} />
                </div>
              )}
              {props.showScrollDown && currentChatId && (
                <div className={styles.scrollDown} onClick={scrollToBottom}>
                  <ArrowDownOutlined />
                </div>
              )}
            </div>

            <div className={styles.sendbarWrap}>
              <SendBar
                ref={sendBarRef}
                onSend={onSend}
                placeholderText={config?.chatbotPlaceHolder}
                type={queryType}
                setType={setQueryType}
                isChatExist={currentChatId || chatStarted}
                setIsHrChatBotFileUploadAllowed={
                  setIsHrChatBotFileUploadAllowed
                }
                clickedOnHRUplaod={uploadButtonHRClicked}
                setHROpenModal={setUploadButtonHRClicked}
                onExpandChange={setSuggestionsExpanded}
              />
            </div>
          </div>

          {/* SOURCES PANEL - RIGHT SIDE (Only for Get Answers) */}

	          {showSources && currentSources.length > 0 && (
            <div className={styles.sourcesPanel}>
              <div className={styles.sourcesHeader}>
                <span>Sources</span>
                <CloseOutlined onClick={() => setShowSources(false)} />
              </div>

              <div className={styles.sourcesList}>
                {currentSources.map((doc, i) => (
                  <div key={i} className={styles.sourceItem}>
                    <span className={styles.sourceIndex}>{i + 1}</span>
                    <span className={styles.sourceTitle}>{doc.title}</span>
                    {(doc.url || doc.link || doc.source) && (
                      <button
                        className={styles.sourceOpenBtn}
                        onClick={() => {
                          const href = doc.url || doc.link || doc.source;
                          if (href) window.open(href, "_blank");
                        }}
                      >
                        Open
                      </button>
                    )}
                  </div>
                ))}
              </div>
            </div>
          )}
        </div>
      </div>
      <FooterPage />
        {showRestorePopup && (
          <div className={styles.popupOverlay}>
            <div className={styles.popupContent}>
              {/* X = same old NO logic */}
              <button
                className={styles.closeBtn}
                onClick={() => {
                  clearStoredUUID(currentApp?.A_Name);
                  setShowRestorePopup(false);
                  setPendingConversationId(null);
                }}
              >
                x
              </button>

              <h3>Restore Draft Chat?</h3>

              <p>You have an unsaved draft.</p>
              <p>Do you want to restore it?</p>

              <div className={styles.popupButtons}>
                {/* Restore = same old YES logic */}
                <button
                  onClick={() => {
                    dispatch(setCurrentChat(pendingConversationId));
                    setShowRestorePopup(false);
                    setPendingConversationId(null);
                  }}
                >
                  Restore
                </button>
              </div>
            </div>
          </div>
        )}
    </>
  );
};

export default ConversationPanel;
