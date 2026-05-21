import { Modal, Button, Typography, Space } from "antd";
import { useNavigate } from "react-router-dom";
import config from "../../data/config";
import styles from "./AuthModal.module.css";
import { useDispatch } from "react-redux";
import { closeAuthModal } from "../../store/uiSlice";
import { useEffect, useState } from "react";
import { fetchAuthButtons } from "../../utils/apiHelper";
const { Title, Paragraph } = Typography;

function AuthModal({ open, onClose, type = "login" }) {
  const navigate = useNavigate();
  const dispatch = useDispatch();
  const isSignup = type === "signup";
  const [microsoftEnabled, setMicrosoftEnabled] = useState(false);
  const [googleEnabled, setGoogleEnabled] = useState(false);
  const [querificEnabled, setQueryficEnabled] = useState(false);
  useEffect(() => {
    if (!config) return;

    const loadButtons = async () => {
      try {
        const data = await fetchAuthButtons(`${config.AUTH}/get_rows`);
        //console.log("chekcig auth buttons", data);

        if (data.cIntResponseStatus === 200) {
          const rows = data.cObjResponseData;
          setQueryficEnabled(
            rows.some(
              (r) =>
                r.RT_Name.toLowerCase() === "queryfic" && r.RT_Enabled === 1,
            ),
          );
          setGoogleEnabled(
            rows.some(
              (r) => r.RT_Name.toLowerCase() === "gmail" && r.RT_Enabled === 1,
            ),
          );
          setMicrosoftEnabled(
            rows.some(
              (r) =>
                r.RT_Name.toLowerCase() === "microsoft" && r.RT_Enabled === 1,
            ),
          );
        }
      } catch (err) {
        console.error("Auth buttons error:", err);
      }
    };

    loadButtons();
  }, [config]);
  const handleMicrosoft = () => {
    dispatch(closeAuthModal());
    const flow = isSignup ? "signup" : "signin";
    // redirect to your backend MS auth endpoint
    window.location.href = `${config.AUTH_REDIRECT_URL}/microsoft/login?flow=${flow}`;
  };

  const handleQueryfic = () => {
    dispatch(closeAuthModal());
    const flow = type == "signup";
    flow
      ? navigate("/signup", {
          state: { intensionSignup: type == "signup" },
        })
      : navigate("/login", {
          state: { intensionLogin: type == "signin" },
        });
  };

  return (
    <Modal
      open={open}
      onCancel={onClose}
      footer={null}
      destroyOnHidden
      centered
      closable
      width={270}
      className={styles.authModal}
    >
      <div className={styles.authModalContent}>
        <Title level={5} className={styles.authModalTitle}>
          {isSignup ? "Sign up" : "Login"} in {config.companyName}
        </Title>
        <Paragraph className={styles.authModalSubtitle}>
          Welcome to {config.companyName}. Sign up using one of the following
          options.{" "}
        </Paragraph>

        {
          <Space direction="vertical" style={{ width: "100%" }}>
            {querificEnabled && (
              <Button
                block
                className={styles.authModalButton}
                size="large"
                type="primary"
                onClick={handleQueryfic}
                icon={
                  <img
                    src={"/assets/queryfic/favicon.png"}
                    alt="ms"
                    style={{ width: 22 }}
                  />
                }
              >
                {isSignup ? "Sign up with Queryfic" : "Sign in with Queryfic"}
              </Button>
            )}
            {googleEnabled && (
              <Button
                block
                className={styles.authModalButton}
                size="large"
                type="primary"
                onClick={handleQueryfic}
                icon={
                  <img
                    src={"/assets/queryfic/google.png"}
                    alt="ms"
                    style={{ width: 22 }}
                  />
                }
              >
                {isSignup ? "Sign up with Google" : "Sign in with Google"}
              </Button>
            )}

            {/* Microsoft big CTA */}
            {microsoftEnabled && (
              <Button
                block
                className={styles.authModalButton}
                size="large"
                type="primary"
                onClick={handleMicrosoft}
                icon={
                  <img
                    src={"/assets/queryfic/microsoft.png"}
                    alt="ms"
                    style={{ width: 22 }}
                  />
                }
              >
                {isSignup ? "Sign up with Microsoft" : "Sign in with Microsoft"}
              </Button>
            )}
          </Space>
        }
      </div>
    </Modal>
  );
}

export default AuthModal;
