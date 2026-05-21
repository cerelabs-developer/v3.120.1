import moment from "moment";
import { message } from "antd";
import config from "../data/config";
import { clearSession } from "../store/sessionSlice";
import { clearChat } from "../store/chatSlice";


export const buildCreateNewChatPayload = ({
  agentName = "Knowledge Repository",
  userId,
  accessToken,
  taskFunction = "Generic_QAFast",
  encodedObject,
  sourceFileName = "Temp.json",
  objectFormat = "json",
  conversationContextKey = "",
  taskContextKey = "",
  queryType = "Get Answer",
  Conversation_Data_Source_Type = "Knowledge Base",
}) => {
  return {
    TaskMetaData: {
      Agent_Name: agentName,
      Type: "qa",
      Stream_Output: "True",
      User_Id: userId,
      Conversation_Data_Source_Type: Conversation_Data_Source_Type,
      Conversation_Context_Key: conversationContextKey,
      Query_Type: queryType,
      Intermediate_Message: "True",
      Source_of_documents: "True", 
      Reference_of_Sources: "True",
    },
    AccessToken: accessToken,
    TaskFunction: taskFunction,
    UH_Id: userId,
    Task: [
      {
        Object: encodedObject,
        ObjectSourceFileName: sourceFileName,
        ObjectFormat: objectFormat,
      },
    ],
    TaskContextKey: taskContextKey,
  };
};

export const sleep = (ms) => new Promise((resolve) => setTimeout(resolve, ms));

export function detectDocumentAnswer(answer = "") {
  if (!answer) return false;

  const normalized = answer.toLowerCase();

  return (
    normalized.startsWith("here is the list of documents") ||
    normalized.includes("document link") ||
    /\[[^\]]+\]\((https?:\/\/[^)]+)\)/.test(answer) ||
    normalized.includes("<a ")
  );
}
export function extractDocumentsFromHtml(content = "") {
  if (!content) return [];

  const documents = [];

  // Extract Markdown links: [title](url)
  const markdownLinkRegex = /\[([^\]]+)\]\((https?:\/\/[^)]+)\)/g;
  let match;

  while ((match = markdownLinkRegex.exec(content)) !== null) {
    documents.push({
      id: documents.length,
      title: match[1],
      url: match[2],
    });
  }

  // 2️⃣ Extract HTML <a> links (for already-rendered HTML answers)
  if (content.includes("<a")) {
    const container = document.createElement("div");
    container.innerHTML = content;

    const anchors = Array.from(container.querySelectorAll("a"));
    anchors.forEach((a) => {
      documents.push({
        id: documents.length,
        title: a.textContent || "Document",
        url: a.href,
      });
    });
  }

  return documents;
}

export const getExpireAt = () =>
  Date.now() + config.sessionExpiryTimeInDays * 24 * 60 * 60 * 1000; // total time is in ms

export function formatTimestamp(utcDateTime) {
  if (!utcDateTime) return "";

  return moment
    .utc(utcDateTime, "YYYY-MM-DD HH:mm:ss")
    .local()
    .format("ddd MMM DD YYYY - hh:mm:ss a");
}

export const openPdfFromBase64 = (base64) => {
  const pdfBlob = new Blob(
    [Uint8Array.from(atob(base64), (c) => c.charCodeAt(0))],
    { type: "application/pdf" }
  );

  window.open(URL.createObjectURL(pdfBlob), "_blank");
};

export const textToBase64 = (text) => {
  return btoa(unescape(encodeURIComponent(text)));
};
export const textToBase64_1 = (text) => {
  const bytes = new TextEncoder().encode(text);
  let binary = "";
  bytes.forEach((b) => (binary += String.fromCharCode(b)));
  return btoa(binary);
};

// Tasklist related helpers

