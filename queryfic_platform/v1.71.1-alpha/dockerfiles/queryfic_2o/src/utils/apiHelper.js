import axios from "axios";
import bcrypt from "bcryptjs";
import { message } from "antd";
import config from "../data/config";
import { getAllDocumentUUIDs, processRolesAndFunctions } from "../utils/helper";
import { getExpireAt } from "../utils/helper";

export const signupUser = async (url, payload) => {
  try {
    const response = await axios.post(url, payload);

    return response?.data;
  } catch (error) {
    console.log(error.response, "signupUser Error");
    return error?.response?.data;
  }
};

export const signup = async (body, type) => {
  try {
    const { UH_UserEmailId, UH_LoginName } = body;
    const response = await signupUser(`${config.AUTH}/addUser`, body, type);
    console.log(response, "Responsee===========");
    if (response?.cIntResponseStatus == 201) {
      message.success("Account created successfully!");
      if (type == "Microsoft") {
        return completeLoginFlow(UH_UserEmailId, type);
      } else if (type == "Queryfic") {
        return loginUserService(UH_LoginName, body?.UH_LoginPassword);
      }
    }
    if (response?.cObjResponseData?.message) {
      throw new Error(response?.cObjResponseData?.message);
    }
  } catch (err) {
    console.error("Error in signup:", err);
    message.error(err.message || "Signup Failed. Please try again.");
    return null;
  }
};

export const addFeedback = async (url, payload) => {
  try {
    const response = await axios.post(url, payload);

    return response?.data;
  } catch (error) {
    console.log(error.response, "addFeedback Error");
    return error?.response?.data;
  }
};

const delay = (ms) => new Promise((res) => setTimeout(res, ms));
export const fetchLoginUser = async (loginUrl, username, type = "Queryfic") => {
  console.log(loginUrl, "loginurl----------");
  const url = `${loginUrl}?username=${username}&registration_type=${type}`;
  const res = await fetch(url);
  return res.json();
};

export const fetchAuthButtons = async (authButtonsUrl) => {
  const res = await fetch(authButtonsUrl, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({
      table_name: "RegistrationType",
      filter_data: {},
      get_first_row: false,
    }),
  });

  return res.json();
};

export const fetchAppsForUser = async (apiUrl, username) => {
  const response = await axios.get(apiUrl, {
    params: { username },
  });

  return response.data;
};

export const changePasswordV2 = async (url, payload) => {
  const response = await axios.post(url, payload);
  return response.data;
};

export const checkUserExist = async (loginUrl, username, type = "Queryfic") => {
  const url = `${loginUrl}?UH_LoginName=${username}&Registration_type=${type}`;
  const res = await fetch(url);
  return res.json();
};

export const getAccessToken = async (loginUrl, username, password) => {
  const response = await axios.get(loginUrl, {
    params: {
      username,
      password,
    },
  });

  return response.data;
};

export const getAllOutputData = async (baseUrl, tr_context_key) => {
  const response = await axios.get(baseUrl, {
    params: {
      tr_context_key,
    },
  });

  return response.data;
};
export const getChats = async (chatUrl, userId, AgentName) => {
  const data = {
    User_id: userId,
    Agent_Name: AgentName,
  };
  const response = await axios.post(chatUrl, data);
  return response.data;
};

export const getSingleChat = async (chatUrl, conversation_uuid) => {
  const response = await axios.post(chatUrl, {
    Conversation_uuid: conversation_uuid,
  });

  return response.data;
};

export const renameConversationChat = async (
  chatUrl,
  Conversation_uuid,
  conversation_name,
  User_id
) => {
  const data = {
    User_id: User_id,
    Conversation_uuid: Conversation_uuid,
    New_conversation_name: conversation_name,
  };
  const response = await axios.post(chatUrl, data);
  return response.data;
};
export const deleteConversationChat = async (chatUrl, conversation_uuid) => {
  const response = await axios.post(chatUrl, {
    conversation_uuid: conversation_uuid,
  });
  return response.data;
};
export const getChatLogPdfBase64 = async ({
  chatLogPdfUrl,
  business_usecase,
  uh_id,
  username,
  filename,
  is_completed,
  query_root,
  conversation_uuid,
}) => {
  const response = await axios.get(chatLogPdfUrl, {
    params: {
      business_usecase,
      uh_id,
      username,
      filename,
      is_completed,
      query_root,
      conversation_uuid,
    },
  });

  return response.data;
};

