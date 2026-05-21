import { createSlice, createAsyncThunk } from "@reduxjs/toolkit";
import api, {
  createNewChatAndUpdateChat,
  deleteConversationChat,
  deleteSingleChat,
  generateAnswer,
  getAllOutputData,
  getChatLogPdfBase64,
  getChats,
  getSingleChat,
  // getStreamingOutput,
  renameConversationChat,
  searchChatApi,
  addFeedback,
} from "../utils/apiHelper";
import { sleep } from "../utils/helper";
import { message } from "antd";
import config from "../data/config";

// Async Thunks

export const submitFeedback = createAsyncThunk(
  "/submitFeedback",
  async ({ url, payload }, { rejectWithValue }) => {
    try {
      return await addFeedback(url, payload);
    } catch (err) {
      return rejectWithValue(
        err.response?.data?.message || "Failed to submitFeedback"
      );
    }
  }
);

export const createNewChatAndUpdate = createAsyncThunk(
  "chat/createNewChat",
  async ({ chatUrl, data }, { rejectWithValue }) => {
    try {
      return await createNewChatAndUpdateChat(chatUrl, data);
    } catch (err) {
      return rejectWithValue(
        err.response?.data?.message || "Failed to create new chat"
      );
    }
  }
);

export const loadChats = createAsyncThunk(
  "chat/loadChats",
  async ({ chatUrl, userId, AgentName }, { rejectWithValue }) => {
    try {
      return await getChats(chatUrl, userId, AgentName);
    } catch (err) {
      return rejectWithValue(
        err.response?.data?.message || "Failed to load chats"
      );
    }
  }
);

export const getSingleChatThunk = createAsyncThunk(
  "chat/getSingleChat",
  async ({ chatUrl, conversation_uuid }, { rejectWithValue }) => {
    try {
      return await getSingleChat(chatUrl, conversation_uuid);
    } catch (err) {
      return rejectWithValue(
        err.response?.data?.message || "Failed to fetch chat"
      );
    }
  }
);

export const renameChat = createAsyncThunk(
  "chat/renameChat",
  async (
    { renameChatUrl, Conversation_uuid, conversation_name, User_id },
    { rejectWithValue }
  ) => {
    try {
      return await renameConversationChat(
        renameChatUrl,
        Conversation_uuid,
        conversation_name,
        User_id
      );
    } catch (err) {
      return rejectWithValue(
        err.response?.data?.message || "Failed to rename chat"
      );
    }
  }
);
export const getChatLogPdf = createAsyncThunk(
  "chat/getChatLogPdf",
  async (data, { rejectWithValue }) => {
    try {
      return await getChatLogPdfBase64(data);
    } catch (err) {
      return rejectWithValue(
        err.response?.data || "Failed to download chat log PDF"
      );
    }
  }
);

export const deleteChat = createAsyncThunk(
  "chat/deleteChat",
  async ({ deleteChatUrl, conversation_uuid }, { rejectWithValue }) => {
    try {
      return await deleteConversationChat(deleteChatUrl, conversation_uuid);
    } catch (err) {
      return rejectWithValue(
        err.response?.data?.message || "Failed to delete chat"
      );
    }
  }
);
export const deleteQuestion = createAsyncThunk(
  "chat/deleteQuestion",
  async ({ deleteChatUrl, body, messageId }, { rejectWithValue }) => {
    try {
      await deleteSingleChat(deleteChatUrl, body);
      return { messageId };
    } catch (err) {
      return rejectWithValue(
        err.response?.data?.message || "Failed to delete Question"
      );
    }
  }
);

export const sendGenerateAnswerRequest = createAsyncThunk(
  "chat/generateAnswer",
  async ({ chatUrl, body }, { rejectWithValue }) => {
    try {
      return await generateAnswer(chatUrl, body);
    } catch (err) {
      console.log(err, "Error");
      return rejectWithValue(
        err.response?.data?.message || "Failed to sendGenerateAnswerRequest"
      );
    }
  }
);

