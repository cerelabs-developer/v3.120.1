import { Button } from "antd";
import styles from "./SignupRedirectButton.module.css";
import { useDispatch } from "react-redux";
import { openAuthModal } from "../../store/uiSlice";
import { UserAddOutlined } from "@ant-design/icons";
// Button that redirects user to login page

function SignupRedirectButton({ children = "Sign up", className = "" }) {
  const dispatch = useDispatch();

  return (
    <Button
      type="primary"
      icon={<UserAddOutlined />}  
      onClick={() => dispatch(openAuthModal("signup"))}
      className={`${styles.signupBtn} ${className}`}
    >
      {children}
    </Button>
  );
}

export default SignupRedirectButton;
