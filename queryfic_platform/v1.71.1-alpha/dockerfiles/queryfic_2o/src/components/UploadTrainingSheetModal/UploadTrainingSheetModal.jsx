import { useState, useEffect } from "react";
import styles from "./UploadTrainingSheetModal.module.css";
import ConfirmationModal from "../ConfirmationModal/ConfirmationModal";
import { Select } from "antd";
import {
  getAllowedTypesAsMsg,
  validateFileType,
  sendActionDataToTaskAdapter,
  normalizeTaskName,
} from "../../utils/helper";
import { useSelector } from "react-redux";
import ModalCancelButton from "../ModalCancelButton/ModalCancelButton";
import ModalSubmitButton from "../ModalSubmitButton/ModalSubmitButton";
import config from "../../data/config";

const UploadTrainingSheetModal = ({
  isOpen,
  onClose,
  selectedTask,
  onSubmit,
}) => {
  const [file, setFile] = useState(null);
  const [taskName, setTaskName] = useState(selectedTask || "");
  // const [role, setRole] = useState("");
  const [error, setError] = useState("");
  const [showCancelConfirm, setShowCancelConfirm] = useState(false);
  const [isConfirmed, setIsConfirmed] = useState(false);
  const [role, setRole] = useState(null);
  const [noOfQuestions, setNoOfQuestions] = useState(15);
  const [cTask, setcTask] = useState(null);
  const [funcData, setFunData] = useState("");
  const taskDetails = useSelector((state) => state.task.task_details);

  const userData = useSelector((state) => state.session.user);
  console.log("check user data", userData);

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
    if (!taskDetails?.length || !taskName) return;

    const matchedTask = taskDetails.find(
      (t) => t.function_name?.toLowerCase() === taskName.toLowerCase(),
    );

    if (!matchedTask) {
      console.error("Task not found:", taskName);
      return;
    }

    setcTask(matchedTask);

    let contentParse = JSON.parse(matchedTask.input_widget);

    if (typeof contentParse === "string") {
      contentParse = JSON.parse(contentParse);
    }

    const funcKey = Object.keys(contentParse)[0];
    const funcData = contentParse[funcKey][0];

    setFunData(funcData);
  }, [taskDetails, taskName]);

  const handleSubmit = async (e) => {
    e.preventDefault();

    if (!file) {
      return setError("Please upload a document.");
    }
    console.log(role);
    if (role == null || !role) {
      setError("Select role");
      return;
    }
    setError("");
    setIsConfirmed(false);
    onSubmit({ fileName: file.name });

    try {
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

        const matchedTask = taskDetails.find(
          (t) => t.function_name?.toLowerCase() === taskName.toLowerCase(),
        );

        if (!matchedTask) {
          console.error("Task not found:", taskName);
          return;
        }

        let contentParse = JSON.parse(matchedTask.input_widget);
        if (typeof contentParse === "string") {
          contentParse = JSON.parse(contentParse);
        }

        const funcKey = Object.keys(contentParse)[0];
        const funcData = contentParse[funcKey][0];

        // === BUILD FINAL jsonObjectToSend ===
        const jsonObjectToSend = {
          TaskMetaData: {
            Show_Report: true,
            User_Id: userData.userid,
            Training_Role: role,
            Number_Of_Questions: noOfQuestions,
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

        console.log(
          `Triggering backend task for: ${taskName}`,
          jsonObjectToSend,
        );

        const response = await sendActionDataToTaskAdapter(jsonObjectToSend);

        if (!response?.error) {
          console.log("Task triggered successfully:", response);
          handleClose();
        } else {
          console.error("Task execution failed:", response.error);
          setError("Task execution failed.");

      setIsConfirmed(false);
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
          <span className={styles.taskTitleText}>
            {isConfirmed ? "Processing Task..." : taskName}
          </span>
        </div>

        <div className={styles.dividerWhite} />
        <form onSubmit={handleSubmit}>
          <p className={styles.descriptionText}>
            {funcData["Task_Description"] || "No description provided"}
          </p>
          <div className={styles.formGroup}>
            <label>
              <span className={styles.required}>*</span>Select SOP
            </label>

            <div className={styles.fileInputWrapper}>
              <input
                type="file"
                id="fileUpload"
                onChange={(e) => setFile(e.target.files[0])}
                required
              />

              <span className={styles.fileName}>
                {file ? file.name : "No SOP Selected"}
              </span>

              <label htmlFor="fileUpload" className={styles.fileBtn}>
                Select file
              </label>
            </div>
            <span className={styles.fileHint}>
              File formats: {getAllowedTypesAsMsg(taskName)}
            </span>
          </div>

          <div className={styles.formGroup}>
            <label>
              <span className={styles.required}>*</span>Select Role
            </label>
            <Select
              value={role || undefined}
              placeholder="Select Role"
              onChange={(value) => setRole(value)}
              style={{ width: "100%" }}
              className={styles.customSelect}
              dropdownClassName={styles.customSelectDropdown}
            >
              <Select.Option value="Operator">Operator</Select.Option>
              <Select.Option value="Officer">Officer</Select.Option>
            </Select>
          </div>

          <div className={styles.formGroup}>
            <label>
              <span className={styles.required}>*</span>No. of questions
            </label>
            <input
              min={1}
              value={noOfQuestions}
              onChange={(e) => setNoOfQuestions(e.target.value)}
              placeholder="Enter number of questions"
              style={{ width: "100%" }}
              className={styles.qinput}
            />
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

export default UploadTrainingSheetModal;