export const searchChatApi = async (
  searchChatUrl,
  userId,
  conversationName,
  agentName
) => {
  const response = await axios.post(searchChatUrl, {
    User_id: userId,
    Conversation_name: conversationName,
    Agent_Name:agentName
  });

  return response.data;
};
export const createNewChatAndUpdateChat = async (url, payload) => {
  const response = await axios.post(url, payload);
  return response.data;
};
export const deleteSingleChat = async (url, payload) => {
  const response = await axios.post(url, payload);
  return response.data;
};
export const generateAnswer = async (url, payload) => {
  try {
    const response = await axios.post(url, payload);

    if (!response?.data) {
      throw new Error("Empty response from generate API");
    }

    if (response.data?.success === false) {
      throw new Error(response.data?.message || "Generate API failed");
    }

    return response.data;
  } catch (err) {
    const errorMessage =
      err?.response?.data?.message ||
      err?.message ||
      "Generate service unavailable";

    throw new Error(errorMessage);
  }
};

export const checkIfMicrosoftUserExist = async (loginUrl, email) => {
  const res = await axios.get(loginUrl, {
    params: { username: email },
  });
  return res?.data;
};

export const getUserAccessTokenAndRefreshToken = async (loginUrl, userid) => {
  const res = await axios.get(loginUrl, {
    params: { UH_Id: userid },
  });
  return res?.data;
};

export const getUserDetails = async (loginUrl, userid) => {
  const res = await axios.get(loginUrl, {
    params: { UH_Id: userid },
  });
  return res?.data;
};
const api = {
  /**
   * POST /api/chats/{chatId}/messages/{messageId}/regenerate
   * Regenerate response for edited question
   */
  regenerateResponse: async (chatId, messageId, newQuestion, queryType) => {
    await delay(1000);
    // Reuse sendQuery logic
    return await api.sendQuery(newQuestion, queryType, chatId);
  },

  /**
   * POST /api/messages/{messageId}/feedback
   * Submit feedback (Good/Bad)
   */
  submitFeedback: async (messageId, feedbackType) => {
    await delay(300);
    console.log(`Feedback for message ${messageId}: ${feedbackType}`);
    return {
      success: true,
      messageId,
      feedback: feedbackType,
      message: "Feedback submitted successfully",
    };
  },
};

export default api;

export const loginUserService = async (username, password) => {
  try {
    const data = await fetchLoginUser(
      `${config.AUTH}/getUserDetailsAndAuthorities`,
      username
    );

    if (data.cIntResponseStatus !== 200) {
      throw new Error("Invalid username or password");
    }

    const user = data.cObjResponseData;
    console.log(user, "UserData");

    const isMatch = await bcrypt.compare(password, user.UH_Password);

    if (!isMatch) throw new Error("Invalid username or password");
    if (user.Enabled !== 1) {
      //  message.error("User is blocked")
      throw new Error("User is blocked");
      return;
    }

    console.log(username, password);
    const accessTokenObj = await getAccessToken(
      `${config.AUTH}/getAccessTokenUsingEncryptedPassword`,
      username,
      user?.UH_Password
    );
    console.log(accessTokenObj, "accessToken");
    const isuserExist = await checkUserExist(
      `${config.AUTH}/checkIfUserNameExists`,
      username
    );
    console.log(isuserExist, "isUserExistt");

    const userData = await getUserDetails(
      `${config.AUTH}/getUserDetails`,
      isuserExist?.cObjResponseData?.UH_Id
    );

    return {
      accessToken: accessTokenObj?.access_token,
      username: user.UH_Username,
      loginName: userData?.cObjResponseData?.UH_LoginName,
      userid: isuserExist?.cObjResponseData?.UH_Id,
      expiresAt: getExpireAt(), // 24 hours
      roleFunctions: user.RoleFunctions,
    };
  } catch (err) {
    //  message.error(err.message || "Login failed");
    console.log(err, "Error in login");
    throw err;
  }
};

export const completeLoginFlow = async (email, authType) => {
  // 1 Login user
  const loginRes = await fetchLoginUser(
    `${config.AUTH}/getUserDetailsAndAuthorities`,
    email,
    authType
  );
  // console.log(loginRes, "loginRes");
  if (loginRes.cIntResponseStatus !== 200) {
    throw new Error("Session not found");
  }

  if (loginRes.cObjResponseData?.Enabled !== 1) {
    throw new Error("User is blocked");
  }

  // 2 Check user exists and get userId
  const isUserExist = await checkUserExist(
    `${config.AUTH}/checkIfUserNameExists`,
    email,
    authType
  );

  const userId = isUserExist?.cObjResponseData?.UH_Id;
  if (!userId) {
    throw new Error("UserId not found");
  }

  // 3 Get access + refresh tokens
  const tokenRes = await getUserAccessTokenAndRefreshToken(
    `${config.AUTH}/getUserAccessTokenAndRefreshToken`,
    userId
  );
  if (!tokenRes?.cObjResponseData) {
    message.error("Access Token not Created");
    return;
  }
  const { UH_Id, UH_AccessToken, UH_RefreshToken } = tokenRes?.cObjResponseData;

  // 4 Get user details
  const userData = await getUserDetails(
    `${config.AUTH}/getUserDetails`,
    userId
  );
  console.log(userData, "userData");
  // 5 Return unified session object
  processRolesAndFunctions(loginRes?.cObjResponseData?.RoleFunctions);
  return {
    accessToken: UH_AccessToken,
    refreshToken: UH_RefreshToken,
    userid: UH_Id,

    username: userData?.cObjResponseData?.UH_FirstName,
    expiresAt: getExpireAt(),
    authType,
    roleFunctions: loginRes?.cObjResponseData?.RoleFunctions || [],
    loginName: userData?.cObjResponseData?.UH_LoginName,
  };
};

