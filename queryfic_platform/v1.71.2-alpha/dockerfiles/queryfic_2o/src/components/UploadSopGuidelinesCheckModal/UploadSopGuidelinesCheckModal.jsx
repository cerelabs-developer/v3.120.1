import { useState, useEffect } from "react";
import styles from "./UploadSopGuidelinesCheckModal.module.css";
import ConfirmationModal from "../ConfirmationModal/ConfirmationModal";
import {
  sendActionDataToTaskAdapter,
  parseInputWidget,
  normalizeTaskName,
} from "../../utils/helper";
import {
  fileToBase64,
  getAllowedTypesAsMsg,
  validateFileType,
} from "../../utils/helper";
import { useSelector } from "react-redux";
import ModalCancelButton from "../ModalCancelButton/ModalCancelButton";
import ModalSubmitButton from "../ModalSubmitButton/ModalSubmitButton";
import config from "../../data/config";

const UploadSopGuidelinesCheckModal = ({
  isOpen,
  onClose,
  selectedTask,
  onSubmit,
}) => {
  const [taskName, setTaskName] = useState(selectedTask || "");
  const [role, setRole] = useState("");
  const [error, setError] = useState("");
  const [showCancelConfirm, setShowCancelConfirm] = useState(false);
  const [isConfirmed, setIsConfirmed] = useState(false);
  const [sopFile, setSopFile] = useState(null);
  const [guidelinesFile, setGuidelinesFile] = useState(null);
  const [funcData, setFunData] = useState("");
  const [cTask, setcTask] = useState(null);
  const taskDetails = useSelector((state) => state.task.task_details);
  const currentTask = useSelector((state) => state.task.currentTask);

  const userData = useSelector((state) => state.session.user);

  useEffect(() => {
    if (isOpen) {
      setSopFile(null);
      setTaskName(selectedTask || "");
      setRole("");
      setError("");
      setIsConfirmed(false);
      setShowCancelConfirm(false);
      setGuidelinesFile(null);
    }
  }, [isOpen, selectedTask]);

  useEffect(() => {
    if (!currentTask) return;

    setcTask(currentTask);

    const contentParse = parseInputWidget(currentTask.input_widget);

    const firstKey = Object.keys(contentParse)[0];

    if (firstKey && Array.isArray(contentParse[firstKey])) {
      setFunData(contentParse[firstKey][0]);
    } else {
      console.log("Invalid widget format:", contentParse);
      setFunData({});
    }
  }, [currentTask]);

  if (!isOpen) return null;

  const handleSubmit = async (e) => {
    e.preventDefault();

    if (!sopFile || !guidelinesFile) {
      return setError("Please upload both SOP and Guidelines documents.");
    }

    setError("");
    // setIsConfirmed(true);
    onSubmit({ fileName: sopFile.name });

    try {
      // Convert both files to base64
      const sopBase64 = await fileToBase64(sopFile);
      const guidelinesBase64 = await fileToBase64(guidelinesFile);

      const guidelineRes = validateFileType(guidelinesFile.name, taskName);
      if (guidelineRes.err) {
        setError(guidelineRes.err);
        setGuidelinesFile(null);
        return;
      }
      const sopRes = validateFileType(sopFile.name, taskName);
      if (sopRes.err) {
        setError(sopRes.err);
        setSopFile(null);
        return;
      }

      setIsConfirmed(true);
      const matchedTask = currentTask;

      if (!matchedTask) {
        console.error("Task not found:", taskName);
        return;
      }

      let contentParse = JSON.parse(matchedTask.input_widget);
      if (typeof contentParse === "string") {
        contentParse = JSON.parse(contentParse);
      }
      console.log(matchedTask);
      const funcKey = Object.keys(contentParse)[0];
      const funcData = contentParse[funcKey][0];
      console.log(funcKey, contentParse, funcData);
      const jsonObjectToSend = {
        TaskMetaData: {
          Show_Report: true,
          User_Id: userData.userid,
          TT_Id: 1,
        },

        AccessToken: userData.accessToken,
        TaskFunction: funcData.Task_Function,
        UH_Id: userData.userid,
        TaskContextKey: "",

        Task: [
          {
            Type: "SOP",
            Object: sopBase64,
            ObjectSourceFileName: sopFile.name,
            ObjectFormat: sopRes.extension,
          },
          {
            Type: "GUIDELINES",
            Object: guidelinesBase64,
            ObjectSourceFileName: guidelinesFile.name,
            ObjectFormat: guidelineRes.extension,
          },
        ],

        TaskType_Id: 1,
      };

      console.log(`Triggering backend task for: ${taskName}`, jsonObjectToSend);

      const response = await sendActionDataToTaskAdapter(jsonObjectToSend);

      if (!response?.error) {
        console.log("Task triggered successfully:", response);
        handleClose();
      } else {
        console.error("Task execution failed:", response.error);
        setError("Task execution failed.");
      }
    } catch (error) {
      console.error("Error uploading file:", error);
      setError("An error occurred. Please try again.");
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
          <img
            src={`/assets/client/${config[normalizeTaskName(taskName)].icon}`}
            // alt={taskName}
            className={styles.taskIcon}
          />
          <span className={styles.taskTitleText}>
            {isConfirmed ? "Processing Task..." : taskName}
          </span>
        </div>

        <div className={styles.dividerWhite} />
        <form onSubmit={handleSubmit}>
          <div className={styles.formGroup}>
            <p className={styles.descriptionText}>
              {funcData["Task_Description"] || "No description provided"}
            </p>
          </div>

          <div className={styles.formGroup}>
            <label>
              {" "}
              <span className={styles.required}>*</span>Select SOP
            </label>

            <label htmlFor="sopUpload" className={styles.fileInputWrapper}>
              <input
                type="file"
                id="sopUpload"
                onChange={(e) => setSopFile(e.target.files[0])}
                required
              />

              <span className={styles.fileName}>
                {sopFile ? sopFile.name : "No SOP selected"}
              </span>

              <label htmlFor="sopUpload" className={styles.fileBtn}>
                Select file
              </label>
            </label>
            <span className={styles.fileHint}>
              File formats:{getAllowedTypesAsMsg(taskName)}
            </span>
          </div>

          {/* Guideline Upload */}
          <div className={styles.formGroup}>
            <label>
              <span className={styles.required}>*</span>Select Guideline
            </label>

            <label
              htmlFor="guidelineUpload"
              className={styles.fileInputWrapper}
            >
              <input
                type="file"
                id="guidelineUpload"
                onChange={(e) => setGuidelinesFile(e.target.files[0])}
                required
              />

              <span className={styles.fileName}>
                {guidelinesFile ? guidelinesFile.name : "No Guideline Selected"}
              </span>

              <label htmlFor="guidelineUpload" className={styles.fileBtn}>
                Select file
                {/* <LuUpload className="uploadicon" /> */}
              </label>
            </label>
            <span className={styles.fileHint}>
              File formats: {getAllowedTypesAsMsg(taskName)}
            </span>
          </div>
          <p className={styles.errorText}>{error}</p>
          <div className={styles.dividerWhite} />
          <div className={styles.formActions}>
            {/* <button
              type="button"
              className={styles.cancelBtn}
              onClick={() => setShowCancelConfirm(true)}
            >
              Cancel
            </button> */}
            <ModalCancelButton onCancel={setShowCancelConfirm} />
            {/* <button type="submit" className={styles.submitBtn}>
              {isConfirmed ? "Uploading..." : "Submit"}
            </button> */}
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

export default UploadSopGuidelinesCheckModal;
