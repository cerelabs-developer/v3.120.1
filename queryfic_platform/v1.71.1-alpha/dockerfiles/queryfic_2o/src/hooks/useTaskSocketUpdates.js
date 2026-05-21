import { useEffect } from "react";
import config from "../data/config";
import { formatDateToLocal } from "../utils/helper";

const resolveTaskKey = (t) =>
  t?.rootContextKey || t?.newContextKey || t?.contextKey;
const getCleanFileName = (fileName, usecaseCode) => {
  if (!fileName) return "";

  // ONLY clean FileManager cases
  if (usecaseCode === "FileManager" && fileName.includes("-")) {
    return fileName.substring(fileName.indexOf("-") + 1);
  }

  return fileName;
};
export const useTaskSocketUpdates = ({
  socketUrl,
  enabled,
  setTasks,
  selectedTask,
  taskName,
  UH_Id,
}) => {
  // console.log("socketurl", socketUrl, enabled,
  useEffect(() => {
    if (!enabled || !socketUrl) return;

    const ws = new WebSocket(socketUrl);

    ws.onmessage = async (event) => {
      try {
        const msg = JSON.parse(event.data);
        if (msg?.message === "Connected to WebSocket") return;
        console.log("checking msg", msg);

        // for updating table after the task is deleted
        if (msg?.operation === "DELETE" && msg?.table === "Task") {
          console.log("inside 1 if", msg);
          const oldData = msg.old_data;

          const contextKey =
            oldData?.T_Root_Tr_Context_Key ||
            (oldData?.T_Context_Key
              ? oldData.T_Context_Key.split("@@")[0]
              : null);

          if (!contextKey) return;

          setTasks((prev) =>
            prev.filter(
              (t) =>
                t.contextKey !== contextKey && t.rootContextKey !== contextKey,
            ),
          );

          return;
        }

        const newData = msg?.new_data;
        if (!newData) return;
        /* Ignore tasks from other apps */
        if (newData?.TT_Id !== 1) return;
        /* Role Extract completed → hide icon in all tabs */
        if (
          msg?.operation === "UPDATE" &&
          msg?.table === "Task" &&
          newData?.T_Usecase_Code === "Role_Extract" &&
          newData?.T_Output_Received_Timestamp
        ) {
          const rootKey =
            newData?.T_Root_Tr_Context_Key ||
            newData?.T_Context_Key?.split("@@")[0];

          if (!rootKey) return;

          setTasks((prev) =>
            prev.map((t) =>
              resolveTaskKey(t) === rootKey
                ? {
                    ...t,
                    sopExtractsIcon: false,
                    isManuallyClosed: true,
                  }
                : t,
            ),
          );

          return;
        }

        // console.log("new data check ", newData);
        // console.log("SOCKET USER CHECK 👉", {
        //   socketValue: newData.UH_Id,
        //   hookValue: UH_Id,
        //   socketType: typeof newData.UH_Id,
        //   hookType: typeof UH_Id,
        // });
        if (newData.UH_Id !== UH_Id) return;
        // console.log("SOCKET MESSAGE", msg);

        const contextKey = newData.T_Root_Tr_Context_Key;
        const parentContextKey = newData.T_Context_Key;
        const resolvedContextKey =
          contextKey ||
          (parentContextKey ? parentContextKey.split("@@")[0] : null);

        if (!resolvedContextKey) return;

        const usecaseCode = newData.T_Usecase_Code;
        // const cFileName = newData.T_Object_Source_File_Name;

        const rawFileName = newData.T_Object_Source_File_Name;
        const cFileName = getCleanFileName(rawFileName, usecaseCode);

        const metadata =
          typeof newData.T_Metadata === "string"
            ? JSON.parse(newData.T_Metadata)
            : newData.T_Metadata || {};

        const documentUUID = Array.isArray(metadata?.DocumentUUID)
          ? metadata.DocumentUUID[0]
          : metadata?.DocumentUUID || null;
        console.log("mwrkjdf98df", newData);
        const rawTitle = metadata?.Document_Title || "";
        console.log("metadata: ",metadata)
        console.log("131 rawtitle: ",rawTitle)
        let lStrUsecaseProfileName = rawTitle
          .toLowerCase()
          .replace(/\b\w/g, (c) => c.toUpperCase())
          .replace(/\s+/g, "_");

        /* ---------------- Task Chaining Api ---------------- */
        console.log("lStrUsecaseProfileName==initially",'Sop_Extracts'==lStrUsecaseProfileName)
// if(lStrUsecaseProfileName == 'Sop_Extracts'){
//   lStrUsecaseProfileName = 'Responsibility_Extracts'
// }
// console.log('=====================================>',lStrUsecaseProfileName)
// if(lStrUsecaseProfileName == 'Sop_Guidelines_Check'){
//   lStrUsecaseProfileName = 'SOP_Guideline_Check'
// }

        // console.log("137 lStrUsecaseProfileName",lStrUsecaseProfileName)
        // const taskChainUrl =
        //   `${config.TASK}/taskadapter/task_ui_config_taskchain` +
        //   `?pstr_usecase_profile_name=${encodeURIComponent(lStrUsecaseProfileName)}`;

        // const response_taskchain = await fetch(taskChainUrl);
        // console.log(response_taskchain, "Response_taskchain");
        // if (!response_taskchain.ok) return;

        // const data_taskchain = await response_taskchain.json();
        // console.log("147 response_taskchain",data_taskchain)
        // const subTasks_taskchain = data_taskchain?.content || [];

        // const total = subTasks_taskchain.length;

        /* ---------------- Task Status ---------------- */

        const taskOutputUrl = `${config.TASK}/task_adapter/get_all_task_outputs_ext?tr_context_key=${resolvedContextKey}`;
        const response = await fetch(taskOutputUrl);
        if (!response.ok) return;


        const data = await response.json();
        console.log("checking dataaa", data);
        lStrUsecaseProfileName = data.Function_Name
        // const subTasks = data?.Data || [];
        // console.log("Subtasks", subTasks);

        // const completed = subTasks.filter(
        //   (item) => item?.Status?.toLowerCase() === "completed",
        // ).length;

        // const progress = total > 0 ? Math.round((completed / total) * 100) : 0;

        // console.log("Progress:", progress);



        // const newStatus = data?.TaskStatus || "InProgress";
        let newStatus = data?.TaskStatus || "InProgress";

        const isChainCompleted = data?.Is_Chaining_Completed === true;

        if (Array.isArray(data?.Data) && data.Data.length > 0) {
          const allCompleted = data.Data.every(
            (item) => item?.Status?.toLowerCase() === "completed",
          );

          // Only mark completed if chain is finished AND all steps completed
          if (allCompleted && isChainCompleted) {
            newStatus = "Completed";
          }
        }

        /* ---------------- UI Config ---------------- */

        const useCaseUrl =
          `${config.TASK}/taskadapter/task_ui_config` +
          `?pstr_usecase_profile_name=${lStrUsecaseProfileName}` +
          `&pstr_usecase_code=${usecaseCode}`;
        console.log("lStrUsecaseProfileName", lStrUsecaseProfileName);

        const responseUseCase = await fetch(useCaseUrl, {
          method: "GET",
          headers: { "Content-Type": "application/json" },
        });

        const useCaseData = await responseUseCase.json();

        const hasUploadIcon =
          Array.isArray(useCaseData?.content) &&
          useCaseData.content.some((item) => {
            const work = item?.TaskWork?.toLowerCase?.() || "";
            const type = item?.TaskType?.toLowerCase?.() || "";
            return work.includes("upload") && type === "ui";
          });

        const issueTrackerIcon =
          Array.isArray(useCaseData?.content) &&
          useCaseData.content.some((item) => {
            const work = item?.TaskWork?.toLowerCase?.() || "";
            const type = item?.TaskType?.toLowerCase?.() || "";
            return work.includes("issuetracker") && type === "ui";
          });

        const sopExtractsIcon =
          Array.isArray(useCaseData?.content) &&
          useCaseData.content.some((item) => {
            const work = item?.TaskWork?.toLowerCase?.() || "";
            const type = item?.TaskType?.toLowerCase?.() || "";
            console.log("current-usecase--->", work);
            return work.includes("role_extract") && type === "ui";
          });

        // const isRoleExtractTask = newData.T_Usecase_Code === "Role_Extract";

        /* ---------------- State Update ---------------- */
        
        setTasks((prevTasks) => {
          const existingIndex = prevTasks.findIndex((t) => {
            if (
              t.contextKey === resolvedContextKey ||
              t.newContextKey === contextKey ||
              t.rootContextKey === contextKey
            ) {
              console.log(t, resolvedContextKey, contextKey);
              return true;
            } else return false;
          });
          if (existingIndex !== -1) {
            return prevTasks.map((t, idx) =>
              idx === existingIndex
                ? {
                    ...t,
                    status: newStatus,

                    // hasUploadIcon,
                    // issueTrackerIcon,
                    hasUploadIcon: t.hasUploadIcon || hasUploadIcon,
              rawTitle:lStrUsecaseProfileName,

                    issueTrackerIcon: t.issueTrackerIcon || issueTrackerIcon,
                    // sopExtractsIcon:
                    //   !t.isManuallyClosed &&
                    //   isRoleExtractTask &&
                    //   /in\s?progress/i.test(newStatus),
                    sopExtractsIcon: sopExtractsIcon,
                    // t.sopExtractsIcon ||
                    // (!t.isManuallyClosed &&
                    //   sopExtractsIcon &&
                    //   /in\s?progress/i.test(newStatus)),
                    fileName: t.fileName || cFileName,
                    // documentUUID,
                    documentUUID: t.documentUUID || documentUUID,
                    endTime: /completed|failed/i.test(newStatus)
                      ? formatDateToLocal(new Date())
                      : "-", // reset on retry
                  }
                : t,
            );
          }

          return [
            ...prevTasks,
            {
              id: Date.now().toString(),
              rawTitle:lStrUsecaseProfileName,
              progress:0,
              taskName:
                taskName ||
                selectedTask ||
                newData.T_Usecase_Code.replace("_", " "),
              fileName: cFileName,
              startTime: formatDateToLocal(new Date()),
              endTime: "-",
              role: "User",
              questions: "0",
              status: "InProgress",
              contextKey: resolvedContextKey,
              rootContextKey: contextKey || resolvedContextKey,
              newContextKey: contextKey || resolvedContextKey,
              hasUploadIcon,
              issueTrackerIcon,
              sopExtractsIcon:
                sopExtractsIcon && /in\s?progress/i.test(newStatus),
              documentUUID,
            },
          ];
        });
      } catch (err) {
        console.error("Error handling WebSocket message:", err);
      }
    };

    return () => ws.close();
  }, [socketUrl, enabled, setTasks, formatDateToLocal, selectedTask, taskName]);
};
