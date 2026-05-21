import { useState, useEffect, useRef } from "react";
import { FaTrashAlt, FaFileAlt, FaDownload, FaFilter } from "react-icons/fa";
import { FaTable } from "react-icons/fa6";
import styles from "./TaskTable.module.css";
import DeleteModal from "../DeleteModal/DeleteModal";
import config from "../../data/config";
import FilterByDateModal from "../FilterByDateModal/FilterByDateModal";
import SearchBox from "../SearchBox/SearchBox";
import { Table, Tooltip, Space, Empty, message, Modal } from "antd";
import {
  downloadSingleFile,
  fetchTaskOutputFiles,
  decodeBase64Json,
  normalizeTaskName,
  formatDateToLocal,
} from "../../utils/helper";
import SOPExtractsHIL from "../SOPExtractsHIL/SOPExtractsHIL";
import { useTaskSocketUpdates } from "../../hooks/useTaskSocketUpdates";
import { useDispatch, useSelector } from "react-redux";
import { setCurrentTask } from "../../store/taskSlice";
import { ConfigProvider } from "antd";

const TaskTable = ({ taskName, setTaskName }) => {
  const [tasks, setTasks] = useState([]);
  const [displayedTasks, setDisplayedTasks] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);
  const [currentPage, setCurrentPage] = useState(1);
  const [entriesPerPage, setEntriesPerPage] = useState(config.entryPerPage[0]);
  const [searchTerm, setSearchTerm] = useState("");
  const [suggestions, setSuggestions] = useState([]);
  const [selectedTask, setSelectedTask] = useState("");
  const [selectedTaskData, setSelectedTaskData] = useState(null);
  const [isDocumentModalOpen, setIsDocumentModalOpen] = useState(false);
  const [documentUrl, setDocumentUrl] = useState("");
  const [isDeleteModalOpen, setIsDeleteModalOpen] = useState(false);
  const [taskToDelete, setTaskToDelete] = useState(null);
  const [isFilterOpen, setIsFilterOpen] = useState(false);
  const [filteredTaskIds, setFilteredTaskIds] = useState([]);
  const [openDownloadKey, setOpenDownloadKey] = useState(null);
  const [downloadFiles, setDownloadFiles] = useState([]);
  const [loadingDownloads, setLoadingDownloads] = useState(false);
  const downloadDropdownRef = useRef(null);
  const [isSOPExtractsOpen, setIsSOPExtractsOpen] = useState(false);
  const [sopRecord, setSopRecord] = useState(null);
  const [showModal, setShowModal] = useState(false);
  const [ActiveModal, setActiveModal] = useState(null);
  const [allRoleDuties, setRoleDuties] = useState({});
  const [currentTaskChildContextKey, setCurrentTaskChildContextKey] =
    useState(null);
  const [currentTaskRoleData, setCurrentTaskRoleData] = useState(null);
  const initialFetchDone = useRef(false);
  const session = useSelector((state) => state.session.user);
  const currentTask = useSelector((state) => state.task.currentTask);
  const userData = useSelector((state) => state.session.user);
  const dispatch = useDispatch();
  const deleteTaskByContextKey = (contextKey) => {
    setTasks((prevTasks) =>
      prevTasks.filter((task) => task.contextKey !== contextKey),
    );

    setDisplayedTasks((prevDisplayedTasks) =>
      prevDisplayedTasks.filter((task) => task.contextKey !== contextKey),
    );
  };

  const opentIssueTracker = (record) => {
    const link = `${config.ISSUE_TRACKER}/issue_tracker?task_context_key=${
      record.rootContextKey || record.contextKey
    }`;
    window.open(link, "_blank", "noopener,noreferrer");
  };

  const openRolesandResponsibilitesExtracts = async (record) => {
    const roleExtractData = await fetchRoleExtractTaskInput(
      record.rootContextKey || record.contextKey,
    );
    setCurrentTaskChildContextKey(record.contextKey);

    if (!roleExtractData?.cObjResponseData?.BotOutput?.Base64EncodedFile)
      throw new Error("Something went wrong!");

    const decodedRoleData = decodeBase64Json(
      roleExtractData.cObjResponseData.BotOutput.Base64EncodedFile,
    );

    if (decodedRoleData?.error) return;
    //console.log("dsfsf", record);

    if (!record.documentUUID) {
      message.error("Something went wrong!");
      return;
    }

    setRoleDuties(decodedRoleData.role_duties);
    //console.log("record.issdfjds", record);
    setSopRecord({
      sop_document_uuid: record.documentUUID,
      sop_document_title: record.fileName,
    });

    setIsSOPExtractsOpen(true);
  };
  const fetchRoleExtractTaskInput = async (taskContextKey) => {
    try {
      const response = await fetch(
        `${config.APPS}/read/role_extract_task_input?task_context_key=${encodeURIComponent(taskContextKey)}`,
        {
          method: "GET",
          headers: {
            "Content-Type": "application/json",
          },
        },
      );
      if (!response.ok) {
        throw new Error(`HTTP error! Status: ${response.status}`);
      }
      const data = await response.json();
      //console.log("Role Extract Task Input:", data);
      setCurrentTaskRoleData(data);
      return data;
    } catch (error) {
      console.error("Failed to fetch role extract task input:", error);
      throw error;
    }
  };

  const handleFormSubmit = (newTask) => {
    // setTasks((prev) => [...prev, newTask]);
  };

 
  useEffect(() => {
    if (!currentTask) return;

    const rawName = currentTask.title || currentTask.function_name;

    let normalized = normalizeTaskName(rawName);

    //console.log(normalized, "normalizednormalized");
    const taskAliasMap = {
      sopextracts: "responsibilityextracts",
    };

    if (taskAliasMap[normalized]) {
      normalized = taskAliasMap[normalized];
    }
    //Changes1
    const taskConfig = config[normalizeTaskName(normalized)];
    setSelectedTask(taskName);
    // const taskConfig = config[normalized];

    //console.log("Modal lookup:", {
    //   normalized,
    //   taskConfig,
    //   currentTask,
    // });

    if (taskConfig?.modalComponent) {
      setActiveModal(() => taskConfig.modalComponent);
      setShowModal(true);
    } else {
      console.warn("No modal found for:", normalized);
      setActiveModal(null);
      setShowModal(false);
    }
  }, [currentTask]);

  useTaskSocketUpdates({
    socketUrl: `ws://${config.TASK_DAS_WS}/ws/getData/websocket`,
    enabled: initialFetchDone.current,
    setTasks,
    selectedTask,
    taskName,
    UH_Id: session.userid,
  }); 

  const fetchTasks = async (StartIndex, PageSize) => {
    try {
      const payload = {
        UH_Id: session.userid,
        TaskTypeName: config.TaskTypeName,
        StartIndex,
        PageSize,
        SortDirection: "DESC",
      };

      const taskURL = `${config.TASK}/taskadapter/get_all_tasks`;
      const response = await fetch(taskURL, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(payload),
      });

      if (!response.ok)
        throw new Error(`Task fetch failed: ${response.status}`);
      const taskData = await response.json();
      const rawTasks = taskData?.cObjResponseData || [];
      return rawTasks;
    } catch (err) {
      console.error("Could not fetch tasks:", err);
      setError("Could not fetch tasks.");
    }
  };

  const fetchProgress = async (inputTask) => {
  try {

    if(!inputTask.contextKey || !inputTask.rawTitle) return 0;
    const res = await fetch(
      `${config.TASK}/task_adapter/get_all_task_outputs_ext?tr_context_key=${inputTask.contextKey}`
    );

    if (!res.ok) return 0;

    const data = await res.json();
    const subTasks = data?.Data || [];

    const taskChainUrl =
          `${config.TASK}/taskadapter/task_ui_config_taskchain` +
          `?pstr_usecase_profile_name=${encodeURIComponent(inputTask.rawTitle)}`;
        console.log("lStrUsecaseProfileName", inputTask.rawTitle);
    const response_taskchain = await fetch(taskChainUrl);
    const data_taskchain = await response_taskchain.json();
        const subTasks_taskchain = data_taskchain?.content || [];

        const total = subTasks_taskchain.length * 2;

    const completed = subTasks.filter(
      (item) => item?.Status?.toLowerCase() === "completed"
    ).length;

    const toCheck = subTasks.length - completed
    const finalCompletedSteps = (completed * 2 ) + toCheck
    const percentage = total > 0 ? Math.round((finalCompletedSteps / total) * 100) : 0;
    (console.log('208',percentage,inputTask.rawTitle))
    return percentage
  } catch {
    return 0;
  }
};
  

  useEffect(() => {
    fetchTasks(currentPage, entriesPerPage).then((rawTasks) => {
        console.log('123ert',rawTasks)
      const transformedTasks = rawTasks.map((item, index) => ({
        id: item.T_Id?.toString() || String(index + 1),
        taskName: item.task_name?.split("@@")[0] || "Untitled Task",
        // fileName: item.T_Object_Source_File_Name || "Unknown File",
        fileName: item.T_Object_Source_File_Name
          ? item.T_Usecase_Code === "FileManager" &&
            item.T_Object_Source_File_Name.includes("-")
            ? item.T_Object_Source_File_Name.substring(
                item.T_Object_Source_File_Name.indexOf("-") + 1,
              )
            : item.T_Object_Source_File_Name
          : "Unknown File",
        startTime: formatDateToLocal(item.T_Request_Received_Timestamp),
        endTime: formatDateToLocal(item.T_Output_Received_Timestamp),
        role: "User",
        questions: "0",
        status: item.task_status,
        contextKey: item.T_Context_Key,
            rawTitle:item.T_Usecase_Code,
        issueTrackerIcon: item?.last_sub_task == "IssueTracker",
        sopExtractsIcon: item?.last_sub_task == "Role_Extract",
        documentUUID:
          item.metadata?.TaskMetaData?.DocumentUUID?.[0] ??
          item.metadata?.TaskMetaData?.Data_Object_UUID,
      }));
      setTasks(transformedTasks);
      initialFetchDone.current = true;
      setLoading(false);
    });

    const handleTaskAdded = (event) => {
      const newTask = event.detail;
      const formattedTask = {
        ...newTask,
        startTime: formatDateToLocal(newTask.startTime),
      };
      setTasks((prevTasks) => {
        // if (prevTasks.some((t) => t.taskName === newTask.taskName))
        //   return prevTasks;
        return [formattedTask, ...prevTasks];
      });
    };

    window.addEventListener("taskAdded", handleTaskAdded);

    const handleTasksRefreshed = (event) => {
      const rawTasks = event.detail;
      const formatted = rawTasks.map((item, index) => ({
        id: item.T_Id?.toString() || String(index + 1),
        taskName: item.task_name?.split("@@")[0] || "Untitled Task",
        fileName: item.T_Object_Source_File_Name || "Unknown File",
        startTime: formatDateToLocal(item.T_Request_Received_Timestamp),
        endTime: formatDateToLocal(item.T_Output_Received_Timestamp),
        role: "User",
        questions: "0",
        status: item.task_status,
        contextKey: item.T_Context_Key,
        documentUUID:
          item.documentUUID ||
          item.metadata?.TaskMetaData?.DocumentUUID[0] ||
          item.metadata?.TaskMetaData?.Data_Object_UUID,
      }));

      setTasks(formatted);
    };

    window.addEventListener("tasksRefreshed", handleTasksRefreshed);

    return () => {
      window.removeEventListener("taskAdded", handleTaskAdded);
      window.removeEventListener("tasksRefreshed", handleTasksRefreshed);
    };
  }, []);

  const handleFilterChange = (filtered) => {
    if (!Array.isArray(filtered)) return;
    setFilteredTaskIds(filtered);
    setCurrentPage(1);
  };

  const handleEntriesChange = (e) => {
    setEntriesPerPage(Number(e.target.value));
    setCurrentPage(1);
  };

  useEffect(() => {
    const term = (searchTerm || "").trim().toLowerCase();
    let result = Array.isArray(tasks) ? [...tasks] : [];
    if (Array.isArray(filteredTaskIds) && filteredTaskIds?.length > 0) {
      const idSet = new Set(filteredTaskIds.map((id) => id?.toString()));
      result = result.filter((t) => idSet.has(t.id?.toString()));
    }

    // const resultWithProgress = []
    // result.forEach(async (t)=>{ 
    // const taskProgress = await fetchProgress(t)
    // console.log("taskProgress",taskProgress)
    // resultWithProgress.push({...t,progress:taskProgress})
    
    // })
    // console.log("resultWithProgress",resultWithProgress)
    // resultWithProgress.sort((a, b) => {
    //   const dateA = new Date(a.startTime);
    //   const dateB = new Date(b.startTime);
    //   if (isNaN(dateA) || isNaN(dateB)) {
    //     return (b.startTime || "")
    //       .toString()
    //       .localeCompare((a.startTime || "").toString());
    //   }
    //   return dateB - dateA;
    // });

    // setDisplayedTasks(resultWithProgress);
    let resultWithProgress = []
    const sortedResults = result.sort((a, b) => {
  const dateA = new Date(a.startTime);
  const dateB = new Date(b.startTime);

  if (isNaN(dateA) || isNaN(dateB)) {
    return (b.startTime || "")
      .toString()
      .localeCompare((a.startTime || "").toString());
  }

  return dateB - dateA;
})
console.log("sortedResults======>",sortedResults)
    Promise.all(
  sortedResults.map(async (t) => {
    const taskProgress = await fetchProgress(t);
    return { ...t, progress: taskProgress };
  })
).then(uT => {
const sortedTasks = uT.sort((a, b) => {
  const dateA = new Date(a.startTime);
  const dateB = new Date(b.startTime);

  if (isNaN(dateA) || isNaN(dateB)) {
    return (b.startTime || "")
      .toString()
      .localeCompare((a.startTime || "").toString());
  }

  return dateB - dateA;
});

setDisplayedTasks(sortedTasks);
}

)

console.log("resultWithProgress", resultWithProgress);


  }, [tasks, searchTerm, filteredTaskIds]);

  const totalPages = Math.max(
    1,
    Math.ceil(displayedTasks.length / entriesPerPage),
  );
  useEffect(() => {
    if (currentPage > totalPages) {
      setCurrentPage(totalPages);
    }
  }, [currentPage, totalPages]);

  useEffect(() => {
    const handleClickOutside = (event) => {
      if (
        openDownloadKey &&
        downloadDropdownRef.current &&
        !downloadDropdownRef.current.contains(event.target)
      ) {
        setOpenDownloadKey(null);
      }
    };

    document.addEventListener("mousedown", handleClickOutside);

    return () => {
      document.removeEventListener("mousedown", handleClickOutside);
    };
  }, [openDownloadKey]);

  const startIndex = (currentPage - 1) * entriesPerPage;
  const currentTasks = displayedTasks.slice(
    startIndex,
    startIndex + entriesPerPage,
  );

  const handleDeleteClick = (task) => {
    //console.log(task);
    setTaskToDelete(task);
    setIsDeleteModalOpen(true);
  };

  const handleCloseDeleteModal = () => {
    setIsDeleteModalOpen(false);
    setTaskToDelete(null);
  };

  const handleConfirmDelete = async () => {
    if (!taskToDelete) return;
    try {
      const response = await fetch(
        `${config.TASK_DAS}/delete/task/${taskToDelete.contextKey}`,
        {
          method: "DELETE",
          headers: {
            "Content-Type": "application/json",
          },
        },
      );
      //console.log("Delete task api", response);
      if (!response.ok) {
        let errorMessage = `HTTP ${response.status}`;
        try {
          const errorData = await response.json();
          errorMessage = errorData.error || errorData.message || errorMessage;
        } catch (parseError) {
          message.error("Something went wrong!");
        }
        throw new Error(errorMessage);
      } else message.success("Task deleted successfully");

      deleteTaskByContextKey(taskToDelete.contextKey);
    } catch (err) {
      message.error(`Something went wrong!`);
    } finally {
      handleCloseDeleteModal();
    }
  };

  const getStatusClassName = (status) => {
    switch (status) {
      case config.taskStatus.inProgress:
        return styles.statusProcessing;
      case config.taskStatus.completed:
        return styles.statusCompleted;
      case config.taskStatus.failed:
        return styles.statusFailed;
      default:
        return "";
    }
  };

  const generateOptions = () => {
    return config.entryPerPage.map((i) => (
      <option key={i} value={i}>
        {i}
      </option>
    ));
  };

  const handleDownload = async (record) => {
    const contextKey = record.rootContextKey || record.contextKey;

    setOpenDownloadKey(contextKey);
    const outputFiles = await fetchTaskOutputFiles(contextKey);

    if (!outputFiles || !outputFiles.length) {
      console.warn("No output files found");
      return;
    }

    setLoadingDownloads(false);
    setDownloadFiles(outputFiles);
    setTasks((prevTasks) =>
      prevTasks.map((t) => {
        if (t.rootContextKey === contextKey || t.contextKey === contextKey) {
          //console.log("found for download", t);
          return {
            ...t,
            output: outputFiles,
          };
        } else return t;
      }),
    );
  };

  const columns = [
    {
      title: "Tool",
      dataIndex: "taskName",
      key: "taskName",
      width: 80,
      align: "center",
      className: styles.tableColumnTitle,
      render: (text, record) => (
        <div
          className={`${styles.tableText} ${styles.ellipsisText} ${getStatusClassName(record.status)}`}
        >
          <Tooltip title={text} placement="topLeft">{text}</Tooltip>
        </div>
      ),
    },
    {
      title: "Document",
      dataIndex: "fileName",
      key: "fileName",
      width: 120,
      align: "center",
      className: styles.tableColumnTitle,
      render: (text, record) => (
        <div
          className={`${styles.ellipsisText} ${getStatusClassName(record.status)}`}
        >
          <Tooltip title={text}>{text}</Tooltip>
        </div>
      ),
    },
    {
      title: "Start",
      dataIndex: "startTime",
      key: "startTime",
      align: "center",
      width: 100,
      className: styles.tableColumnTitle,
      render: (text, record) => (
        <div
          className={`${styles.tableText} ${styles.ellipsisText} ${getStatusClassName(record.status)}`}
        >
          {text}
        </div>
      ),
    },
    {
      title: "Progress",
      dataIndex: "progress",
      key: "progress",
      align: "center",
      width: 120,
      render: (progress) => (
        <div className={styles.progressWrapper}>
          <div className={styles.progressBar}>
            <div
              className={styles.progressFill}
              style={{ width: `${progress}%` }}
            />
          </div>
          <span>{progress != 0 ? `${progress}%` : ``}</span>
        </div>
      ),
    },
    {
      title: "Action",
      key: "actions",
      align: "center",
      width: 80,
      className: styles.tableColumnTitle,
      render: (_, record) => {
        const statusClass = getStatusClassName(record.status);
        return (
          <Space
            size="small"
            align="start"
            style={{
              display: "flex",
              justifyContent: "flex-start",
              flexWrap: "wrap",
            }}
          >
            <Tooltip title="Delete the task">
              <FaTrashAlt
                className={`${styles.actionIcon} ${styles.deleteIcon}`}
                style={{ cursor: "pointer" }}
                onClick={() => handleDeleteClick(record)}
              />
            </Tooltip>
            {record.status === config.taskStatus.completed && (
              <div
                className={styles.downloadDropdownWrapper}
                ref={
                  openDownloadKey ===
                  (record.rootContextKey || record.contextKey)
                    ? downloadDropdownRef
                    : null
                }
              >
                <Tooltip title="Download task output">
                  <FaDownload
                    className={`${styles.actionIcon} ${styles.downloadIcon}`}
                    style={{ cursor: "pointer" }}
                    onClick={() => handleDownload(record)}
                  />
                </Tooltip>

                {openDownloadKey ===
                  (record.rootContextKey || record.contextKey) && (
                  <div className={styles.downloadDropdown}>
                    <ul>
                      {loadingDownloads && (
                        <li className={styles.dropdownLoading}>Loading...</li>
                      )}

                      {!loadingDownloads && downloadFiles.length === 0 && (
                        <li className={styles.dropdownEmpty}>
                          No files available
                        </li>
                      )}

                      {!loadingDownloads &&
                        downloadFiles.map((item, index) => (
                          <li
                            key={index}
                            onClick={() => {
                              downloadSingleFile(item);
                            }}
                          >
                            <FaFileAlt />
                            <span style={{ marginLeft: 8 }}>
                              {item.Output_name || item.File_name}
                            </span>
                          </li>
                        ))}
                    </ul>
                  </div>
                )}
              </div>
            )}
            {Boolean(record.issueTrackerIcon) &&
              /processing|in[_ ]?progress|inprogress/i.test(
                record.status || "",
              ) && (
                <Tooltip title="Issue Tracker">
                  <FaTable
                    className={`${styles.actionIcon} ${styles.uploadIcon}`}
                    style={{ cursor: "pointer" }}
                    onClick={() => opentIssueTracker(record)}
                  />
                </Tooltip>
              )}

            {Boolean(record.sopExtractsIcon) &&
              /in\s?progress/i.test(record.status || "") && (
                <Tooltip title="AI-Identified Roles and Responsibilites">
                  <FaTable
                    className={`${styles.actionIcon} ${styles.uploadIcon}`}
                    style={{ cursor: "pointer" }}
                    onClick={() => openRolesandResponsibilitesExtracts(record)}
                  />
                </Tooltip>
              )}
          </Space>
        );
      },
    },
  ];

  const locale = {
    emptyText: error
      ? error
      : tasks.length === 0
        ? loading
          ? "Fetching Tasks"
          : ""
        : config.noTaskFound,
  };

  return (
    <div className={styles.taskTableContainer}>
      <div className={styles.tableHeader}>
        <div className={styles.entriesDropdown}>
          <span>Show</span>
          <select value={entriesPerPage} onChange={handleEntriesChange}>
            {generateOptions()}
          </select>
          <span>entries</span>
        </div>
        <div className={styles.entriesDropdown}>
          <SearchBox
            tasks={tasks}
            onSubmit={(ids) => handleFilterChange(ids)}
            onResetPage={() => setCurrentPage(1)}
            placeholder="Search file..."
            maxSuggestions={5}
          />
          <div className={styles.filter}>
            <span>Filter</span>
            <FaFilter
              className={styles.filterIcon}
              onClick={() => setIsFilterOpen(true)}
            />
          </div>
        </div>
      </div>
      <div className={styles.tableScrollWrapper}>
        <ConfigProvider
          theme={{
            components: {
              Table: {
                cellPaddingBlockSM: 13,
                cellPaddingInlineSM: 16,
              },
            },
          }}
        >
          <Table
            columns={columns}
            dataSource={[
              ...new Map(
                displayedTasks.map((item) => [item.contextKey, item]),
              ).values(),
            ]}
            rowKey="id"
            loading={loading}
            rowClassName={() => styles.taskTableRow}
            pagination={{
              current: currentPage,
              pageSize: entriesPerPage,
              showSizeChanger: false,
              total: displayedTasks.length,
              onChange: (page, pageSize) => {
                setCurrentPage(page);
                setEntriesPerPage(pageSize);
              },
              showTotal: (total, range) =>
                `${range[0]}-${range[1]} of ${total}`,
            }}
            locale={{
              emptyText: loading ? "" : "No tasks found",
            }}
            size="small"
            bordered={false}
            scroll={{ y: 264, x: "100%", width: "none" }}
            sticky={{ offsetHeader: 0 }}
            className={styles.customAntTable}
          />
        </ConfigProvider>
      </div>
      {showModal && ActiveModal && (
        <ActiveModal
          isOpen={showModal}
          selectedTask={currentTask?.function_name}
          onClose={() => {
            setShowModal(false);
            dispatch(setCurrentTask(null));
          }}
          onSubmit={handleFormSubmit}
        />
      )}

      <DeleteModal
        isOpen={isDeleteModalOpen}
        onClose={handleCloseDeleteModal}
        onConfirm={handleConfirmDelete}
        taskName={taskToDelete ? taskToDelete.taskName : ""}
      />
      <FilterByDateModal
        isOpen={isFilterOpen}
        onClose={() => setIsFilterOpen(false)}
        tasks={tasks}
        onApply={(result) => handleFilterChange(result)}
      />

      <Modal
        open={isSOPExtractsOpen}
        onCancel={() => setIsSOPExtractsOpen(false)}
        footer={null}
        width="90vw"
        style={{ maxWidth: "1100px" }}
        className={`${styles.sopHilModal} ${styles.sopHilOuterModal}`}
        centered
        destroyOnHidden
        bodyStyle={{
          padding: 0,
          background: "#212121",
          borderRadius: "10px",
        }}
      >
        <SOPExtractsHIL
          record={sopRecord} // optional, future use
          onClose={() => setIsSOPExtractsOpen(false)}
          allRoleDuties={allRoleDuties}
          setRoleDuties={setRoleDuties}
          currentTaskChildContextKey={currentTaskChildContextKey}
          currentTaskRoleData={currentTaskRoleData}
          setTasks={setTasks}
        />
      </Modal>
    </div>
  );
};

export default TaskTable;