export const sendActionDataToTaskAdapter = async (jsonObjectToSend) => {
  try {
    const taskResponseURL = `${config.TASK}/task_adapter/process`;
    console.log("checking taskResponseURL", taskResponseURL);
    const taskResponse = await fetch(taskResponseURL, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify(jsonObjectToSend),
    });

    console.log("Task adapter response:", taskResponse);

    if (taskResponse.status === 200) {
      message.success("Your task has been initiated");
    } else {
      message.error("Task execution failed");
    }

    const taskResponseResult = await taskResponse.json();
    return taskResponseResult;
  } catch (err) {
    console.error("Error Stack:", err);
    return { error: err.message };
  }
};

export const getMimeType = (fileFormat) => {
  switch (fileFormat?.toLowerCase()) {
    case "pdf":
      return "application/pdf";
    case "odt":
      return "application/vnd.oasis.opendocument.text";
    case "docx":
      return "application/vnd.openxmlformats-officedocument.wordprocessingml.document";
    case "xlsx":
      return "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";
    default:
      return "application/octet-stream";
  }
};

export function normalizeTaskName(name = "") {
  return name.replace(/\s+/g, "").toLowerCase();
}

export const isCybersecurityAssistantApp = (app = {}) => {
  const appText = [
    app?.A_Name,
    app?.A_Code,
    app?.AgentName,
    app?.A_Description,
  ]
    .filter(Boolean)
    .join(" ")
    .toLowerCase();

  return (
    appText.includes("cybersecurity") ||
    appText.includes("cyber security") ||
    appText.includes("cyber_security") ||
    appText.includes("cyber-security") ||
    (appText.includes("cyber") && appText.includes("security"))
  );
};

export const fileToBase64 = (file) =>
  new Promise((resolve, reject) => {
    const reader = new FileReader();
    reader.onload = () => resolve(reader.result.split(",")[1]);
    reader.onerror = reject;
    reader.readAsDataURL(file);
  });

export const decodeBase64Json = (base64) => {
  try {
    const decodedString = decodeURIComponent(
      atob(base64)
        .split("")
        .map((c) => "%" + ("00" + c.charCodeAt(0).toString(16)).slice(-2))
        .join("")
    );
    return JSON.parse(decodedString);
  } catch (err) {
    console.error("Base64 decode failed:", err);
    return null;
  }
};

export function validateFileType(fileName, taskName) {
  console.log("validateFileType ==>", fileName, taskName);
  if (
    !fileName ||
    !taskName ||
    typeof fileName !== "string" ||
    typeof taskName !== "string"
  ) {
    const msg = "Invalid arguments: fileName and taskName are required";
    message.error(msg);
    return { extension: "", err: msg };
  }

  const task = config[normalizeTaskName(taskName)];

  if (!task || !Array.isArray(task.allowedFileType)) {
    const msg = "Task not found or allowed file types not configured";
    message.error(msg);
    return { extension: "", err: msg };
  }

  const extension = fileName.split(".").pop()?.toLowerCase();
  const allowedTypes = task.allowedFileType.map((type) => type.toLowerCase());

  if (!extension || !allowedTypes.includes(extension)) {
    const msg = `Invalid file type ".*${extension}". Allowed types: ${allowedTypes
      .map((e) => `*.${e}`)
      .join(", ")}`;
    message.error(msg);
    return { extension: "", err: msg };
  }

  return { extension, err: false };
}

export function getAllowedTypesAsMsg(taskName) {
  const task = config[normalizeTaskName(taskName)];
  return task.allowedFileType.map((e) => `*.${e}`).join(", ");
}

export const downloadSingleFile = (file) => {
  const { File_base64, File_name, File_format, Output_name } = file;
  const downloadName = Output_name || File_name;
  console.log("file", file);

  if (!File_base64 || !downloadName) {
    console.warn("Invalid file object received for download");
    return;
  }

  // Base64 → Uint8Array
  const byteCharacters = atob(File_base64);
  const byteNumbers = new Array(byteCharacters.length);

  for (let i = 0; i < byteCharacters.length; i++) {
    byteNumbers[i] = byteCharacters.charCodeAt(i);
  }

  const byteArray = new Uint8Array(byteNumbers);

  const blob = new Blob([byteArray], {
    type: getMimeType(File_format),
  });

  const link = document.createElement("a");
  const blobUrl = window.URL.createObjectURL(blob);

  link.href = blobUrl;
  link.download = downloadName;
  document.body.appendChild(link);
  link.click();

  // Cleanup
  link.remove();
  window.URL.revokeObjectURL(blobUrl);
};

