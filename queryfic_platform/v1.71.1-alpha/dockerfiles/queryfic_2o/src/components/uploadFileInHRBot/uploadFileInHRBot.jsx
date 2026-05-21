import { useState, useEffect } from "react";
import styles from "./uploadFileInHRBot.module.css";
import ConfirmationModal from "../ConfirmationModal/ConfirmationModal";
import {
  validateFileType,
  sendActionDataToTaskAdapter,
} from "../../utils/helper";
import { useSelector, useDispatch } from "react-redux";
import ModalCancelButton from "../ModalCancelButton/ModalCancelButton";
import ModalSubmitButton from "../ModalSubmitButton/ModalSubmitButton";
import { v4 as uuidv4 } from "uuid";
import { setCurrentChat } from "../../store/chatSlice";
import { selectUnifiedMessages } from "../../store/selectors/chatSelectors";

const UploadFileInHRBot = ({
  isOpen,
  onClose,
  selectedTask,
  description,
}) => {
  const currentSingleChat = useSelector(selectUnifiedMessages);
  const [file, setFile] = useState(null);
  const [taskName, setTaskName] = useState(selectedTask || "");
  const [error, setError] = useState("");
  const [showCancelConfirm, setShowCancelConfirm] = useState(false);
  const [isConfirmed, setIsConfirmed] = useState(false);
  const [cTask, setcTask] = useState(null);

  const userData = useSelector((state) => state.session.user);
  
  const currentApp = useSelector((s) =>  s.chat.currentApp);
const metadata = JSON.parse(currentApp?.A_Metadata || "{}");
const dispatch = useDispatch();
const currentChatId = useSelector((s) => s.chat.currentChatId);

  const generateUUID = (fileName) => {
  const nameWithoutExt = fileName.replace(/\.[^/.]+$/, "");

  const uuid = Math.random().toString(36).substring(2, 10); 

  return `${nameWithoutExt}_${uuid}`;
};

  useEffect(() => {
    if (isOpen) {
      setFile(null);
      setTaskName(selectedTask || "");
      setError("");
      setIsConfirmed(false);
      setShowCancelConfirm(false);
    }
  }, [isOpen, selectedTask]);

  if (!isOpen) return null;

  const handleSubmit = async (e) => {
    e.preventDefault();
    setError("");

    try {
      if (!file) {
        setError("Please select a file.");
        return;
      }

      const reader = new FileReader();

      reader.onload = async () => {
        const base64String = reader.result.split(",")[1];

        const { extension, err } = validateFileType(file.name, taskName);

        if (err) {
          setError(err);
          setFile(null);
          return;
        }

        setIsConfirmed(true);

        if (!userData?.accessToken) {
          throw new Error("Access token not found. Please log in again.");
        }

        const new_uuid = generateUUID(file.name)

        const jsonObjectToSend = {
          TaskMetaData: {
            'Show_Report': true,
            'User_Id': userData?.userid,
            'Folder_Path':metadata?.QueryRoot,
            "Data_Object_UUID":new_uuid,
            "Pagewise_Segmentation":"True",
            "Document_Type":"Other",
            "Document_Title":file.name.split('.')[0],
            "File_Name":file.name,
            "DocumentUUID": [new_uuid],
          },

          AccessToken: userData.accessToken,
          TaskFunction: "Upload_File_For_RAG",
          UH_Id: userData.userid,
          TaskContextKey:uuidv4(),

          Task: [
            {
              Object: base64String,
              ObjectSourceFileName: file.name,
              ObjectFormat: extension,
            },
          ],

          TaskType_Id: 2,
        };

        if (metadata?.QueryRootLevel?.toLowerCase() === "conversation") {
          const appName = currentApp?.A_Name;
          const isNewConversation = !currentSingleChat?.length;

          let existing = {};
          try {
            const raw = localStorage.getItem('conversationUUID');
            const parsed = JSON.parse(raw);
            if (parsed !== null && typeof parsed === 'object' && !Array.isArray(parsed)) {
              existing = parsed;
            }
          } catch {
            existing = {};
          }

          const conversationUUID = currentChatId;

          if (isNewConversation && !existing[appName]) {
            existing[appName] = conversationUUID;
            localStorage.setItem('conversationUUID', JSON.stringify(existing));
          }

          jsonObjectToSend.TaskMetaData.Folder_Path = `${metadata?.QueryRoot}/${conversationUUID}`;
        }

        const response = await sendActionDataToTaskAdapter(jsonObjectToSend);

        if (!response?.error) {
          handleClose();
        } else {
          console.error("Task execution failed:", response.error);
          setError("Task execution failed.");
      setIsConfirmed(false);
        }

      };

      reader.onerror = () => {
        setError("Failed to read file. Please try again.");
      setIsConfirmed(false);
      };

      reader.readAsDataURL(file);
    } catch (error) {
      console.error("Error uploading file:", error);
      setError("An error occurred. Please try again.");
      setIsConfirmed(false);
    }
  };

  const handleClose = () => {
    setShowCancelConfirm(false);
    onClose();
  };

  return (
    <div className={styles.modalOverlay}>
      <div className={styles.modalContent}>
        <div className={styles.formTitle}>
          {cTask?.icon && (
            <img
              src={`data:image/svg+xml;base64,${cTask?.icon}`}
              className={styles.taskIcon}
            />
          )}
          <span className={styles.taskTitleText}>Upload File</span>
        </div>

        <div className={styles.dividerWhite} />

        <form onSubmit={handleSubmit}>
          <div className={styles.formGroup}>
            <p className={styles.descriptionText}>
              {description || "--Task Description--"}
            </p>
          </div>

          {/* File Input */}
          <div className={styles.formGroup}>
            <label>
              <span className={styles.required}>*</span>
              Select file
            </label>

            <div className={styles.fileInputWrapper}>
              <input
                type="file"
                onChange={(e) => setFile(e.target.files[0])}
              />

              <span className={styles.fileName}>
                {file ? file.name : "No file Selected"}
              </span>

              <label htmlFor="fileUpload" className={styles.fileBtn}>
                Select file
              </label>
            </div>

            <span className={styles.fileHint}>File formats: *.pdf</span>
          </div>

          <p className={styles.errorText}>{error}</p>

          <div className={styles.dividerWhite} />

          <div className={styles.formActions}>
            <ModalCancelButton onCancel={setShowCancelConfirm} />
            <ModalSubmitButton isConfirmed={isConfirmed} />
          </div>
        </form>

        <ConfirmationModal
          isOpen={showCancelConfirm}
          onCancel={() => setShowCancelConfirm(false)}
          onConfirm={handleClose}
        />
      </div>
    </div>
  );
};

export default UploadFileInHRBot;
