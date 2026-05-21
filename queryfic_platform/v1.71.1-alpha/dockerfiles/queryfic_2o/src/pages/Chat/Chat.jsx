import { useState, useEffect } from "react";
import { Layout, Drawer } from "antd";
import { useSelector, useDispatch } from "react-redux";

import AppHeader from "../../components/AppHeader/AppHeader";
import SideBar from "../../components/SideBar/SideBar";
import ChangePasswordModal from "../../components/ChangePasswordModal/ChangePasswordModal";
import ConversationPanel from "../../components/ConversationPanel/ConversationPanel";
import SearchChatsModal from "../../components/SearchChatsModal/SearchChatsModal";
import { setMobileDrawer } from "../../store/uiSlice";
import {
  loadChats,
  getSingleChatThunk,
  clearChat,
} from "../../store/chatSlice";

import styles from "./Chat.module.css";
import config from "../../data/config";
import FooterPage from "../../components/Footer/Footer";

const { Sider, Content } = Layout;

export default function Chat() {
  const dispatch = useDispatch();

  // handled chats session for multple users
  const session = useSelector((state) => state.session.user);
  useEffect(() => {
    if (!session) {
      dispatch(clearChat());
    }
  }, [session, dispatch]);

  /* ------------------ UI State ------------------ */
  const [passwordModal, setPasswordModal] = useState(false);
  const [searchModalOpen, setSearchModalOpen] = useState(false);
  const [renameModalOpen, setRenameModalOpen] = useState(false);

  const [selectedChat, setSelectedChat] = useState(null);
  const [showScrollDown, setShowScrollDown] = useState(false);

  /* ------------------ Redux ------------------ */
  const sidebarCollapsed = useSelector((s) => s.ui.sidebarCollapsed);
  const mobileDrawerOpen = useSelector((s) => s.ui.mobileDrawerOpen);

  // const isMobile = window.innerWidth < 768;

  const [isMobile, setIsMobile] = useState(window.innerWidth < 768);

  useEffect(() => {
    const handleResize = () => {
      setIsMobile(window.innerWidth < 768);
    };

    window.addEventListener("resize", handleResize);

    return () => window.removeEventListener("resize", handleResize);
  }, []);

  /* ------------------ Load Chats ------------------ */
  useEffect(() => {
    dispatch(loadChats());
  }, [dispatch]);

  /* ------------------ Handlers ------------------ */

  const toggleShowSource = (val) => {
    setShowScrollDown(val);
  };

  const handleRenameChat = (chat) => {
    setSelectedChat(chat);
    setRenameModalOpen(true);
  };

  /* ------------------ Render ------------------ */

  return (
    <div className={styles.chatOuter}>
      <Layout className={styles.chatMainLayout}>
        {/* DESKTOP SIDEBAR */}

        <Sider
          width={265}
          collapsed={sidebarCollapsed}
          collapsedWidth={57}
          className={styles.chatSider}
          style={{
            display: isMobile ? "none" : "block",
          }}
        >
          <SideBar
            onRenameChat={handleRenameChat}
            onSearchChat={() => setSearchModalOpen(true)}
            toggleShowSource={toggleShowSource}
            collapsed={sidebarCollapsed}
            isMobile={isMobile}
          />
        </Sider>

        {/* RIGHT SIDE */}
        <Layout className={styles.chatRightLayout}>
          {/* HEADER */}
          <AppHeader
            type="private"
            onChangePassword={() => setPasswordModal(true)}
            isMobile={isMobile}
          />

          {/* MAIN CHAT */}
          <Content className={styles.chatContent}>
            <div className={styles.conversationWrapper}>
              <ConversationPanel
                toggleShowSource={toggleShowSource}
                showScrollDown={showScrollDown}
              />
            </div>
          </Content>
        </Layout>

        {/* MOBILE SIDEBAR */}

        <Drawer
          placement="left"
          onClose={() => dispatch(setMobileDrawer(false))}
          closable={false}
          width="85%"
          bodyStyle={{ padding: 0 }}
          contentWrapperStyle={{
            maxWidth: 300,
            backgroundColor: "#1F1F1F",
          }}
          open={isMobile && mobileDrawerOpen}
        >
          <SideBar
            onRenameChat={handleRenameChat}
            onSearchChat={() => setSearchModalOpen(true)}
            toggleShowSource={toggleShowSource}
            isMobile={isMobile}
          />
        </Drawer>

        <FooterPage />
      </Layout>

      {/* ------------------ MODALS ------------------ */}

      <ChangePasswordModal
        open={passwordModal}
        onClose={() => setPasswordModal(false)}
      />

      <SearchChatsModal
        open={searchModalOpen}
        onClose={() => setSearchModalOpen(false)}
        onSelect={(conversation_uuid) => {
          dispatch(
            getSingleChatThunk({
              chatUrl: `${config.CHAT}/read_row_using_conversation_uuid`,
              conversation_uuid: conversation_uuid,
            }),
          );
          setSearchModalOpen(false);
        }}
      />
    </div>
  );
}
