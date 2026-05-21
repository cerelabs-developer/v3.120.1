import { useEffect, useState } from "react";
import { Button, List, Dropdown, message, Input, Tooltip } from "antd";
import {
  PlusOutlined,
  SearchOutlined,
  MoreOutlined,
  EditOutlined,
  ExportOutlined,
  DeleteOutlined,
  DownOutlined,
  RightOutlined,
} from "@ant-design/icons";
import { useDispatch, useSelector } from "react-redux";
import {
  deleteChat,
  getChatLogPdf,
  getSingleChatThunk,
  loadChats,
  renameChat,
  setCurrentChat,
} from "../../store/chatSlice";
import { toggleSidebar } from "../../store/uiSlice";
import { useRef } from "react";
import { setMobileDrawer } from "../../store/uiSlice";
import styles from "./SideBar.module.css";
import { useNavigate } from "react-router-dom";
import { openPdfFromBase64 } from "../../utils/helper";
import ConfirmDelete from "../ConfirmDelete/ConfirmDelete";
import config from "../../data/config";
import { normalizeTaskName } from "../../utils/helper";
import * as FaIcons from "react-icons/fa";

import { setCurrentTask, setTaskDetails } from "../../store/taskSlice";
import { FiSidebar } from "react-icons/fi";

export default function SideBar({
  onSearchChat,
  onRenameChat,
  toggleShowSource,
  collapsed,
  isMobile,
}) {
  const navigate = useNavigate();
  const dispatch = useDispatch();

  const getChatLoading = useSelector((state) => state.chat.getChatLoading);
  const chats = useSelector((state) => state.chat.chats || []);
  console.log(chats, "chats");
  const currentChatId = useSelector((state) => state.chat.currentChatId);

  const sortChat = useSelector((state) => state.chat.sortOrder || "desc");
  const messagesByChat = useSelector((state) => state.chat.messages);
  const [isChatListOpen, setIsChatListOpen] = useState(true);
  const [editingChatId, setEditingChatId] = useState(null);
  const [editingName, setEditingName] = useState("");
  const session = useSelector((state) => state.session.user);
  const [openMenuId, setOpenMenuId] = useState(null);
  const renameInputRef = useRef(null);
  const currentApp = useSelector((state) => state.chat.currentApp);
  const taskDetails = useSelector((state) => state.task.task_details);
  const [taskLoading, setTaskLoading] = useState(true);

  const chatListRef = useRef(null);
  const chatRefs = useRef({});

  useEffect(() => {
    const selected = chatRefs.current[currentChatId];
    const container = chatListRef.current;

    if (selected && container) {
      const top = selected.offsetTop;

      container.scrollTo({
        top: top,
        behavior: "smooth",
      });
    }
  }, [currentChatId]);

  const renderTaskList = () => {
    return (
      <div
        className={`${styles.sidebarTasklist} ${
          taskLoading ? styles.taskLoadingBackground : ""
        }`}
      >
        {taskLoading ? null : (
          <List
            dataSource={taskDetails}
            locale={{
              emptyText: (
                <div className={styles.noTasksText}>No tasks available</div>
              ),
            }}
            renderItem={(task) => {
              let normalized = normalizeTaskName(
                task.title || task.function_name,
              );

              const taskAliasMap = {
                sopextracts: "responsibilityextracts",
              };

              if (taskAliasMap[normalized]) {
                normalized = taskAliasMap[normalized];
              }

              const taskConfig = config[normalized];

              const iconNode = taskConfig?.icon ? (
                <img
                  src={`/assets/client/${taskConfig.icon}`}
                  alt={task.title}
                  className={styles.taskIcon}
                />
              ) : (
                <FaIcons.FaCheckCircle className={styles.defaultTaskIcon} />
              );

              return (
                <div
                  className={styles.taskItem}
                  onClick={() => {
                    dispatch(setCurrentChat(null));
                    dispatch(setCurrentTask(task));
                  }}
                >
                  {/* ICON */}
                  {/* <div className={styles.taskIconWrapper}>{iconNode}</div> */}

                  {collapsed ? (
                    <Tooltip
                      title={task.title || task.function_name}
                      placement="right"
                      styles={{ body: { fontSize: "0.72rem" } }}
                    >
                      <div className={styles.taskIconWrapper}>{iconNode}</div>
                    </Tooltip>
                  ) : (
                    <div className={styles.taskIconWrapper}>{iconNode}</div>
                  )}
                  {/* TITLE */}
                  <div className={styles.chatContent}>
                    {!collapsed && (
                      <span className={styles.chatTitle}>
                        {task.title || task.function_name}
                      </span>
                    )}
                  </div>
                </div>
              );
            }}
          />
        )}
      </div>
    );
  };
  useEffect(() => {
    // console.log(currentApp,"sidebar 1")
    dispatch(
      loadChats({
        chatUrl: `${config.CHAT}/user_chats`,
        userId: session?.userid,
        AgentName: currentApp?.AgentName,
      }),
    );
  }, [session, currentApp]);
  // Hamburger menu
  const handleMenuClick = () => {
    if (isMobile) {
      dispatch(setMobileDrawer(true));
    } else {
      dispatch(toggleSidebar());
    }
  };
  useEffect(() => {
    if (currentApp?.App_Type !== "Agent") return;
    if (!session?.username && !session?.loginName) return;

    const fetchTasks = async () => {
      setTaskLoading(true);
      try {
        const username = session?.loginName || session?.username;
        // console.log("checking username", username);

        const requestURL = `${config.APPS}/get/user_tasks?username=${username}`;

        const res = await fetch(requestURL);
        const data = await res.json();

        const rawTasks = data?.cObjResponseData?.data || [];

        dispatch(setTaskDetails(rawTasks));
      } catch (err) {
        console.error("Task fetch failed", err);
      } finally {
        setTaskLoading(false);
      }
    };

    fetchTasks();
  }, [currentApp, session, dispatch]);

  const handleCreateChat = () => {
    dispatch(setCurrentChat(null));
    if (isMobile) dispatch(setMobileDrawer(false));
  };

  const handleSelectChat = (conversation_uuid) => {
    // dispatch(setCurrentChat(id));
    dispatch(
      getSingleChatThunk({
        chatUrl: `${config.CHAT}/read_row_using_conversation_uuid`,
        conversation_uuid: conversation_uuid,
      }),
    );

    if (isMobile) dispatch(setMobileDrawer(false));
    toggleShowSource(false);
  };
  const handleExportChat = (domEvent, chat) => {
    domEvent?.stopPropagation();

    dispatch(
      getChatLogPdf({
        chatLogPdfUrl: `${config.CHAT}/get_chat_log_pdf`,
        business_usecase: config?.chat.Business_UseCase_Code,
        uh_id: session?.userid,
        username: session?.username,
        filename: config?.companyName,
        is_completed: true,
        conversation_uuid: chat?.conversation_uuid,
      }),
    )
      .unwrap()
      .then((res) => {
        if (res?.cObjResponseData) {
          openPdfFromBase64(res.cObjResponseData);
        } else {
          throw new Error("PDF data not found");
        }
      })
      .catch(() => {
        message.error("PDF data not found");
      });
  };
  const SidebarSkeleton = () => {
    return (
      <div
        className={`${styles.sidebarRoot} ${
          collapsed ? styles.sidebarCollapsed : ""
        }`}
      >
        {Array.from({ length: 7 }).map((_, i) => (
          <div key={i} className={styles.sidebarItemSkeleton}>
            <div className={`${styles.skeletonText} ${styles.shimmer}`} />
          </div>
        ))}
      </div>
    );
  };
  const handleDeleteChat = (domEvent, chat) => {
    domEvent.stopPropagation();
    ConfirmDelete({
      title: "Delete chat?",
      content:
        "Are you sure you want to delete this chat? This action cannot be undone.",
      successMessage: "Chat deleted successfully",
      errorMessage: "Delete chat failed",
      onConfirm: async () => {
        await dispatch(
          deleteChat({
            deleteChatUrl: `${config.CHAT}/delete_conversation`,
            conversation_uuid: chat?.conversation_uuid,
          }),
        ).unwrap();
      },
    });
  };

  const chatMenu = (chat) => ({
    items: [
      {
        key: "rename",
        label: "Rename Chat",
        icon: <EditOutlined />,
        onClick: ({ domEvent }) => {
          domEvent.stopPropagation();
          // onRenameChat(chat);
          setEditingChatId(chat.conversation_uuid);
          setEditingName(chat.conversation_name);
        },
      },
      {
        key: "export",
        label: "Export Chat",
        icon: <ExportOutlined />,
        onClick: ({ domEvent }) => handleExportChat(domEvent, chat),
      },
      {
        key: "delete",
        // danger: true,
        label: "Delete Chat",
        className: "chat-delete-item",
        icon: <DeleteOutlined />,
        onClick: ({ domEvent }) => handleDeleteChat(domEvent, chat),
      },
    ],
  });

  useEffect(() => {
    if (editingChatId && renameInputRef.current?.input) {
      setTimeout(() => {
        renameInputRef.current.input.select();
      }, 0);
    }
  }, [editingChatId]);

  return (
    <div
      className={`${styles.sidebarRoot} ${
        collapsed ? styles.sidebarCollapsed : ""
      }`}
    >
      {/* LOGO + BURGER SECTION */}
      <div className={styles.sidebarHeader}>
        {/* LOGO SECTION */}
        <div className={styles.sidebarLogo}>
          {collapsed ? (
            <div className={styles.miniLogoWrapper}>
              <img
                src={config.companyLogoMini}
                alt="logo-mini"
                className={styles.miniLogo}
              />
              <Tooltip
                title={collapsed ? "Open sidebar" : "Close sidebar"}
                placement="right"
                styles={{ body: { fontSize: "0.72rem" } }}
              >
                <Button
                  type="text"
                  icon={<FiSidebar />}
                  onClick={handleMenuClick}
                  className={styles.menuOutlined}
                />
              </Tooltip>
            </div>
          ) : (
            <div className={styles.sidebarIconAndMenu}>
              <div className={styles.sidebarIcon}>
                {" "}
                <img
                  src={config.companyLogo}
                  alt={config.companyName || "logo"}
                  className={styles.fullLogo}
                  onClick={() => navigate("/home")}
                />
              </div>
              <Tooltip
                title={collapsed ? "Open sidebar" : "Close sidebar"}
                placement="bottom"
                styles={{ body: { fontSize: "0.72rem" } }}
              >
                <Button
                  type="text"
                  icon={<FiSidebar />}
                  onClick={handleMenuClick}
                  className={styles.menuOutlined}
                />
              </Tooltip>
            </div>
          )}
        </div>
      </div>

      {/* ACTION BUTTONS */}
      {currentApp?.App_Type === "Chatbot" && (
        <div className={styles.sidebarActions}>
          <Tooltip
            title={collapsed ? "New chat" : null}
            placement="right"
            styles={{ body: { fontSize: "0.72rem" } }}
          >
            <Button
              icon={<PlusOutlined />}
              type="text"
              block
              className={styles.sidebarBtn}
              onClick={handleCreateChat}
            >
              {!collapsed && "New chat"}
            </Button>
          </Tooltip>
          <Tooltip
            title={collapsed ? "Search chats" : null}
            placement="right"
            styles={{ body: { fontSize: "0.72rem" } }}
          >
            <Button
              icon={<SearchOutlined />}
              type="text"
              block
              className={styles.sidebarBtn}
              onClick={() => onSearchChat()}
            >
              {!collapsed && "Search chats"}
            </Button>
          </Tooltip>
        </div>
      )}

      {/* CHAT LIST HEADER */}
      {currentApp?.App_Type === "Chatbot" && (
        <div
          className={`${styles.sidebarSubtitle} ${styles.dropdownHeader}`}
          onClick={() => setIsChatListOpen((prev) => !prev)}
        >
          {!collapsed && <span className={styles.yourChat}>Your chats</span>}

          {!collapsed && (
            <div className={styles.yourChatIcon}>
              {isChatListOpen ? <DownOutlined /> : <RightOutlined />}
            </div>
          )}
        </div>
      )}

      {/* CHAT LIST */}

      {currentApp?.App_Type === "Chatbot" && isChatListOpen && (
        <div ref={chatListRef} className={styles.sidebarChats}>
          {getChatLoading ? (
            <SidebarSkeleton />
          ) : (
            <List
              dataSource={chats}
              locale={{
                emptyText: <div className={styles.noChatsText}>No chats</div>,
              }}
              renderItem={(chat) => (
                <div
                  ref={(el) => (chatRefs.current[chat.conversation_uuid] = el)}
                  className={`${styles.chatItem} 
              ${
                currentChatId === chat.conversation_uuid ||
                editingChatId === chat.conversation_uuid
                  ? styles.chatItemActive
                  : ""
              }
              ${
                openMenuId === chat.conversation_uuid
                  ? styles.chatItemMenuOpen
                  : ""
              }
            `}
                  onClick={(e) => {
                    e.stopPropagation();
                    if (!collapsed) handleSelectChat(chat?.conversation_uuid);
                  }}
                >
                  <div className={styles.chatContent}>
                    {editingChatId === chat.conversation_uuid ? (
                      <Input
                        ref={renameInputRef}
                        size="small"
                        autoFocus
                        value={editingName}
                        className={styles.chatInlineInput}
                        onChange={(e) => setEditingName(e.target.value)}
                        onFocus={() => {
                          renameInputRef.current?.input?.select();
                        }}
                        onPressEnter={async () => {
                          if (editingName.length <= 0) {
                            message.info("Please provide valid name");
                            return;
                          }

                          await dispatch(
                            renameChat({
                              renameChatUrl: `${config.CHAT}/rename_conversation_name`,
                              Conversation_uuid: chat.conversation_uuid,
                              conversation_name: editingName,
                              User_id: session.userid,
                            }),
                          );

                          setEditingChatId(null);

                          // console.log(currentApp,"sidebar 2")
                          dispatch(
                            loadChats({
                              chatUrl: `${config.CHAT}/user_chats`,
                              userId: session.userid,
                              AgentName: currentApp?.AgentName,
                            }),
                          );

                          message.success("Chat renamed successfully");
                        }}
                        onBlur={() => setEditingChatId(null)}
                        onKeyDown={(e) => {
                          if (e.key === "Escape") setEditingChatId(null);
                        }}
                      />
                    ) : (
                      !collapsed && (
                        <Tooltip title={chat.conversation_name} placement="top">
                          <span className={styles.chatTitle}>
                            {chat.conversation_name}
                          </span>
                        </Tooltip>
                      )
                    )}
                  </div>

                  {editingChatId !== chat.conversation_uuid && (
                    <Dropdown
                      menu={chatMenu(chat)}
                      trigger={["click"]}
                      classNames={{ root: styles.chatDropdown }}
                      open={openMenuId === chat.conversation_uuid}
                      onOpenChange={(open) => {
                        setOpenMenuId(open ? chat.conversation_uuid : null);
                      }}
                    >
                      <Button
                        type="text"
                        icon={<MoreOutlined />}
                        className={styles.chatOptions}
                        onClick={(e) => e.stopPropagation()}
                      />
                    </Dropdown>
                  )}
                </div>
              )}
            />
          )}
        </div>
      )}

      {currentApp?.App_Type === "Agent" && renderTaskList()}
    </div>
  );
}
