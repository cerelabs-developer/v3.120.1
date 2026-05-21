import { Layout, Dropdown, Tooltip } from "antd";
import { useNavigate, useLocation } from "react-router-dom";
import { useDispatch, useSelector } from "react-redux";
import LoginRedirectButton from "../LoginRedirectButton/LoginRedirectButton";
import styles from "./AppHeader.module.css";
import config from "../../data/config";
import { Breadcrumb, Typography, Button } from "antd";
import { clearSession } from "../../store/sessionSlice";
import { HomeOutlined, MenuOutlined } from "@ant-design/icons";
import { setMobileDrawer, toggleSidebar } from "../../store/uiSlice";
import { clearChat, setCurrentChat } from "../../store/chatSlice";
import { useEffect } from "react";
import { setCurrentApp } from "../../store/chatSlice";
import { fetchAppsForUser } from "../../utils/apiHelper";
import { setApps } from "../../store/chatSlice";
import { authChannel } from "../../utils/helper";
import { RightOutlined } from "@ant-design/icons";
import { LogoutOutlined } from "@ant-design/icons";
import { FaKey } from "react-icons/fa";
import { FiSidebar } from "react-icons/fi";
const { Header } = Layout;

function AppHeader({
  type = "public",
  showLoginButton = false,
  onLoginClick = null,
  onChangePassword = null,
  isMobile,
}) {
  const navigate = useNavigate();
  const dispatch = useDispatch();
  const session = useSelector((state) => state.session.user);
  const location = useLocation();
  const pathParts = location.pathname.split("/").filter(Boolean);
  const currentApp = useSelector((state) => state.chat.currentApp);
  const lastPart = pathParts[pathParts.length - 1] || "";
  const pageName = lastPart.charAt(0).toUpperCase() + lastPart.slice(1);
  const { Text } = Typography;
  const appList = useSelector((state) => state.chat.appList);

  useEffect(() => {
    if (!session?.username && !session?.loginName) return;

    // If already loaded, skip
    if (appList && appList.length > 0) return;

    const loadApps = async () => {
      try {
        const response = await fetchAppsForUser(
          `${config.APPS}/getApps`,
          session?.loginName || session?.username,
        );

        if (response?.cIntResponseStatus === 200) {
          dispatch(setApps(response.cObjResponseData || []));
        }
      } catch (err) {
        console.error("Failed to load apps", err);
      }
    };

    loadApps();
  }, [session, appList, dispatch]);

  useEffect(() => {
    if (currentApp) return;
    if (!appList || appList.length === 0) return;

    const path = location.pathname.toLowerCase();

    const routeMap = {
      "/home/chatbot": "Chatbot",
      "/home/tasklist": "Agent",
    };

    const appType = Object.keys(routeMap).find((route) =>
      path.startsWith(route),
    );

    if (!appType) return;

    const matchedApp = appList.find(
      (app) => app.App_Type === routeMap[appType],
    );

    if (matchedApp) {
      dispatch(setCurrentApp(matchedApp));
    }
  }, [location.pathname, appList, currentApp, dispatch]);

  /* ---------------- Logout ---------------- */
  const handleLogout = () => {
    dispatch(clearSession());
    dispatch(clearChat());
    authChannel.postMessage("logout");

    navigate("/login");
  };

  /* ---------------- Social Login Check (same as Home) ---------------- */
  const isSocialLogin =
    session?.authType === config?.authType?.Microsoft ||
    session?.authType === config?.authType?.Google;

  /* ---------------- Dropdown Menu ---------------- */
  const menuItems = [
    type === "private" &&
      !isSocialLogin &&
      onChangePassword && {
        key: "changePassword",
        label: "Change password",
        icon: <FaKey />,
        onClick: onChangePassword,
      },
    type === "private" && {
      key: "logout",
      label: "Sign out",
      icon: <LogoutOutlined />,
      onClick: handleLogout,
    },
  ].filter(Boolean);

  // Hamburger menu
  const handleMenuClick = () => {
    if (isMobile) {
      dispatch(setMobileDrawer(true));
    } else {
      dispatch(toggleSidebar());
    }
  };

  return (
    <Header className={styles.header}>
      {/* Logo */}
      <div className={styles.leftSection}>
        {isMobile && (
          <Button
            type="text"
            icon={<MenuOutlined />}
            onClick={() => dispatch(setMobileDrawer(true))}
            style={{
              fontSize: "18px",
              color: "white",
              marginRight: "8px",
            }}
          />
        )}
        <div className={styles.logoTextOuter}>
          <div
            className={`${styles.logoText} ${currentApp ? styles.show : ""}`}
          >
            {currentApp?.A_Name}
          </div>
        </div>
      </div>

      {/* Right Section */}
      <div className={styles.rightSection}>
        {/* Breadcrumb for the App  */}
        <div className={styles.appHeaderBreadcrumb}>
          {
            <Breadcrumb
              className={styles.breadcrumb}
              // separator=">"
              separator={<RightOutlined style={{ fontSize: "10px" }} />}
              items={[
                {
                  title: (
                    // <Text
                    //   className={styles.breadcrumbHome}
                    //   onClick={() => {
                    //     dispatch(setCurrentChat(null));
                    //     navigate("/home");
                    //   }}
                    // >
                    //   Home
                    // </Text>
                    <Tooltip title="Home" placement="left">
                      <HomeOutlined
                        className={styles.breadcrumbHome}
                        onClick={() => {
                          dispatch(setCurrentChat(null));
                          localStorage.setItem('currentApp',null)
                          navigate("/home");
                        }}
                      />
                    </Tooltip>
                  ),
                },
                {
                  title: (
                    <Text className={styles.breadcrumbCurrent}>
                      {pageName || "Internal Page"}
                    </Text>
                  ),
                },
              ]}
            />
          }
        </div>

        {/* Username (text only) */}
        <span className={styles.usernameText}>{session?.username}</span>

        {/* User Icon */}
        {type === "private" && session && (
          <div className={styles.userIconBox}>
            <Tooltip title="Account" placement="bottom">
              <Dropdown
                menu={{ items: menuItems, className: styles.userDropdown }}
                trigger={["click"]}
              >
                <img
                  src={config?.userIcon}
                  className={styles.userIcon}
                  alt="user"
                />
              </Dropdown>
            </Tooltip>
          </div>
        )}
      </div>
    </Header>
  );
}

export default AppHeader;