export const startQnaStreaming = createAsyncThunk(
  "chat/startQnaStreaming",
  async (
    {
      generateUrl,
      streamUrl,
      payload,
      chatId,
      messageId,
      isNewChat,
      getChatsUrl,
      pollUrl,
      singleChat,
      agentName,
    },
    { dispatch, rejectWithValue }
  ) => {
    try {
      /* -------------------------------
         1. INITIAL REQUEST
      -------------------------------- */
      const initRes = await generateAnswer(generateUrl, payload);

      const contextKey =
        initRes?.ContextKey || initRes?.Response?.[0]?.ContextKey;

      if (!contextKey) {
        message.error("ContextKey not received from generateAnswer");
        throw new Error("ContextKey not received from generateAnswer");
      }

      // Mark message as loading
      // dispatch(slice.actions.setMessageLoading({ chatId, messageId }));
      dispatch(
        slice.actions.setChatStreaming({
          chatId,
          streaming: true,
        })
      );
      if (getChatsUrl && payload?.UH_Id) {
        await sleep(5000);

        dispatch(
          loadChats({
            chatUrl: getChatsUrl,
            userId: payload?.UH_Id,
            AgentName: agentName,
          })
        );
      }
      /* -------------------------------
         2. OPEN STREAM (SSE)
      -------------------------------- */
      const response = await fetch(streamUrl, {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify({
          Root_Tr_Context_Key: contextKey,
        }),
      });

      if (!response.body) {
        throw new Error("ReadableStream not supported");
      }

      const reader = response.body.getReader();
      const decoder = new TextDecoder("utf-8");

      let finalAnswer = "";

      while (true) {
        const { value, done } = await reader.read();
        if (done) break;

        const chunk = decoder.decode(value);

        // finalAnswer += chunk;

        // dispatch(
        //   slice.actions.appendToMessageAnswer({
        //     chatId,
        //     messageId,
        //     chunk,
        //   })
        // );

        const intermediateRegex = /<analysis_step>(.*?)<\/analysis_step>/g;

        let match;

        while ((match = intermediateRegex.exec(chunk)) !== null) {
          console.log(match[1], "Match==");
          dispatch(
            slice.actions.setIntermediateMessage({
              chatId,
              messageId,
              text: match[1],
            })
          );
        }

        // Remove intermediate tags from chunk before appending
        const cleanedChunk = chunk.replace(intermediateRegex, "");

        // Check for doc_references
        console.log("RAW CHUNK:", chunk);
        if (
          cleanedChunk.includes("DocumentTitle") &&
          cleanedChunk.includes("FilePath")
        ) {
          console.log("REFERENCES CHUNK DETECTED:", cleanedChunk);
          const docStart = cleanedChunk.indexOf("[{");
          const textBeforeDocs =
            docStart > 0 ? cleanedChunk.substring(0, docStart) : "";

          // Parse references
          const references = [];
          const regex =
            /'DocumentTitle':\s*'([^']+)'.*?'FilePath':\s*(?:'([^']*)'|None)/g;
          let refMatch;
          while ((refMatch = regex.exec(cleanedChunk)) !== null) {
            references.push({
              DocumentTitle: refMatch[1],
              FilePath: refMatch[2] || null,
            });
          }

          console.log("PARSED REFERENCES:", references);
          console.log("chatId:", chatId, "messageId:", messageId);
          if (references.length) {
            dispatch(
              slice.actions.setMessageReferences({
                chatId,
                messageId,
                references,
              })
            );
          }

          // Append text before references if any
          if (textBeforeDocs.trim()) {
            finalAnswer += textBeforeDocs;
            dispatch(
              slice.actions.appendToMessageAnswer({
                chatId,
                messageId,
                chunk: textBeforeDocs,
              })
            );
          }
        } else {
          // Normal text chunk
          finalAnswer += cleanedChunk;
          dispatch(
            slice.actions.appendToMessageAnswer({
              chatId,
              messageId,
              chunk: cleanedChunk,
            })
          );
        }

        //  allow UI repaint like ChatGPT
        await new Promise(requestAnimationFrame);
      }
      dispatch(
        slice.actions.setMessageComplete({
          chatId,
          messageId,
          finalAnswer,
        })
      );
      dispatch(
        slice.actions.setChatStreaming({
          chatId,
          streaming: false,
        })
      );
      dispatch(
        getSingleChatThunk({
          chatUrl: `${config.CHAT}/read_row_using_conversation_uuid`,
          conversation_uuid: chatId,
        })
      );
      //Update ContextKey of process
      // dispatch(
      //   slice.actions.updateMessage({
      //     chatId,
      //     messageId,
      //     updates: { contextKey },
      //   })
      // );
      return { contextKey };
    } catch (err) {
      message.error(err?.message);
      console.log(err, "Error in StartQnaStreaming");
      // dispatch(
      //   pollQnaOutput({
      //     pollUrl,
      //     contextKey,
      //     chatId,
      //     messageId,
      //   })
      // );

      dispatch(
        slice.actions.deleteMessage({
          chatId,
          messageId,
        })
      );
      dispatch(
        slice.actions.setMessageError({
          chatId,
          messageId,
          error: err.message,
        })
      );
      dispatch(
        slice.actions.setChatStreaming({
          chatId,
          streaming: false,
        })
      );
      return rejectWithValue(err.message);
    }
  }
);
// export const startQnaStreaming = createAsyncThunk(
//   "chat/startQnaStreaming",
//   async (
//     {
//       generateUrl,
//       streamUrl,
//       payload,
//       chatId,
//       messageId,
//       isNewChat,
//       getChatsUrl,
//       pollUrl,
//       singleChat
//     },
//     { dispatch, rejectWithValue }
//   ) => {
//     try {
//       /* -------------------------------
//          1. INITIAL REQUEST
//       -------------------------------- */
//       const initRes = await generateAnswer(generateUrl, payload);

