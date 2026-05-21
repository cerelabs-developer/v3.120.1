import { useEffect } from "react";
import config from "../data/config";
import { formatDateToLocal } from "../utils/helper";

const resolveTaskKey = (t) =>
  t?.rootContextKey || t?.newContextKey || t?.contextKey;

export const useChatSocketUpdates = ({
  socketUrl,
  enabled,
  taskName,
  UH_Id
}) => {
  console.log("socketurl", socketUrl, enabled,
    taskName,
    UH_Id);
  useEffect(() => {
    if (!enabled || !socketUrl) return;



    const ws = new WebSocket(socketUrl);

    ws.onmessage = async (event) => {
      try {
        const msg = JSON.parse(event.data);
        if (msg?.message === "Connected to WebSocket") return;
        console.log("checking msg", msg);

        const newData = msg?.new_data;
        if (!newData) return;
        console.log("new data check ", newData);
        console.log("SOCKET USER CHECK", {
          socketValue: newData.UH_Id,
          hookValue: UH_Id,
          socketType: typeof newData.UH_Id,
          hookType: typeof UH_Id,
        });
        if (newData.UH_Id !== UH_Id) return;
        console.log("SOCKET MESSAGE", msg);

        const contextKey = newData.T_Root_Tr_Context_Key;
        const parentContextKey = newData.T_Context_Key;
        const resolvedContextKey =
          contextKey ||
          (parentContextKey ? parentContextKey.split("@@")[0] : null);

        if (!resolvedContextKey) return;

        const usecaseCode = newData.T_Usecase_Code;
        const cFileName = newData.T_Object_Source_File_Name;

        const metadata =
          typeof newData.T_Metadata === "string"
            ? JSON.parse(newData.T_Metadata)
            : (newData.T_Metadata || {});

        const documentUUID = Array.isArray(metadata?.DocumentUUID)
          ? metadata.DocumentUUID[0]
          : metadata?.DocumentUUID || null;
        console.log('mwrkjdf98df', metadata)
        const rawTitle = metadata?.Document_Title || "";
        const lStrUsecaseProfileName = rawTitle
          .toLowerCase()
          .replace(/\b\w/g, (c) => c.toUpperCase())
          .replace(/\s+/g, "_");

        /* ---------------- Task Status ---------------- */

        const taskOutputUrl = `${config.TASK}/task_adapter/get_all_task_outputs_ext?tr_context_key=${resolvedContextKey}`;
        const response = await fetch(taskOutputUrl);
        if (!response.ok) return;

        const data = await response.json();
        console.log("checking dataaa", data)
        const newStatus = data?.TaskStatus || "InProgress";

        /* ---------------- UI Config ---------------- */

        const useCaseUrl =
          `${config.TASK}/taskadapter/task_ui_config` +
          `?pstr_usecase_profile_name=${lStrUsecaseProfileName}` +
          `&pstr_usecase_code=${usecaseCode}`;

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

          console.log("Chat websocket hasuploadIcon == ",hasUploadIcon)
      } catch (err) {
        console.error("Error handling WebSocket message:", err);
      }
    };

    return () => ws.close();
  }, [socketUrl, enabled, setTasks, formatDateToLocal, taskName]);
};
