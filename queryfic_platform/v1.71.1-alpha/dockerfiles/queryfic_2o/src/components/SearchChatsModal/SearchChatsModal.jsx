import React, { useEffect, useState } from "react";
import { Modal, Input, List } from "antd";
import {
  SearchOutlined,
  CloseOutlined,
  MessageOutlined,
} from "@ant-design/icons";
import { useDispatch, useSelector } from "react-redux";
import { searchChat } from "../../store/chatSlice";
import { PlusOutlined } from "@ant-design/icons";
import { setCurrentChat } from "../../store/chatSlice";
import styles from "./SearchChatsModal.module.css";
import { setMobileDrawer } from "../../store/uiSlice";
import config from "../../data/config";

const SearchChatsModal = ({ open, onClose, onSelect }) => {
  const dispatch = useDispatch();
  const currentApp = useSelector((s) => s.chat.currentApp);
  const session = useSelector((state) => state.session.user);
  console.log("checkig session presence", session);
  const loaded = useSelector((state) => state.session.loaded);

  const chats = useSelector((state) => state.chat.chats);
  const [results, setResults] = useState(chats || []);

  useEffect(() => {
    if (open && loaded && session?.userid) {
      onSearch("");
    }
  }, [open, loaded, session]);

  const onSearch = (value) => {
    console.log("chekcing user id usig session", session.userid);

    dispatch(
      searchChat({
        searchChatUrl: `${config.CHAT}/search_conversation_using_name`,
        userId: session.userid,
        conversationName: value,
        agentName:currentApp?.AgentName
      }),
    ).then((res) => {
      const data =
        res?.payload?.cIntResponseData?.filter((c) => c.conversation_uuid) ||
        [];
      setResults(data);
    });
  };

  const handleCreateChat = () => {
    dispatch(setCurrentChat(null));
    onClose();
    dispatch(setMobileDrawer(false));
  };
  const listData = [{ isNewChat: true }, ...results];
  return (
    <Modal
      open={open}
      footer={null}
      closable={false}
      centered
      destroyOnHidden
      className={styles.searchModal}
    >
      <div className={styles.header}>
        <Input
          autoFocus
          placeholder="Search chats..."
          className={`${styles.input} ${styles.searchInput}`}
          onChange={(e) => onSearch(e.target.value)}
        />

        <CloseOutlined className={styles.close} onClick={onClose} />
      </div>

      <List
        dataSource={listData}
        className={styles.list}
        locale={{
          emptyText: (
            <div>
              <SearchOutlined />
              <div className={styles.noData}>No Results</div>
            </div>
          ),
        }}
        renderItem={(item) => {
          if (item.isNewChat) {
            return (
              <List.Item className={styles.item} onClick={handleCreateChat}>
                <div className={styles.row}>
                  <PlusOutlined />
                  <span className={`${styles.title} ${styles.newChat}`}>
                    New chat
                  </span>
                </div>
              </List.Item>
            );
          }

          return (
            <List.Item
              className={styles.item}
              onClick={() => {
                onSelect?.(item.conversation_uuid);
                onClose();
                dispatch(setMobileDrawer(false));
              }}
            >
              <div className={styles.row}>
                <MessageOutlined />
                <span className={styles.title}>{item.conversation_name}</span>
              </div>
            </List.Item>
          );
        }}
      />
    </Modal>
  );
};

export default SearchChatsModal;