//       const contextKey =
//         initRes?.ContextKey || initRes?.Response?.[0]?.ContextKey;

//       if (!contextKey) {
//         message.error("ContextKey not received from generateAnswer");
//         throw new Error("ContextKey not received from generateAnswer");
//       }

//       // Mark message as loading
//       // dispatch(slice.actions.setMessageLoading({ chatId, messageId }));
//       dispatch(
//         slice.actions.setChatStreaming({
//           chatId,
//           streaming: true,
//         })
//       );
//       if (isNewChat && getChatsUrl && payload?.UH_Id) {
//         // wait 5 seconds
//         await sleep(5000);

//         dispatch(
//           loadChats({
//             chatUrl: getChatsUrl,
//             userId: payload?.UH_Id,
//           })
//         );
//       }
//       /* -------------------------------
//          2. OPEN STREAM (SSE)
//       -------------------------------- */
//       const response = await fetch(streamUrl, {
//         method: "POST",
//         headers: {
//           "Content-Type": "application/json",
//         },
//         body: JSON.stringify({
//           Root_Tr_Context_Key: contextKey,
//         }),
//       });

//       if (!response.body) {
//         throw new Error("ReadableStream not supported");
//       }

//       const reader = response.body.getReader();
//       const decoder = new TextDecoder("utf-8");

//       let finalAnswer = "";

//             while (true) {
//         const { value, done } = await reader.read();
//         if (done) break;

//         const chunk = decoder.decode(value);
//         // -------------------------------
//         // HANDLE INTERMEDIATE STEPS
//         // -------------------------------
//         const intermediateRegex = /<analysis_step>(.*?)<\/analysis_step>/gs;
//         let match;
//         while ((match = intermediateRegex.exec(chunk)) !== null) {
//           console.log(match[1], "Intermediate Step");

//           dispatch(
//             slice.actions.setIntermediateMessage({
//               chatId,
//               messageId,
//               text: match[1],
//             })
//           );
//         }
//         const cleanedChunk = chunk.replace(intermediateRegex, "");
//         // Check for doc_references
//         console.log("RAW CHUNK:", chunk);
//        if (cleanedChunk.includes("DocumentTitle") && cleanedChunk.includes("FilePath")) {
//           console.log("REFERENCES CHUNK DETECTED:", cleanedChunk);
//           const docStart = cleanedChunk.indexOf("[{");
//           const textBeforeDocs = docStart > 0 ? cleanedChunk.substring(0, docStart) : "";

//           // Parse references
//           const references = [];
//           const regex = /'DocumentTitle':\s*'([^']+)'.*?'FilePath':\s*(?:'([^']*)'|None)/g;
//           let refMatch;
//           while ((refMatch = regex.exec(cleanedChunk)) !== null) {
//             references.push({
//               DocumentTitle: refMatch[1],
//               FilePath: refMatch[2] || null,
//             });
//           }

//           console.log("PARSED REFERENCES:", references);
//           console.log("chatId:", chatId, "messageId:", messageId);
//           if (references.length) {
//           //   dispatch(
//           //     slice.actions.setMessageReferences({
//           //       chatId,
//           //       messageId,
//           //       references,
//           //     })
//           //   );
//           }

