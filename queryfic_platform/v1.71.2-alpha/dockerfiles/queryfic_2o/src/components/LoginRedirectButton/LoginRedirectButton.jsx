import { Button } from "antd";
import { useNavigate } from "react-router-dom";
import styles from "./LoginRedirectButton.module.css";
import { LoginOutlined } from "@ant-design/icons";
// Button that redirects user to login page

function LoginRedirectButton({ children = "Login", className = "" }) {
  const navigate = useNavigate();

  const handleClick = () => {
    navigate("/login");
  };

  return (
    <Button
      type="primary"
      icon={<LoginOutlined />}
      onClick={handleClick}
      className={`${styles.loginBtn} ${className}`}
    >
      {children}
    </Button>
  );
}

export default LoginRedirectButton;
