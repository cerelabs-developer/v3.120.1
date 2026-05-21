import { useState, useEffect } from "react";
import styles from "./UploadSOPExtractsModal.module.css";
import ConfirmationModal from "../ConfirmationModal/ConfirmationModal";
import {
  sendActionDataToTaskAdapter,
  getAllowedTypesAsMsg,
  validateFileType,
  normalizeTaskName,
} from "../../utils/helper";
import { useSelector } from "react-redux";
import ModalCancelButton from "../ModalCancelButton/ModalCancelButton";
import ModalSubmitButton from "../ModalSubmitButton/ModalSubmitButton";
import config from "../../data/config";

const UploadSOPExtractsModal = ({
  isOpen,
  onClose,
  selectedTask,
  onSubmit,
}) => {
  const [file, setFile] = useState(null);
  const [taskName, setTaskName] = useState(selectedTask || "");
  const [role, setRole] = useState("");
  const [error, setError] = useState("");
  const [showCancelConfirm, setShowCancelConfirm] = useState(false);
  const [isConfirmed, setIsConfirmed] = useState(false);
  const [funcData, setFunData] = useState("");
  const [cTask, setcTask] = useState(null);

  const currentTask = useSelector((state) => state.task.currentTask);

  const userData = useSelector((state) => state.session.user);

  useEffect(() => {
    if (isOpen) {
      setFile(null);
      setTaskName(selectedTask || "");
      setRole("");
      setError("");
      setIsConfirmed(false);
      setShowCancelConfirm(false);
    }
  }, [isOpen, selectedTask]);

  if (!isOpen) return null;

  useEffect(() => {
    if (!currentTask) return;

    setcTask(currentTask);

    const contentParse = JSON.parse(currentTask.input_widget);

    let parsed = contentParse;
    if (typeof contentParse === "string") {
      parsed = JSON.parse(contentParse);
    }

    //console.log("Parsed input_widget (Extracts):", parsed);

    const firstKey = Object.keys(parsed)[0];

    if (firstKey && Array.isArray(parsed[firstKey])) {
      //console.log("Extracts funcData:", parsed[firstKey][0]);
      //console.log(
      //   "Extracts Task_Function:",
      //   parsed[firstKey][0]?.Task_Function,
      // );
      setFunData(parsed[firstKey][0]);
    } else {
      console.warn("Invalid widget format:", parsed);
      setFunData({});
    }
  }, [currentTask]);

  const handleSubmit = async (e) => {
    e.preventDefault();

    if (!file) {
      return setError("Please upload a document.");
    }

    setError("");
    // setIsConfirmed(true);
    onSubmit({ fileName: file.name });

    try {
      const reader = new FileReader();

      reader.onload = async () => {
        const base64String = reader.result.split(",")[1];

        const backendTaskName = "Responsibility Extracts";

        const { extension, err } = validateFileType(file.name, backendTaskName);
        if (err) {
          setError(err);
          setFile(null);
          return;
        }

        setIsConfirmed(true);

        // normalize task name
        const normalizedTaskName = taskName.toLowerCase();

        if (!currentTask) {
          console.error("No current task found");
          return;
        }

        let contentParse = JSON.parse(currentTask.input_widget);

        if (typeof contentParse === "string") {
          contentParse = JSON.parse(contentParse);
        }
        if (typeof contentParse === "string") {
          contentParse = JSON.parse(contentParse);
        }

        const funcKey = Object.keys(contentParse)[0];
        const funcData = contentParse[funcKey][0];

        //console.log("Extracts funcData at submit:", funcData);
        //console.log("Extracts TaskFunction going:", funcData?.Task_Function);

        // === BUILD jsonObjectToSend (FINAL PAYLOAD) ===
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
              Object: base64String,
              ObjectSourceFileName: file.name,
              ObjectFormat: extension,
            },
          ],

          TaskType_Id: 1,
        };
        //console.log("checking jsonObjectToSend", jsonObjectToSend);

        //console.log("Triggering backend task:", jsonObjectToSend);

        const response = await sendActionDataToTaskAdapter(jsonObjectToSend);
        //console.log("checking response from SOP modal", response);

        if (!response?.error) {
          //console.log("Task triggered successfully:", response);
          handleClose();
        } else {
          console.error("Task execution failed:", response.error);
          setError("Task execution failed.");
        }
      };

      reader.onerror = () => {
        setError("Failed to read file. Please try again.");
      };

      reader.readAsDataURL(file);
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
          <span className={styles.taskTitleText}>{taskName}</span>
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
            <label className={styles.fileInputWrapper}>
              <input
                type="file"
                onChange={(e) => setFile(e.target.files[0])}
                hidden
              />

              <span className={styles.fileName}>
                {file ? file.name : "No SOP Selected"}
              </span>

              <span className={styles.fileBtn}>Select file</span>
            </label>

            <span className={styles.fileHint}>
              File formats: {getAllowedTypesAsMsg("Responsibility Extracts")}
            </span>
          </div>

          <div className={styles.dividerWhite} />
          {error && <p className={styles.errorText}>{error}</p>}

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

export default UploadSOPExtractsModal;
