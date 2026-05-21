import { useEffect, useState } from "react";
import { Tabs, Button, Modal, Tag, Input, Spin, ConfigProvider } from "antd";
import styles from "./SOPExtractsHIL.module.css";
import { useSelector } from "react-redux";
import { Tooltip } from "antd";
import { RiInformation2Line } from "react-icons/ri";
import { EyeOutlined, DownloadOutlined, PlusOutlined } from "@ant-design/icons";
import config from "../../data/config";

const { TabPane } = Tabs;
const { TextArea } = Input;

/* ================================
   COMPONENT
================================ */
const SOPExtractsHIL = ({
  onClose,
  record,
  allRoleDuties,
  setRoleDuties,
  currentTaskChildContextKey,
  currentTaskRoleData,
  setTasks,
}) => {
  const [activeRole, setActiveRole] = useState("");
  const [confirmedRoles, setConfirmedRoles] = useState([]);

  const [showConfirmModal, setShowConfirmModal] = useState(false);
  const [showSpecialModal, setShowSpecialModal] = useState(false);

  const [specialInstruction, setSpecialInstruction] = useState("");
  const [isSpecialMode, setIsSpecialMode] = useState(false);
  const [isRegenerating, setIsRegenerating] = useState(false);
  const session = useSelector((state) => state.session.user);
  const [editingRole, setEditingRole] = useState(null);
  const [roleCounter, setRoleCounter] = useState(1);
  const [editingRoleKey, setEditingRoleKey] = useState(null);
  const [addingDutyForRole, setAddingDutyForRole] = useState(null);
  const [newDutyText, setNewDutyText] = useState("");
  const [specialInstructionsMap, setSpecialInstructionsMap] = useState({});
  const [showRoleSpecialInstructionModal, setShowRoleSpecialInstructionModal] =
    useState(false);
  const [editingDuty, setEditingDuty] = useState({
    role: null,
    index: null,
  });
  const [editingRoleName, setEditingRoleName] = useState("");
  const [customRoles, setCustomRoles] = useState({});
  const commitRoleRename = (oldRole) => {
    const newRole = editingRoleName.trim();

    if (!newRole || newRole === oldRole) {
      setEditingRoleKey(null);
      return;
    }

    if (allRoleDuties[newRole]) {
      setEditingRoleKey(null);
      return;
    }

    setRoleDuties((prev) => {
      const updated = {};
      Object.keys(prev).forEach((key) => {
        if (key === oldRole) {
          updated[newRole] = prev[key];
        } else {
          updated[key] = prev[key];
        }
      });
      return updated;
    });

    setCustomRoles((prev) => {
      const updated = { ...prev };

      if (updated[oldRole]) {
        updated[newRole] = true;
        delete updated[oldRole];
      }

      return updated;
    });

    setConfirmedRoles((prev) => prev.map((r) => (r === oldRole ? newRole : r)));

    setActiveRole(newRole);
    setEditingRoleKey(null);
  };

  // HARDCODED FOR TESTING

  /* ================================
     INITIAL LOAD
  ================================ */
  useEffect(() => {
    // setRoleDuties(ALL_ROLE_DUTIES);
    setActiveRole(Object.keys(allRoleDuties)[0]);
  }, []);

  /* ================================
     CONFIRM / DISCARD
  ================================ */
  const handleConfirm = () => {
    if (!confirmedRoles.includes(activeRole)) {
      setConfirmedRoles([...confirmedRoles, activeRole]);
    }
  };

  const handleDiscard = () => {
    setConfirmedRoles(confirmedRoles.filter((r) => r !== activeRole));
  };

  const triggerRegenerateAPI = async (withSpecialInstruction) => {
    setIsRegenerating(true);

    // ? 1. Clean duties: remove empty / deleted items
    const cleanedDuties = (allRoleDuties?.[activeRole] || []).filter(
      (duty) => duty?.text && duty.text.trim().length > 0,
    );

    // ? 2. Build payload with cleaned data only
    const payload = {
      success: true,
      metadata: {
        sop_document_uuid: record?.sop_document_uuid,
        sop_document_title: record?.sop_document_title,
      },
      role_duties: {
        [activeRole]: cleanedDuties,
      },
    };

    // ? 3. Attach special instructions if present
    if (withSpecialInstruction && specialInstruction.trim()) {
      payload.role_duties["Special Instructions"] = [
        // { text: specialInstruction.trim(), source: "" },
        specialInstruction.trim(),
      ];
    }

    try {
      const response = await fetch(
        `${config.QA_SERVICE}/regenerate_responsibility`,
        {
          method: "POST",
          headers: { "Content-Type": "application/json" },
          body: JSON.stringify(payload),
        },
      );

      const data = await response.json();

      const regeneratedDuties = data?.Output?.role_duties;

      if (data?.Output?.success && Array.isArray(regeneratedDuties)) {
        setRoleDuties((prev) => ({
          ...prev,
          [activeRole]: regeneratedDuties,
        }));
      }
    } catch (err) {
      console.error("Regeneration failed:", err);
    } finally {
      setIsRegenerating(false);
      setIsSpecialMode(false);
      setSpecialInstruction("");
      setShowConfirmModal(false);
      setShowSpecialModal(false);
    }
  };

  const handleExtract = async () => {
    console.log("all role duties", allRoleDuties);

    const confirmedRoleDuties = confirmedRoles.reduce((acc, role) => {
      if (allRoleDuties[role]) {
        acc[role] = allRoleDuties[role].filter(
          (duty) => duty?.text && duty.text.trim().length > 0,
        );
      }
      return acc;
    }, {});

    console.log("confirmed role duties", confirmedRoleDuties);

    const updatedRoleData = {
      role_duties: confirmedRoleDuties,

      special_instructions: confirmedRoles.reduce((acc, role) => {
        acc[role] = specialInstructionsMap?.[role] || "";
        return acc;
      }, {}),
    };
    console.log("updatedRoleData", updatedRoleData);
    const jsonString = JSON.stringify(updatedRoleData);

    const dictBase64 = btoa(unescape(encodeURIComponent(jsonString)));

    if (!session?.accessToken) {
      throw new Error("Access token not found. Please log in again.");
    }
    const roleExtractContextKey =
      currentTaskChildContextKey + "@@Role_Extract@@4@@";
    const payload = {
      Output: {
        additionalProp1: {
          Base64EncodedFile: dictBase64,
          File_Format: "json",
          File_Name: "temp.json",
          userAccessToken: session?.accessToken,
        },
      },
      Root_Tr_Context_Key: roleExtractContextKey,
      Status: "Completed",
    };

    const rabbitURL = `${config.PUBLISH_RABBITMQ_MESSAGE}/send_message_to_task_adapter`;

    const response = await fetch(rabbitURL, {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
      },
      body: JSON.stringify(payload),
    });

    if (!response.ok) {
      throw new Error(`HTTP error ${response.status}`);
    }

    setTasks((prev) =>
      prev.map((task) =>
        task.contextKey === currentTaskChildContextKey
          ? {
              ...task,
              sopExtractsIcon: false,
              isManuallyClosed: true,
            }
          : task,
      ),
    );

    // Close modal here
    onClose();

    setIsRegenerating(false);
    setIsSpecialMode(false);
    setSpecialInstruction("");
    setShowConfirmModal(false);
    setShowSpecialModal(false);
  };

  // const themeConfig = {
  //   token: {
  //     colorPrimary: "#4a4a4a",
  //     colorText: "#ffffff",
  //     colorBorder: "#2a2a2a",
  //     colorBgBase: "#212121",
  //   },

  //   components: {
  //     Button: {
  //       defaultBg: "#212121",
  //       defaultColor: "#ffffff",
  //       defaultBorderColor: "#2a2a2a00",

  //       defaultHoverBg: "#2e2d2d",
  //       defaultHoverColor: "#ffffff",
  //       defaultHoverBorderColor: "#3a3a3a",

  //       defaultActiveBg: "#3a3a3a",
  //       defaultActiveBorderColor: "#4a4a4a",

  //       disabledBg: "#2e2e2e",
  //       disabledColor: "#888",
  //       disabledBorderColor: "#2a2a2a",
  //     },

  //     Modal: {
  //       contentBg: "#454343",
  //       headerBg: "#454343",
  //       titleColor: "#ffffff",
  //     },

  //     Tabs: {
  //       itemColor: "#ffffff",
  //       itemHoverColor: "#ffffff",
  //       itemActiveColor: "#ffffff",
  //       inkBarColor: "transparent",
  //     },

  //     Dropdown: {
  //       colorBgElevated: "#212121",
  //       colorText: "#ffffff",
  //     },
  //   },
  // };

  const themeConfig = {
    token: {
      colorPrimary: "#4a4a4a",
      colorText: "#ffffff",
      colorBorder: "#2a2a2a",

      // Modal base colors
      colorBgElevated: "#1e1e1e",
      colorBgContainer: "#1e1e1e",
      colorBgBase: "#1e1e1e",
    },

    components: {
      Button: {
        defaultBg: "#3f3f3f",
        defaultColor: "#ffffff",
        defaultBorderColor: "#2a2a2a",

        defaultHoverBg: "#4a4a4a",
        defaultHoverColor: "#ffffff",
        defaultHoverBorderColor: "#3a3a3a",

        defaultActiveBg: "#3a3a3a",
        defaultActiveBorderColor: "#4a4a4a",

        disabledBg: "#2e2e2e",
        disabledColor: "#888",
        disabledBorderColor: "#2a2a2a",
      },

      Modal: {
        contentBg: "#1e1e1e",
        headerBg: "#1e1e1e",
        footerBg: "#1e1e1e",

        titleColor: "#ffffff",
        titleFontSize: 16,

        borderRadiusLG: 12,
        boxShadow: "0 8px 24px rgba(0,0,0,0.7)",
      },

      Input: {
        colorBgContainer: "#111111",
        colorBorder: "#444",
        colorText: "#ffffff",
        colorTextPlaceholder: "#888",
      },

      Tabs: {
        itemColor: "#ffffff",
        itemHoverColor: "#ffffff",
        itemActiveColor: "#ffffff",
        inkBarColor: "transparent",
      },

      Dropdown: {
        colorBgElevated: "#212121",
        colorText: "#ffffff",
      },
    },
  };
  /* ================================
     RENDER
  ================================ */
  return (
    <ConfigProvider theme={themeConfig}>
      <div className={styles.sopHilModal}>
        <h3 className={styles.modalTitle}>
          AI-Identified Roles and Responsibilities Extract
        </h3>
        <div className={styles.addRoleBar}>
          <Button
            onClick={() => {
              const newRoleName = `New Role ${roleCounter}`;

              setRoleDuties((prev) => ({
                [newRoleName]: [],
                ...prev,
              }));

              setActiveRole(newRoleName);
              setEditingRoleKey(newRoleName);
              setEditingRoleName(newRoleName);
              setCustomRoles((prev) => ({
                ...prev,
                [newRoleName]: true,
              }));
              setRoleCounter((c) => c + 1);
            }}
            icon={<PlusOutlined className={styles.plusIcon} />}
          >
            Add Role
          </Button>
        </div>

        <Tabs
          activeKey={activeRole}
          onChange={(key) => setActiveRole(key)}
          className={styles.roleTabs}
        >
          {Object.keys(allRoleDuties).map((role) => (
            <TabPane
              key={role}
              tab={
                editingRoleKey === role ? (
                  <div
                    className={styles.roleRenameWrapper}
                    onClick={(e) => e.stopPropagation()}
                  >
                    <Input
                      autoFocus
                      value={editingRoleName}
                      size="middle"
                      className={styles.roleRenameInput}
                      onChange={(e) => {
                        setEditingRoleName(e.target.value);
                      }}
                      onBlur={() => {
                        commitRoleRename(role);
                      }}
                      onKeyDown={(e) => {
                        e.stopPropagation();

                        if (e.key === "Enter") {
                          commitRoleRename(role);
                        }

                        if (e.key === "Escape") {
                          setEditingRoleKey(null);
                        }
                      }}
                    />
                  </div>
                ) : (
                  <div
                    className={styles.roleTabContent}
                    onDoubleClick={(e) => {
                      e.preventDefault();
                      e.stopPropagation();

                      if (editingRoleKey) return;

                      setEditingRoleKey(role);
                      setEditingRoleName(role);
                    }}
                    title="Double click to rename role"
                  >
                    <span className={styles.roleTabLabel}>{role}</span>

                    {customRoles?.[role] && (
                      <span
                        className={styles.roleCloseIcon}
                        onClick={(e) => {
                          e.stopPropagation();

                          setRoleDuties((prev) => {
                            const updated = { ...prev };
                            delete updated[role];
                            return updated;
                          });

                          setConfirmedRoles((prev) =>
                            prev.filter((r) => r !== role),
                          );

                          setCustomRoles((prev) => {
                            const updated = { ...prev };
                            delete updated[role];
                            return updated;
                          });

                          const remainingRoles = Object.keys(
                            allRoleDuties,
                          ).filter((r) => r !== role);

                          if (
                            activeRole === role &&
                            remainingRoles.length > 0
                          ) {
                            setActiveRole(remainingRoles[0]);
                          }
                        }}
                      >
                        ×
                      </span>
                    )}
                  </div>
                )
              }
            >
              <div className={styles.responsibilitySection}>
                <label className={styles.sectionLabel}>Responsibility</label>

                <Spin spinning={isRegenerating}>
                  {/* WHEN duties exist ? show list */}
                  <div
                    className={`${styles.responsibilityList} ${styles.scrollable}`}
                  >
                    {allRoleDuties[role].map((item, index) => (
                      <div key={index} className={styles.responsibilityRow}>
                        {editingDuty.role === role &&
                        editingDuty.index === index ? (
                          <Input
                            autoFocus
                            value={item.text}
                            onChange={(e) => {
                              const newText = e.target.value;
                              setRoleDuties((prev) => {
                                const updated = [...prev[role]];
                                updated[index] = {
                                  text: newText,
                                  source: "",
                                };
                                return { ...prev, [role]: updated };
                              });
                            }}
                            onBlur={() =>
                              setEditingDuty({ role: null, index: null })
                            }
                            onPressEnter={() =>
                              setEditingDuty({ role: null, index: null })
                            }
                          />
                        ) : (
                          <span
                            className={styles.responsibilityText}
                            onDoubleClick={() =>
                              setEditingDuty({ role, index })
                            }
                          >
                            {item.text}
                            {item.source && (
                              <Tooltip title={item.source} placement="right">
                                <RiInformation2Line
                                  className={styles.infoIcon}
                                />
                              </Tooltip>
                            )}
                          </span>
                        )}
                      </div>
                    ))}

                    {/* ? ADD NEW RESPONSIBILITY */}
                    {addingDutyForRole === role ? (
                      <Input
                        autoFocus
                        placeholder="Enter new responsibility"
                        value={newDutyText}
                        onChange={(e) => setNewDutyText(e.target.value)}
                        onBlur={() => {
                          if (newDutyText.trim()) {
                            setRoleDuties((prev) => ({
                              ...prev,
                              [role]: [
                                ...prev[role],
                                { text: newDutyText.trim(), source: "" },
                              ],
                            }));
                          }
                          setNewDutyText("");
                          setAddingDutyForRole(null);
                        }}
                        onPressEnter={() => {
                          if (newDutyText.trim()) {
                            setRoleDuties((prev) => ({
                              ...prev,
                              [role]: [
                                ...prev[role],
                                { text: newDutyText.trim(), source: "" },
                              ],
                            }));
                          }
                          setNewDutyText("");
                          setAddingDutyForRole(null);
                        }}
                      />
                    ) : (
                      <div
                        className={styles.addDutyRow}
                        onClick={() => setAddingDutyForRole(role)}
                      >
                        + Add responsibility
                      </div>
                    )}
                  </div>
                </Spin>

                <div className={styles.actionButtons}>
                  <div className={styles.leftActions}>
                    {config.regenerateResponsibilityAvailable && (
                      <Button
                        disabled={isRegenerating}
                        onClick={() => setShowConfirmModal(true)}
                      >
                        Regenerate
                      </Button>
                    )}
                  </div>

                  <div className={styles.rightActions}>
                    <Button
                      disabled={isRegenerating}
                      icon={<PlusOutlined className={styles.plusIcon} />}
                      onClick={() => {
                        setSpecialInstruction(
                          specialInstructionsMap?.[activeRole] || "",
                        );

                        setShowRoleSpecialInstructionModal(true);
                      }}
                    >
                      Special Instructions
                    </Button>
                    <Button disabled={isRegenerating} onClick={handleConfirm}>
                      Confirm
                    </Button>
                  </div>
                </div>
              </div>
            </TabPane>
          ))}
        </Tabs>

        {/* ================================
         CONFIRMED ROLES
      ================================ */}
        <div className={styles.confirmedRoles}>
          <span>Roles Confirmed:</span>

          <div className={styles.tagsContainer}>
            {confirmedRoles.length === 0 ? (
              <span className={styles.noneText}> No roles selected</span>
            ) : (
              confirmedRoles.map((role) => (
                <Tag
                  key={role}
                  closable={!isRegenerating}
                  onClose={() =>
                    setConfirmedRoles(confirmedRoles.filter((r) => r !== role))
                  }
                >
                  {role}
                </Tag>
              ))
            )}
          </div>
        </div>

        {/* ================================
         FOOTER
      ================================ */}
        <div className={styles.footerActions}>
          <Button
            disabled={isRegenerating || confirmedRoles.length === 0}
            onClick={handleExtract}
          >
            Generate Extracts
          </Button>
        </div>

        {/* ================================
         YES / NO MODAL
      ================================ */}
        <Modal
          open={showConfirmModal}
          footer={null}
          centered
          closable={false}
          mask={false}
          destroyOnHidden
          className={styles.darkConfirmModal}
        >
          <p style={{ color: "#fff", fontSize: 16 }}>
            Do you want to add special instructions?
          </p>

          <div style={{ display: "flex", justifyContent: "flex-end", gap: 8 }}>
            <Button
              onClick={() => {
                setShowConfirmModal(false);
                triggerRegenerateAPI(false);
              }}
            >
              No
            </Button>

            <Button
              onClick={() => {
                setShowConfirmModal(false);
                setIsSpecialMode(true);
                setShowSpecialModal(true);
              }}
            >
              Yes
            </Button>
          </div>
        </Modal>
        <Modal
          open={showRoleSpecialInstructionModal}
          title={`Special Instructions - ${activeRole}`}
          centered
          destroyOnHidden
          className={styles.darkSpecialModal}
          onCancel={() => {
            setShowRoleSpecialInstructionModal(false);
          }}
          footer={[
            <Button
              key="save"
              type="primary"
              style={{ boxShadow: "none" }}
              onClick={() => {
                setSpecialInstructionsMap((prev) => ({
                  ...prev,
                  [activeRole]: specialInstruction.trim(),
                }));

                setShowRoleSpecialInstructionModal(false);
              }}
            >
              Save
            </Button>,
          ]}
        >
          <TextArea
            rows={5}
            placeholder="Enter role specific special instructions..."
            value={specialInstruction}
            onChange={(e) => setSpecialInstruction(e.target.value)}
          />
        </Modal>

        {/* ================================
         SPECIAL INSTRUCTION MODAL
      ================================ */}
        {/* <Modal
        open={showSpecialModal}
        title="Add special instructions"
        centered
        destroyOnHidden
        className={styles.darkSpecialModal}
        onCancel={() => {
          setShowSpecialModal(false);
          setIsSpecialMode(false);
          setSpecialInstruction("");
        }}
        onOk={() => {
          setShowSpecialModal(false);
          setIsSpecialMode(false);
          triggerRegenerateAPI(true);
        }}
      >
        <TextArea
          rows={4}
          placeholder="Enter special instructions here..."
          value={specialInstruction}
          onChange={(e) => setSpecialInstruction(e.target.value)}
          onPressEnter={() => triggerRegenerateAPI(true)}
        />
      </Modal> */}

        <Modal
          open={showSpecialModal}
          title="Add special instructions"
          centered
          destroyOnHidden
          className={styles.darkSpecialModal}
          onCancel={() => {
            setShowSpecialModal(false);
            setIsSpecialMode(false);
            setSpecialInstruction("");
          }}
          footer={[
            <Button
              key="cancel"
              onClick={() => {
                setShowSpecialModal(false);
                setIsSpecialMode(false);
                setSpecialInstruction("");
              }}
              style={{ boxShadow: "none" }}
            >
              Cancel
            </Button>,
            <Button
              key="ok"
              type="primary"
              onClick={() => {
                setShowSpecialModal(false);
                setIsSpecialMode(false);
                triggerRegenerateAPI(true);
              }}
              style={{ boxShadow: "none" }}
            >
              OK
            </Button>,
          ]}
        >
          <TextArea
            rows={4}
            placeholder="Enter special instructions here..."
            value={specialInstruction}
            onChange={(e) => setSpecialInstruction(e.target.value)}
            onPressEnter={() => triggerRegenerateAPI(true)}
          />
        </Modal>
      </div>
    </ConfigProvider>
  );
};

export default SOPExtractsHIL;
