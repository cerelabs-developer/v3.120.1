import React, { useState, useEffect } from "react";
import "./Home.css";
import DisplayPdf from "../DisplayPdf/DisplayPdf";
import DataTable from "../DataTable/DataTable";
import Footer from "../Footer/Footer";
import { CheckCircle, CircleArrowDown, Save, XCircle } from "lucide-react";
import axios, { CanceledError } from "axios";
import {
  COMMON_DAS_BASE_URL,
  PUBLISH_RABBITMQ_BASE_URL,
  COMMON_DAS_ISSUE_TRACKER_TASK_INPUT,
  PUBLISH_RABBITMQ_END_POINT,
  SAVE_DRAFT_CONTENT_TYPE,
  COMMAN_DAS_SAVE_DRAFT_CONTENT_DETAILS,
  SAVE_DRAFT_STATUS_INTERVAL_CHECK_TIME,
  SAVE_DRAFT_CONTENT_STATUS,
} from "../../config";
import PopUpModal from "../PopUp/PopUpModal";
import { toast, ToastContainer } from "react-toastify";
import "react-toastify/dist/ReactToastify.css";
import {
  loadData,
  saveCorrectionList,
  getCorrectionList,
} from "../../utils/indexedDB";
import { createBase64FromObject } from "../OssHelper/ossUploader";
import { Button } from "antd";