//           // Append text before references if any
//           if (textBeforeDocs.trim()) {
//             finalAnswer += textBeforeDocs;
//             dispatch(
//               slice.actions.appendToMessageAnswer({
//                 chatId,
//                 messageId,
//                 chunk: textBeforeDocs,
//               })
//             );
//           }
//         } else {
//           // Normal text chunk
//           finalAnswer += cleanedChunk;
//           dispatch(
//             slice.actions.appendToMessageAnswer({
//               chatId,
//               messageId,
//               chunk:cleanedChunk,
//             })
//           );
//         }
//         // allow UI repaint like ChatGPT
//         await new Promise(requestAnimationFrame);
//       }
//       dispatch(
//         slice.actions.setMessageComplete({
//           chatId,
//           messageId,
//           finalAnswer,
//         })
//       );
//       dispatch(
//         slice.actions.setChatStreaming({
//           chatId,
//           streaming: false,
//         })
//       );
//       // if (isNewChat) {
//       //   dispatch(
//       //     getSingleChatThunk({
//       //       chatUrl: singleChat,
//       //       conversation_uuid: chatId,
//       //     })
//       //   );
//       // }
//       //Update ContextKey of process
//         // dispatch(
//         //   slice.actions.updateMessage({
//         //     chatId,
//         //     messageId,
//         //     updates: { contextKey },
//         //   })
//         // );
//       return { contextKey };
//     } catch (err) {
//        message.error(err?.message)
//       console.log(err, "Error in StartQnaStreaming");
//       // dispatch(
//       //   pollQnaOutput({
//       //     pollUrl,
//       //     contextKey,
//       //     chatId,
//       //     messageId,
//       //   })
//       // );

//       dispatch(
//         slice.actions.deleteMessage({
//           chatId,
//           messageId,
//         })
//       );
//       dispatch(
//         slice.actions.setMessageError({
//           chatId,
//           messageId,
//           error: err.message,
//         })
//       );
//       dispatch(
//         slice.actions.setChatStreaming({
//           chatId,
//           streaming: false,
//         })
//       );
//       return rejectWithValue(err.message);
//     }
//   }
// );
export const pollQnaOutput = createAsyncThunk(
  "chat/pollQnaOutput",
  async (
    { pollUrl, contextKey, chatId, messageId },
    { dispatch, rejectWithValue }
  ) => {
    try {
      let attempts = 0;
      const MAX_ATTEMPTS = 60; // 5 min max

      while (attempts < MAX_ATTEMPTS) {
        await sleep(5000);

        const res = await getAllOutputData(pollUrl, contextKey);

        if (res?.status === "COMPLETED" && res?.answer) {
          dispatch(
            slice.actions.setMessageComplete({
              chatId,
              messageId,
              finalAnswer: res.answer,
            })
          );

          dispatch(
            slice.actions.setChatStreaming({
              chatId,
              streaming: false,
            })
          );

          return res.answer;
        }

        attempts++;
      }

      throw new Error("Polling timeout");
    } catch (err) {
      dispatch(
        slice.actions.setMessageError({
          chatId,
          messageId,
          error: err.message,
        })
      );

      dispatch(
        slice.actions.setChatStreaming({
          chatId,
          streaming: false,
        })
      );

      return rejectWithValue(err.message);
    }
  }
);

export const searchChat = createAsyncThunk(
  "chat/searchChat",
  async ({ searchChatUrl, userId, conversationName ,agentName}, { rejectWithValue }) => {
    try {
      return await searchChatApi(searchChatUrl, userId, conversationName, agentName);
    } catch (err) {
      return rejectWithValue(
        err.response?.data?.message || "Failed to search chats"
      );
    }
  }
);
export const sendQuery = createAsyncThunk(
  "chat/sendQuery",
  async ({ chatId, text, type, messageId }) => {
    const res = await api.sendQuery(text, type, chatId);
    return { chatId, res, messageId };
  }
);

export const fetchConversation = createAsyncThunk(
  "chat/fetchConversation",
  async (chatId) => {
    const res = await api.getConversation(chatId);
    return { chatId, messages: res };
  }
);