export const getSessionAfterRedirect = async (decoded, microsoftName) => {
  try {
    const { email } = decoded;

    // 1 Check if Microsoft user exists
    const microsoftRes = await checkIfMicrosoftUserExist(
      `${config.AUTH}/checkIfMicrosoftUserExist`,
      email
    );

    const { cIntResponseStatus, cObjResponseData } = microsoftRes;

    if (
      cIntResponseStatus !== 200 ||
      !cObjResponseData ||
      cObjResponseData.UerExist !== 1
    ) {
      // await handleCreateUser(decoded)
      message.error(
        "Microsoft user does not exist. Please contact your administrator."
      );
      return;
    }

    return await completeLoginFlow(email, microsoftName);
  } catch (err) {
    console.error("Error in getSessionAfterRedirect:", err);
    message.error(err.message || "Microsoft login failed. Please try again.");
    return null;
  }
};

export const fetchFolderHashedPath = async (folderName) => {
  try {
    const response = await axios.get(`${config.APPS}/get_row`, {
      params: {
        table_name: "QFolderStructure",
        look_up_column_name: "QFS_Name",
        look_up_column_value: folderName,
        fetch_all: false,
      },
      headers: {
        accept: "application/json",
      },
    });

    return response?.data?.QFS_Hashed_Path || null;
  } catch (err) {
    console.error("Error fetching folder hashed path:", err);
    message.error("Failed to fetch folder path.");
    return null;
  }
};

// export const getAllDocumentUUIDsFromFolder = async (
//   folderName,
//   accessToken
// ) => {
//   try {
//     const hashedPath = await fetchFolderHashedPath(folderName);

//     if (!hashedPath) return [];
//     const response = await axios.get(
//       `${config.APPS}/get_all_folders_and_documents_inside_provided_folder`,
//       {
//         params: {
//           parent_folder_hashed_path: hashedPath,
//         },
//         headers: {
//           accept: "application/json",
//           access_token: accessToken,
//         },
//       }
//     );

//     const data = response?.data?.cObjResponseData;
//     const uuidList = getAllDocumentUUIDs(data);
//     return uuidList;
//   } catch (err) {
//     console.error("Error in getAllDocumentUUIDsFromFolder:", err);
//     message.error(err.message || "Failed to fetch folder documents.");
//     return [];
//   }
// };

export const getAllDocumentUUIDsFromFolder = async (
  folderPath,
  accessToken
) => {
  try {
    const parts = folderPath.split("/");
    const rootFolder = parts[0];
    const subFolder = parts[1] || null;

    if (!subFolder) {
      const hashedPath = await fetchFolderHashedPath(rootFolder);
      if (!hashedPath) return [];

      const response = await axios.get(
        `${config.APPS}/get_all_folders_and_documents_inside_provided_folder`,
        {
          params: {
            parent_folder_hashed_path: hashedPath,
          },
          headers: {
            accept: "application/json",
            access_token: accessToken,
          },
        }
      );

      const data = response?.data?.cObjResponseData;
      const uuidList = getAllDocumentUUIDs(data);
      return uuidList;
    }

    const subFolderHashedPath = await fetchFolderHashedPath(subFolder);
    if (!subFolderHashedPath) return [];

    const response = await axios.get(
      `${config.APPS}/get_all_folders_and_documents_inside_provided_folder`,
      {
        params: {
          parent_folder_hashed_path: subFolderHashedPath,
        },
        headers: {
          accept: "application/json",
          access_token: accessToken,
        },
      }
    );

    const data = response?.data?.cObjResponseData;
    const uuidList = getAllDocumentUUIDs(data);
    return uuidList;
  } catch (err) {
    console.error("Error in getAllDocumentUUIDsFromFolder:", err);
    return [];
  }
};
