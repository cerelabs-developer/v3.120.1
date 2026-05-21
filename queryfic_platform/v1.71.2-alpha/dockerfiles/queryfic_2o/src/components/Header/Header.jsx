import { Layout, Dropdown } from "antd";
import { useNavigate } from "react-router-dom";
import { useDispatch, useSelector } from "react-redux";
import LoginRedirectButton from "../LoginRedirectButton/LoginRedirectButton";
import SignupRedirectButton from "../SignupRedirectButton/SignupRedirectButton";
import { useLocation } from "react-router-dom";

import styles from "./Header.module.css";
import config from "../../data/config";

import { clearSession } from "../../store/sessionSlice";
import { clearChat } from "../../store/chatSlice";
import { authChannel } from "../../utils/helper";
import { LogoutOutlined } from "@ant-design/icons";
import { FaKey } from "react-icons/fa";

const { Header } = Layout;

function HeaderComponent({
  type = "public", // "public" | "private"
  showLoginButton = false,
  showSignupButton = false,
  onLoginClick = null,
  onChangePassword = null,
}) {
  const navigate = useNavigate();
  const dispatch = useDispatch();
  const session = useSelector((state) => state.session.user);
  const location = useLocation();

  /* ---------------- Logout ---------------- */
  // const handleLogout = () => {
  //   dispatch(clearSession());
  //   dispatch(clearChat());
  //   navigate("/login");
  // };

  const handleLogout = () => {
    dispatch(clearSession());
    dispatch(clearChat());
    localStorage.removeItem("session");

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

  return (
    <Header
      className={`${styles.header} ${
        location.pathname === "/home" ? styles.homeHeader : ""
      }`}
    >
      {/* Logo */}
      <div
        className={styles.logoBox}
        onClick={() => {
          if (type === "private") {
            navigate("/home");
          } else {
            navigate("/");
          }
        }}
      >
        {config.companyLogo ? (
          <img
            src={config.companyLogo}
            alt={config.companyName || "logo"}
            className={styles.logo}
          />
        ) : (
          <div className={styles.logoText}>
            {config.companyName || "Your App"}
          </div>
        )}
      </div>

      {/* Right Section */}
      <div className={styles.rightSection}>
        {/* Landing Page Login Button */}
        {showLoginButton && <LoginRedirectButton />}

        {showSignupButton && <SignupRedirectButton />}
        {/* Home Page User Dropdown */}
        {type === "private" && session && (
          <div className={styles.userBox}>
            <span>{session?.username}</span>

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
          </div>
        )}
      </div>
    </Header>
  );
}

export default HeaderComponent;