// Slice
const slice = createSlice({
  name: "chat",
  initialState: {
    chats: [],
    currentChatId: null,
    currentSingleChat: null,
    streamingChats: {},
    messages: {},
    loading: false,
    error: null,
    sortOrder: "desc",
    appList: [],
    appLoading: true,
    getChatLoading: false,
    currentApp: JSON.parse(localStorage.getItem("currentApp")) || null,
    feedbackLoading: false,
  },
  reducers: {
    setIntermediateMessage(state, action) {
      const { chatId, messageId, text } = action.payload;

      state.messages[chatId] = state.messages[chatId].map((m) =>
        m.id === messageId ? { ...m, intermediateMessage: text } : m
      );
    },
    clearChat(state) {
      state.chats = [];
      state.currentChatId = null;
      state.currentSingleChat = null;
    },
    ///Stream Start
    setApps(state, action) {
      state.appList = action.payload;
    },
    applyFeedbackToMessage(state, action) {
      const {
        conversation_uuid,
        datetime,
        is_feedback_positive,
        feedback_remark,
      } = action.payload;

      // 1) update currentSingleChat.sck_data if present
      if (state.currentSingleChat?.sck_data) {
        state.currentSingleChat.sck_data = state.currentSingleChat.sck_data.map(
          (m) => {
            // normalize compare by epoch seconds
            const a = Date.parse(m.datetime);
            const b = Date.parse(datetime);
            if (
              !isNaN(a) &&
              !isNaN(b) &&
              Math.floor(a / 1000) === Math.floor(b / 1000)
            ) {
              return { ...m, is_feedback_positive, feedback_remark };
            }
            // fallback exact match
            if (m.datetime === datetime) {
              return { ...m, is_feedback_positive, feedback_remark };
            }
            return m;
          }
        );
      }

      // 2) update local streaming messages (state.messages)
      if (conversation_uuid && state.messages[conversation_uuid]) {
        state.messages[conversation_uuid] = state.messages[
          conversation_uuid
        ].map((m) => {
          const a = Date.parse(m.datetime);
          const b = Date.parse(datetime);
          if (
            !isNaN(a) &&
            !isNaN(b) &&
            Math.floor(a / 1000) === Math.floor(b / 1000)
          ) {
            return { ...m, is_feedback_positive, feedback_remark };
          }
          if (m.datetime === datetime) {
            return { ...m, is_feedback_positive, feedback_remark };
          }
          return m;
        });
      }
    },
    setCurrentApp: (state, action) => {
      const app = action.payload;
      let agentName = "Knowledge Repository";
      if (app?.A_Code) {
        agentName = app.A_Code;
      }
      let updatedApp = {
        ...app,
        AgentName: agentName,
      };
      localStorage.setItem("currentApp", JSON.stringify(updatedApp));
      const capp = JSON.parse(localStorage.getItem("currentApp"));
      console.log("capp", capp);
      state.currentApp = updatedApp;
    },
    setMessageLoading(state, action) {
      const { chatId, messageId } = action.payload;
      state.messages[chatId] = state.messages[chatId] || [];
      state.messages[chatId] = state.messages[chatId].map((m) =>
        m.id === messageId ? { ...m, isLoading: true, isComplete: false } : m
      );
    },
    setChatStreaming(state, action) {
      const { chatId, streaming } = action.payload;
      state.streamingChats[chatId] = streaming;
    },
    setMessageReferences(state, action) {
      const { chatId, messageId, references } = action.payload;
      if (state.messages[chatId]) {
        state.messages[chatId] = state.messages[chatId].map((m) =>
          m.id === messageId ? { ...m, references } : m
        );
      }
    },
    appendToMessageAnswer(state, action) {
      const { chatId, messageId, chunk } = action.payload;
      state.messages[chatId] = state.messages[chatId].map((m) =>
        m.id === messageId ? { ...m, answer: (m.answer || "") + chunk } : m
      );
    },

    setMessageComplete(state, action) {
      const { chatId, messageId, finalAnswer } = action.payload;
      state.messages[chatId] = state.messages[chatId].map((m) =>
        m.id === messageId
          ? {
              ...m,
              answer: finalAnswer,
              isLoading: false,
              isComplete: true,
              intermediateMessage: null,
            }
          : m
      );
    },

    setMessageError(state, action) {
      const { chatId, messageId, error } = action.payload;
      state.messages[chatId] = state.messages[chatId].map((m) =>
        m.id === messageId ? { ...m, isLoading: false, error } : m
      );
    },
    ///Stream End
    setCurrentChat(state, action) {
      state.currentChatId = action.payload;
      //  IMPORTANT: clear old conversation when starting new chat
      if (action.payload === null) {
        state.currentSingleChat = null;
      }
    },

    addMessage(state, action) {
      const { chatId, message } = action.payload;

      state.messages[chatId] = state.messages[chatId] || [];
      state.messages[chatId].push(message);
    },

    updateMessage(state, action) {
      const { chatId, messageId, updates } = action.payload;
      state.messages[chatId] = (state.messages[chatId] || []).map((m) =>
        m.id === messageId ? { ...m, ...updates } : m
      );
    },

    deleteMessage(state, action) {
      const { chatId, messageId } = action.payload;
      state.messages[chatId] = (state.messages[chatId] || []).filter(
        (m) => m.id !== messageId
      );
    },
    clearTempMessages(state, action) {
      state.messages[action.payload] = [];
    },
    // deleteChat(state, action) {
    //   const chatId = action.payload;
    //   // Remove from chat list
    //   state.chats = state.chats.filter((c) => c.id !== chatId);
    //   // Remove messages
    //   delete state.messages[chatId];
    //   // Clear current chat if it was deleted
    //   if (state.currentChatId === chatId) {
    //     state.currentChatId = null;
    //   }
    // },
    sortChats(state, action) {
      const order = action.payload;
      state.sortOrder = order;
      state.chats = [...state.chats].sort((a, b) => {
        const timeA = new Date(a.timestamp);
        const timeB = new Date(b.timestamp);
        return order == "desc" ? timeB - timeA : timeA - timeB;
      });
    },
    // updateChats(state, action) {
    //   state.chats = action.payload;
    // },
  },
  extraReducers: (builder) => {
    builder
      .addCase(submitFeedback.pending, (state) => {
        state.feedbackLoading = true;
      })

      .addCase(submitFeedback.fulfilled, (state, action) => {
        state.feedbackLoading = false;
      })

      .addCase(submitFeedback.rejected, (state, action) => {
        state.feedbackLoading = false;
      })
      // Create New Chat & Update
      .addCase(createNewChatAndUpdate.pending, (state) => {
        state.loading = true;
        state.error = null;
      })

      .addCase(createNewChatAndUpdate.fulfilled, (state, action) => {
        state.loading = false;
      })

      .addCase(createNewChatAndUpdate.rejected, (state, action) => {
        state.loading = false;
        state.error = action.payload || action.error.message;
      })

      //Generate  answer Request
      .addCase(sendGenerateAnswerRequest.pending, (state) => {
        state.loading = true;
        state.error = null;
      })

      .addCase(sendGenerateAnswerRequest.fulfilled, (state, action) => {
        state.loading = false;
      })

      .addCase(sendGenerateAnswerRequest.rejected, (state, action) => {
        state.loading = false;
        state.error = action.error.message;
      })

      // Load Chats
      .addCase(loadChats.pending, (state) => {
        state.getChatLoading = true;
        state.error = null;
      })
      .addCase(loadChats.fulfilled, (state, action) => {
        const cIntResponseData = action.payload?.cIntResponseData || [];
        state.chats = cIntResponseData
          .filter((d) => d.conversation_uuid)
          .reverse();

        state.getChatLoading = false;
      })
      .addCase(loadChats.rejected, (state, action) => {
        state.getChatLoading = false;
        state.error = action.error.message;
      })

      // Get Single Chat
      .addCase(getSingleChatThunk.pending, (state) => {
        state.loading = true;
        state.error = null;
      })

      .addCase(getSingleChatThunk.fulfilled, (state, action) => {
        state.loading = false;

        const chatData = action.payload?.cIntResponseData;
        const chatId = chatData?.Conversation_UUID;

        state.currentChatId = chatId;
        state.currentSingleChat = chatData;

        //do NOT clear messages while streaming
        // if (
        //   chatId &&
        //   chatData?.sck_data?.length > 0 &&
        //   !state.streamingChats[chatId]
        // ) {
        //   delete state.messages[chatId];
        // }
      })

      .addCase(getSingleChatThunk.rejected, (state, action) => {
        state.loading = false;
        state.error = action.error.message;
      })

      // Rename Chat
      .addCase(renameChat.pending, (state) => {
        state.loading = true;
        state.error = null;
      })
      .addCase(renameChat.fulfilled, (state, action) => {
        state.loading = false;
        state.error = null;
      })

      .addCase(renameChat.rejected, (state, action) => {
        state.loading = false;
        state.error = action.payload || action.error.message;
      })

      // Search Chat
      .addCase(searchChat.pending, (state) => {
        state.loading = true;
        state.error = null;
      })

      .addCase(searchChat.fulfilled, (state, action) => {
        state.loading = false;
      })

      .addCase(searchChat.rejected, (state, action) => {
        state.loading = false;
        state.error = action.payload || action.error.message;
      })

      //Delete Chat
      .addCase(deleteChat.pending, (state) => {
        state.loading = true;
        state.error = null;
      })

      .addCase(deleteChat.fulfilled, (state, action) => {
        state.loading = false;

        const deletedUuid = action.meta.arg.conversation_uuid;

        state.chats = state.chats.filter(
          (c) => c.conversation_uuid !== deletedUuid
        );
        // also added this 28thfeb
        // Clear messages of deleted chat
        delete state.messages[deletedUuid];

        // Clear streaming state of deleted chat
        delete state.streamingChats[deletedUuid];

        if (state.currentChatId === deletedUuid) {
          state.currentChatId = null;
          state.currentSingleChat = null; // also added this
        }
      })

      .addCase(deleteChat.rejected, (state, action) => {
        state.loading = false;
        state.error = action.payload || action.error.message;
      })

      //Delete Single Chat
      .addCase(deleteQuestion.pending, (state) => {
        state.loading = true;
        state.error = null;
      })

      .addCase(deleteQuestion.fulfilled, (state, action) => {
        state.loading = false;

        const { messageId } = action.payload;

        if (state.currentSingleChat?.sck_data) {
          state.currentSingleChat.sck_data =
            state.currentSingleChat.sck_data.filter(
              (m) => m.datetime !== messageId
            );
        }

        if (state.currentChatId && state.messages[state.currentChatId]) {
          state.messages[state.currentChatId] = state.messages[
            state.currentChatId
          ].filter((m) => m.datetime !== messageId);
        }
      })

      .addCase(deleteQuestion.rejected, (state, action) => {
        state.loading = false;
        state.error = action.payload || action.error.message;
      })

      // Get Chat Log PDF
      .addCase(getChatLogPdf.pending, (state) => {
        state.loading = true;
        state.error = null;
      })

      .addCase(getChatLogPdf.fulfilled, (state, action) => {
        state.loading = false;
      })

      .addCase(getChatLogPdf.rejected, (state, action) => {
        state.loading = false;
        state.error = action.payload || action.error.message;
      })

      // Send Query
      .addCase(sendQuery.pending, (state, action) => {
        const { chatId, messageId } = action.meta.arg || {};

        if (chatId && messageId) {
          state.messages[chatId] = state.messages[chatId].map((m) =>
            m.id === messageId
              ? { ...m, isLoading: true, isComplete: false }
              : m
          );
        }

        state.loading = true;
      })
      .addCase(sendQuery.fulfilled, (state, action) => {
        const { chatId, res, messageId } = action.payload;

        state.messages[chatId] = state.messages[chatId].map((msg) =>
          msg.id === messageId
            ? {
                ...msg,
                answer: res.answer,
                documents: res.documents || [],
                sources: res.sources || [],
                isLoading: false,
                isComplete: true,
                timestamp: new Date(),
                queryType: res.queryType || msg.queryType || "answer",
              }
            : msg
        );

        state.loading = false;
      })

      .addCase(sendQuery.rejected, (state, action) => {
        const { chatId, messageId } = action.meta.arg || {};

        if (chatId && messageId) {
          state.messages[chatId] = state.messages[chatId].map((m) =>
            m.id === messageId
              ? {
                  ...m,
                  isLoading: false,
                  isComplete: false,
                  error: action.error?.message,
                }
              : m
          );
        }

        state.loading = false;
        state.error = action.error?.message;
      })

      // Fetch Conversation
      .addCase(fetchConversation.pending, (state) => {
        state.loading = true;
      })
      .addCase(fetchConversation.fulfilled, (state, action) => {
        const { chatId, messages } = action.payload;
        state.messages[chatId] = messages;
        state.currentChatId = chatId;
        state.loading = false;
      })
      .addCase(fetchConversation.rejected, (state, action) => {
        state.loading = false;
        state.error = action.error.message;
      });
  },
});

export const {
  setCurrentChat,
  addMessage,
  updateMessage,
  deleteMessage,
  clearTempMessages,
  // deleteChat,
  sortChats,
  setApps,
  // updateChats,
  clearChat,
  setCurrentApp,
  applyFeedbackToMessage,
  setMessageReferences,
} = slice.actions;

export default slice.reducer;