const Home = () => {
  const [isCollapsed, setIsCollapsed] = useState(false);
  const [isSmallScreen, setIsSmallScreen] = useState(window.innerWidth < 1013);
  const [searchTerm, setSearchTerm] = useState("");
  const [pageNo, setPageNo] = useState(1);
  const [selectedRows, setSelectedRows] = useState([]); // Move selectedRows state here
  const [isModalOpen, setIsModalOpen] = useState(false);
  const [modalMessage, setModalMessage] = useState("");
  const [onConfirmAction, setOnConfirmAction] = useState(null);
  const [correctionData, setCorrectionData] = useState(null); // for DataTable
  const [pdfBlobUrl, setPdfBlobUrl] = useState(null); // for DisplayPdf
  const [correctionJsonContentId, setCorrectionJsonContentId] = useState(null);
  const [taskContextKey, setTaskContextKey] = useState(null);
  const [issueTrackerContextKey, setIssueTrackerContextKey] = useState(null);
  const [dataObjectUUID, setDataObjectUUID] = useState(null);
  const [hasUnsavedChanges, setHasUnsavedChanges] = useState(false);
  const [isDownloadEnabled, setIsDownloadEnabled] = useState(false);

  useEffect(() => {
    const fetchTaskData = async () => {
      try {
        const params = new URLSearchParams(window.location.search);
        const task_context_key = params.get("task_context_key");

        if (!task_context_key) {
          console.error("task_context_key missing in URL");
          return;
        }
        setTaskContextKey(task_context_key);

        const response = await axios.get(
          `${COMMON_DAS_BASE_URL}/${COMMON_DAS_ISSUE_TRACKER_TASK_INPUT}?task_context_key=${task_context_key}`
        );
        const taskData = response.data;
        console.log("Raw API Response:", taskData);

        const pdf_preview = taskData?.cObjResponseData?.PreviewContent;
        const correction_json = taskData?.cObjResponseData?.CorrectionJson;
        const correction_json_contentId =
          taskData?.cObjResponseData?.CorrectionJsonContentId;
        const issue_tracker_task_context_key =
          taskData?.cObjResponseData?.IssueTrackerTaskContextKey;
        const data_object_uuid = taskData?.cObjResponseData?.DataObjectUUID;
        setDataObjectUUID(data_object_uuid);
        setCorrectionJsonContentId(correction_json_contentId);
        setIssueTrackerContextKey(issue_tracker_task_context_key);

        // --- Handle PDF ---
        if (pdf_preview) {
          const byteCharacters = atob(pdf_preview);
          const byteArray = new Uint8Array(
            Array.from(byteCharacters).map((char) => char.charCodeAt(0))
          );
          const blob = new Blob([byteArray], { type: "application/pdf" });
          const blobUrl = URL.createObjectURL(blob);
          setPdfBlobUrl(blobUrl);
        } else {
          console.error("No PreviewContent in API response");
        }

        // --- Handle Correction JSON ---
        if (correction_json) {
            const decodedJson = JSON.parse(atob(correction_json));

          setCorrectionData(decodedJson);
          console.log("Decoded json:", decodedJson);
        } else {
          console.error("No CorrectionJson in API response");
        }
      } catch (error) {
        console.error("Error fetching task data:", error);
        toast.error("Failed to fetch task data.");
      }
    };

    fetchTaskData();
  }, []);

  useEffect(() => {
    if (!taskContextKey) return;
    let isMounted = true; // to avoid state updates on unmounted component
    const checkDownloadEligibility = async () => {
      try {
        const response = await axios.get(
          `${COMMON_DAS_BASE_URL}${COMMAN_DAS_SAVE_DRAFT_CONTENT_DETAILS}`,
          {
            params: {
              context_key: taskContextKey,
              content_type: SAVE_DRAFT_CONTENT_TYPE,
              content_status: SAVE_DRAFT_CONTENT_STATUS,
              base64_output: "false",
            },
          }
        );
        const status = response?.data?.cObjResponseData?.CS_Name;
        console.log(" Save draft task status:", status);
        console.log("Status save draft output:", response.data);
        if (isMounted) {
          setIsDownloadEnabled((prev) => {
            const newValue = status === "active";
            return prev !== newValue ? newValue : prev;
          });
        }
      } catch (error) {
        console.error("Error polling save draft task status:", error);
        if (isMounted) {
          setIsDownloadEnabled(false);
        }
      }
    };
    // initial call immediately
    checkDownloadEligibility();
    // start interval
    const interval = setInterval(
      checkDownloadEligibility,
      SAVE_DRAFT_STATUS_INTERVAL_CHECK_TIME
    );
    // cleanup
    return () => {
      isMounted = false;
      clearInterval(interval);
    };
  }, [taskContextKey]);

  const openModal = (message, action) => {
    setModalMessage(message);
    setOnConfirmAction(() => action); // Store function reference
    setIsModalOpen(true);
  };

  const handleConfirm = () => {
    if (onConfirmAction) onConfirmAction();
    setIsModalOpen(false);
  };

  const handleSearchAndPageChange = (newPageNo) => {
    setPageNo(newPageNo); // Update page number with the row's page number
  };

  const handleCancel = () => {
    // Try to close the current tab
    window.close();
  };

  async function handleSaveDraft() {
    // Disable download immediately
    setIsDownloadEnabled(false);

    // Proceed with upload
    await processAndUpload("correction_list_save_draft", "save draft");

    // Re-enable download after a short delay (5 seconds)
    setTimeout(() => {
      // Let polling take over after a short buffer
      console.log(" Re-enabling download (if status is active)");
      // Note: Don't force-enable — let polling handle real status
    }, 5000);
  }

  const handleDownloadOdtFile = async () => {
    try {
      const response = await axios.get(
        `${COMMON_DAS_BASE_URL}${COMMAN_DAS_SAVE_DRAFT_CONTENT_DETAILS}`,
        {
          params: {
            context_key: taskContextKey,
            content_type: SAVE_DRAFT_CONTENT_TYPE,
            content_status: SAVE_DRAFT_CONTENT_STATUS,
            base64_output: true,
          },
        }
      );

      const actionData = response.data?.cObjResponseData;
      const base64 = actionData?.Content_file_base64;
      const fileName = actionData?.Content_file_name;
      console.log("Download save draft output:", actionData);

      if (!base64) {
        throw new Error("Base64 data is empty or not available.");
      }

      const byteCharacters = atob(base64);
      const byteArray = new Uint8Array(
        Array.from(byteCharacters).map((char) => char.charCodeAt(0))
      );
      const blob = new Blob([byteArray], {
        type: "application/vnd.oasis.opendocument.text",
      });

      const url = URL.createObjectURL(blob);
      const a = document.createElement("a");
      a.href = url;
      const cleanedFileName = (fileName?.startsWith("temp") || fileName?.startsWith("temporary"))
        ? fileName.replace(/^(temporary|temp)/i, "")
        : fileName;
      a.download = cleanedFileName;
      document.body.appendChild(a);
      a.click();
      a.remove();
      URL.revokeObjectURL(url);
      console.log("Download save draft output:", actionData);
      toast.success("Download started.");
    } catch (err) {
      console.error("Download failed", err);
      toast.error("ODT file not available yet. Try again in a few seconds.");
    }
  };

  async function handleFinish() {
    await processAndUpload("correction_list_finish", "finish");
  }

  async function processAndUpload(keyName, state, workingData = null) {
    try {
      let allData = workingData;

      if (!allData) {
        allData = await loadData();
        console.log("Loaded Data:", allData);
      }

      if (!allData.length) {
        console.error("No data found to upload.");
        toast.error("No data found to upload.");
        return;
      }

      const formattedData = allData.map((item) => ({
        "Page Number": item.page,
        "Category Name": item.category,
        Location: item.location,
        Issue: item.issue,
        "Suggested Correction": item.correction,
        "Issue Text": item.issueText,
        "Correction Text": item.correctionText,
        "Correction Category": item.correctionCategory,
        "Issue Text Start": item.issueTextStart,
        "Issue Text End": item.issueTextEnd,
        status: item.status || inferStatusFromTab(item),
      }));
      console.log("Formatted Data:", formattedData);

      const outputJson = {
        CorrectionJson: formattedData,
        CorrectionJsonContentId: correctionJsonContentId,
        DataObjectUUID: dataObjectUUID,
      };

      const base64Encoded = await createBase64FromObject(outputJson);
      console.log("Base64 Created Successfully.");

      if (base64Encoded) {
        await sendMessageToQueue(base64Encoded, state);
      } else {
        toast.error("Failed to create Base64 from file data.");
      }
    } catch (error) {
      console.error("Error during Save/Finish:", error);
      toast.error("Error occurred while saving or finishing.");
    }
  }

  // Helper to infer status based on tabs (optional)
  function inferStatusFromTab(item) {
    if (item.tab === "Open") return "open";
    if (item.tab === "Resolved") return "resolved";
    if (item.tab === "Rejected") return "rejected";
    return "open"; // default
  }

  const sendMessageToQueue = async (base64Message, state) => {
    try {
      const payload = {
        Output: {
          IssueTrackerOutput: {
            Base64EncodedFile: base64Message,
            File_Format: "json",
            File_Name: "output.json",
          },
        },
        Root_Tr_Context_Key: issueTrackerContextKey,
        Status: state === "finish" ? "Finish" : "SaveDraft",
      };

      const response = await axios.post(
        `${PUBLISH_RABBITMQ_BASE_URL}/${PUBLISH_RABBITMQ_END_POINT}`,
        payload
      );
      console.log(response.data);

      if (state === "finish") {
        // Close tab after toast timeout
        toast.success(
          "Corrections saved successfully and changes will be applied to the document.",
          {
            autoClose: 3000,
            onClose: () => window.close(),
          }
        );
      } else {
        toast.success("Corrections draft saved successfully.");
      }
    } catch (error) {
      console.error(error);
      toast.error("Failed to send message");
    }
  };
  useEffect(() => {
    // Function to check screen size
    const handleResize = () => {
      setIsSmallScreen(window.innerWidth < 1013);
    };

    // Attach event listener
    window.addEventListener("resize", handleResize);

    // Cleanup event listener on unmount
    return () => window.removeEventListener("resize", handleResize);
  }, []);

  return (
    <div className="home-container">
      <ToastContainer position="top-center" autoClose={3000} />
      {/* Top Buttons */}
      <div className="top-buttons">
        <Button
          className="cancel-btn"
          title="Close issue tracker"
          onClick={() =>
            openModal(
              "Are you sure you want to abort the corrections?",
              handleCancel
            )
          }
        >
          Close <XCircle size={16} strokeWidth={3} />
        </Button>
        <button
          className="download-btn"
          onClick={() =>
            openModal(
              "Do you want to download latest save draft odt file?",
              handleDownloadOdtFile
            )
          }
          title="Download latest save draft"
          disabled={!isDownloadEnabled} // 👈 Add this line
        >
          <CircleArrowDown size={26} strokeWidth={2.5} />
        </button>
        <Button
          className="save-draft-btn"
          onClick={() =>
            openModal("Do you want to save current progress?", handleSaveDraft)
          }
          title="Save current corrections"
          disabled={!hasUnsavedChanges} // Disable if no changes
        >
          Save draft <Save size={16} strokeWidth={3} />
        </Button>
        <Button
          className="finish-btn"
          onClick={() =>
            openModal("Are you sure you want to finish and exit?", handleFinish)
          }
          title="Finish issue corrections"
        >
          Finish <CheckCircle size={16} strokeWidth={3} />
        </Button>
      </div>
      <PopUpModal
        isOpen={isModalOpen}
        onClose={() => setIsModalOpen(false)}
        onConfirm={handleConfirm}
        message={modalMessage}
      />
      <div
        className={`pdf-wrapper ${
          isSmallScreen ? "small-screen" : "large-screen"
        } ${isCollapsed ? "collapsed" : ""}`}
      >
        {isSmallScreen && (
          <Button
            className="toggle-button"
            onClick={() => setIsCollapsed(!isCollapsed)}
          >
            {isCollapsed ? "Show▼" : "Hide▲"}
          </Button>
        )}
        {!isSmallScreen || !isCollapsed ? (
          <div className="data-table-container">
            <DataTable
              correctionData={correctionData}
              searchTerm={searchTerm}
              setSearchTerm={setSearchTerm}
              onSearchAndPageChange={handleSearchAndPageChange}
              selectedRows={selectedRows}
              setSelectedRows={setSelectedRows}
              setHasUnsavedChanges={setHasUnsavedChanges}
            />
          </div>
        ) : null}
        <div className="pdf-container">
          {pdfBlobUrl ? (
            <DisplayPdf
              searchTerm={searchTerm}
              setSearchTerm={setSearchTerm}
              pageNo={pageNo}
              pdfFile={pdfBlobUrl}
            />
          ) : (
            <p>Loading PDF...</p>
          )}
        </div>
      </div>
      <Footer />
    </div>
  );
};

export default Home;
