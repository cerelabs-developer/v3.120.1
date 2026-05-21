// Assets
import logo from "/assets/client/header_logo.svg";
import landingImg from "/assets/client/landing_page_image.png";
import userIcon from "/assets/queryfic/user_profile.svg";
import favicon from "/assets/client/favicon.ico";
import { normalizeTaskName } from "../utils/helper";
import UploadSopHygieneModal from "../components/UploadSopHygieneModal/UploadSopHygieneModal";
import UploadTrainingSheetModal from "../components/UploadTrainingSheetModal/UploadTrainingSheetModal";
import UploadSopGuidelinesCheckModal from "../components/UploadSopGuidelinesCheckModal/UploadSopGuidelinesCheckModal";
import UploadSOPExtractsModal from "../components/UploadSOPExtractsModal/UploadSOPExtractsModal";
import UploadFileInHRBot from "../components/uploadFileInHRBot/uploadFileInHRBot";
import UploadAnalyseContract from "../components/UploadAnalyseContractModal/UploadAnalyseContractModal";

const config = {
  /* App Info */
  companyName: "Queryfic",
  appTitle: "Queryfic",

  companyPolicyTC: "Queryfic can make mistakes. Trust but review.",
  companyPolicyToggle: false,

  /* Branding */
  companyLogo: logo,
  companyImg: landingImg,
  userIcon,
  companyLogoMini: favicon,

  /* Landing */
  landingDescription: `
    <p>
      Queryfic is your essential GenAI-powered enterprise knowledge agent,
      effortlessly creating a comprehensive knowledge base from your diverse
      data sources. Leveraging this wealth of information, it generates
      insightful feeds tailored to various user needs. Its intuitive interface
      and advanced capabilities simplify information retrieval and
      decision-making, revolutionizing how businesses harness their data assets.
      Whether you seek quick answers or concise document summaries, Queryfic
      empowers users to extract precise insights effortlessly.
    </p>
  `,

  /* Chat UI */
  chatBotDescription: "What can I help with today?",
  chatbotWelcomeTitle: "Welcome ",
  chatbotPlaceHolder: "Ask Queryfic",

  /* Footer */
  footer: "Powered by Queryfic, Cere Labs Pvt Ltd.",
  isFooterVisible: true,

  /* Security */
  aesKey: "44bf349d3bb7e0b6",

  /* Chat Settings */
  chat: {
    Business_UseCase_Code: "Knowledge Repository",
    Pdf_File_Name: "New File",
    Get_Answer: {
      value: "Get Answer",
      function: "chatBotGetAnswer",
    },
    Get_Document: {
      value: "Get Document",
      function: "chatBotGetDocument",
    },
    Analyse_contract: {
      value: "Analyse contract",
      function: "chatBotAnalyseContract",
    },
    HR_Chatbot_File_Upload: {
      value: "Hr Chatbot Upload",
      function: "chatBotHrFileUpload",
    },

    HR_Chatbot_Suggession: {
      value: "HR Chatbot Suggession",
      function: "chatBotHrSuggession",
    },
  },
  authType: {
    Microsoft: "Microsoft",
    Google: "Google",
    Queryfic: "Queryfic",
  },

  // Base URLS

  AUTH: "http://localhost:50311",
  APPS: "http://localhost:51127",
  CHAT: "http://localhost:51125",
  TASK: "http://localhost:51117",
  TASK_DAS: "http://localhost:51116",
  TASK_DAS_WS: "localhost:51116",
  AUTH_REDIRECT_URL: "https://localhost",
  QA_SERVICE: "http://localhost:51115",
  PUBLISH_RABBITMQ_MESSAGE: "http://localhost:51147",
  KNOWLEDGE_GRAPH_DAS: "http://localhost:51123",
  ISSUE_TRACKER: "http://localhost:51148",
  COLLATOR_SERVICE: "http://localhost:51128",
  /* UI */
  favicon: favicon,

  // TaskTable related config

  noFileFound: "No file found",
  noTaskFound: "No tasks found",
  taskStatus: {
    inProgress: "InProgress",
    failed: "Failed",
    completed: "Completed",
  },

  mainTitle: "SOP assistant",

  pageTitle: {
    dashboard: "Tasklist",
  },

  pageDescription: {
    dashboard:
      "Welcome to the Tasklist, your central hub for all task management activities. This is where you can view and manage your tasks. The table below provides a detailed list of tasks.",
  },

  footerDescriptiion: {
    dashboard: "A product by Cere Labs Pvt. Ltd. © ",
  },
  entryPerPage: [5, 15, 25],

  // TASK_MODAL_CONFIG

  [normalizeTaskName("SOP Hygiene Check")]: {
    modalComponent: UploadSopHygieneModal,
    allowedFileType: ["odt"],
    icon: "hygienecheck.svg",
  },
  [normalizeTaskName("Training assessment sheet")]: {
    modalComponent: UploadTrainingSheetModal,
    allowedFileType: ["pdf", "odt"],
    icon: "trainingsheet.svg",
  },
  [normalizeTaskName("SOP Guidelines Check")]: {
    modalComponent: UploadSopGuidelinesCheckModal,
    allowedFileType: ["pdf"],
    icon: "guidelinecheck.svg",
  },
  [normalizeTaskName("Responsibility Extracts")]: {
    modalComponent: UploadSOPExtractsModal,
    allowedFileType: ["pdf", "odt"],
    icon: "sopextract.svg",
  },
  [normalizeTaskName("Analyse Contract")]: {
    modalComponent: UploadAnalyseContract,
    allowedFileType: ["pdf", "txt", "docx"],
    icon: "sopextract.svg",
  },
  [normalizeTaskName("Hr Chatbot Upload")]: {
    modalComponent: UploadFileInHRBot,
    allowedFileType: ["pdf"],
    icon: "sopextract.svg",
  },
  TaskTypeName: "Workflow",
  sidebarClosedToMini: true,

  conversationDataSourceType: {
    knowledge: "Knowledge Base",
    conversation: "Set of Files",
    app: "Set of Files",
  },

  signupDetail: {
    Role: ["Client"],
    Organization_Name: "Cere Labs",
    Expiry_Year: 2,
  },
  sessionExpiryTimeInDays: 30,
  regenerateResponsibilityAvailable: false,
  response_errormsg: "Response is not available at this moment.",
  file_errormsg: "File is not available for download at this moment.",
};

export default config;