export const fetchTaskOutputFiles = async (contextKey) => {
  const url = `${config.TASK}/task_adapter/output?context_key=${contextKey}`;

  const response = await fetch(url, { method: "GET" });

  if (!response.ok) {
    throw new Error(`HTTP error! status: ${response.status}`);
  }

  const data = await response.json();

  // Always return an array
  return Array.isArray(data) ? data : [data];
};

export function parseInputWidget(raw) {
  if (!raw) return {};

  try {
    let parsed = raw;

    // First parse if string
    if (typeof parsed === "string") {
      parsed = JSON.parse(parsed);
    }

    // Second parse if still string
    if (typeof parsed === "string") {
      parsed = JSON.parse(parsed);
    }

    return parsed;
  } catch (err) {
    console.error("input_widget parse failed:", raw);
    return {};
  }
}

export const formatDateToLocal = (input) => {
  if (!input) return "-";
  const isDateObject = input instanceof Date;
  const date = isDateObject ? input : new Date(input);
  const finalDate = isDateObject
    ? date
    : new Date(date.getTime() + 5.5 * 60 * 60 * 1000);
  return finalDate
    .toLocaleString("en-GB", {
      day: "2-digit",
      month: "short",
      year: "numeric",
      hour: "2-digit",
      minute: "2-digit",
      hour12: false,
      timeZone: "Asia/Kolkata",
    })
    .replace(",", "");
};

export const getAllDocumentUUIDs = (data) => {
  const uuids = [];

  console.log("uuid collector 1", JSON.stringify(data));

  const traverseFolders = (folders) => {
    if (!Array.isArray(folders) || !folders.length) return;

    folders.forEach((folder) => {
      const child = folder?.child;
      if (!child) return;

      // collect from documents
      if (Array.isArray(child.document_participants)) {
        child.document_participants.forEach((doc) => {
          if (doc?.DataObjectUUID) {
            uuids.push(doc.DataObjectUUID);
          }
        });
      }

      // recurse into subfolders
      if (Array.isArray(child.folder_participants)) {
        traverseFolders(child.folder_participants);
      }
    });
  };

  // collect root documents
  if (Array.isArray(data?.document_participants)) {
    data.document_participants.forEach((doc) => {
      if (doc?.DataObjectUUID) {
        uuids.push(doc.DataObjectUUID);
      }
    });
  }

  // traverse root folders
  traverseFolders(data?.folder_participants);

  console.log("uuid collector 2", uuids);

  return uuids;
};

export const navigateSingleApp = (navigate, app) => {
  switch (app.App_Type) {
    case "Chatbot":
      navigate("/home/chatbot", {
        state: { name: "Search and Q&A" },
      });
      return;

    case "Agent":
      navigate("/home/tasklist", {
        state: { name: "SOP Assistant" },
      });
      return;
  }
};
export const processRolesAndFunctions = (roleEntries = []) => {
  const roles = [];
  const functions = [];

  roleEntries.forEach((entry) => {
    const [role, fns] = entry.split(":");

    if (role) roles.push(role.trim());

    if (fns) {
      functions.push(...fns.split(",").map((fn) => fn.trim()));
    }
  });

  // remove duplicates
  const roleString = [...new Set(roles)].join(",");
  const functionString = [...new Set(functions)].join(",");
  localStorage.setItem("roles", roleString);
  localStorage.setItem("roleFunctions", functionString);
};
export const authChannel = new BroadcastChannel("auth_channel");
