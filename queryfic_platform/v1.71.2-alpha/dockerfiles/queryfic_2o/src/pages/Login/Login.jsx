import { useEffect, useState } from "react";
import {
  Layout,
  Row,
  Col,
  Form,
  Input,
  Button,
  Typography,
  Spin,
  message,
} from "antd";

import { useNavigate, useSearchParams } from "react-router-dom";

import styles from "./Login.module.css";

import config from "../../data/config";

import FooterPage from "../../components/Footer/Footer";

import { fetchAppsForUser, fetchAuthButtons } from "../../utils/apiHelper";

import {
  getSessionAfterRedirect,
  loginUserService,
} from "../../utils/apiHelper";
import HeaderComponent from "../../components/Header/Header";

import { setSession } from "../../store/sessionSlice";
import { useDispatch } from "react-redux";
import { setCurrentApp } from "../../store/chatSlice";
import { authChannel, processRolesAndFunctions } from "../../utils/helper";
import { openAuthModal } from "../../store/uiSlice";
import AuthModal from "../../components/AuthModal/AuthModal";
import { useSelector } from "react-redux";
import { closeAuthModal } from "../../store/uiSlice";

const { Header, Content } = Layout;
const { Title } = Typography;

function Login() {
  const navigate = useNavigate();
  const [form] = Form.useForm();
  const dispatch = useDispatch();

  const [loading, setLoading] = useState(false);
  const [error, setError] = useState("");

  const [googleEnabled, setGoogleEnabled] = useState(false);
  const [microsoftEnabled, setMicrosoftEnabled] = useState(false);

  const [searchParams] = useSearchParams();
  const authOpen = useSelector((state) => state.ui.authModalOpen);
  const authType = useSelector((state) => state.ui.authModalType);

  /* ---------------- Load Auth Buttons ---------------- */

  useEffect(() => {
    const loadButtons = async () => {
      try {
        const data = await fetchAuthButtons(`${config.AUTH}/get_rows`);

        if (data?.cIntResponseStatus === 200) {
          const rows = data.cObjResponseData || [];

          setGoogleEnabled(
            rows.some(
              (r) => r.RT_Name?.toLowerCase() === "gmail" && r.RT_Enabled === 1,
            ),
          );

          setMicrosoftEnabled(
            rows.some(
              (r) =>
                r.RT_Name?.toLowerCase() === "microsoft" && r.RT_Enabled === 1,
            ),
          );
        }
      } catch (err) {
        console.error("Auth buttons error:", err);
      }
    };

    loadButtons();
  }, []);

  /* ---------------- Microsoft Redirect ---------------- */

  useEffect(() => {
    const authType = searchParams.get("auth");
    const data = searchParams.get("data");

    if (authType !== "microsoft" || !data) return;

    const decoded = JSON.parse(atob(data));

    const handleRedirect = async () => {
      try {
        const session = await getSessionAfterRedirect(decoded, "Microsoft");

        // dispatch(setSession(session));
        dispatch(setSession(session));

        authChannel.postMessage("login");
        const response = await fetchAppsForUser(
          `${config.APPS}/getApps`,
          session.loginName,
        );

        handleNavigation(response);
      } catch (err) {
        console.error("Microsoft login failed", err);
      }
    };

    handleRedirect();
  }, [searchParams]);

  /* ---------------- Navigation ---------------- */

  const navigateSingleApp = (app) => {
     dispatch(setCurrentApp(app));

    switch (app.App_Type) {
      case "Chatbot":
        navigate("/home/chatbot");
        return;

      case "Agent":
        navigate("/home/tasklist");
        return;

      default:
        navigate("/home");
    }
  };

  const handleNavigation = (response) => {
    if (response?.cIntResponseStatus === 200) {
      const apps = response.cObjResponseData || [];

      if (apps.length > 1) {
        navigate("/home");
      }

      if (apps.length === 1) {
        navigateSingleApp(apps[0]);
      }

      return;
    }

    navigate("/home");
  };

  /* ---------------- Normal Login ---------------- */

  const handleLogin = async (values) => {
    setLoading(true);
    setError("");

    try {
const session = await loginUserService(values.username, values.password);
console.log("before setting session", session);
processRolesAndFunctions(session.roleFunctions)

      dispatch(setSession(session));

      authChannel.postMessage("login");

      const response = await fetchAppsForUser(
        `${config.APPS}/getApps`,
        session?.loginName,
      );

      handleNavigation(response);
    } catch (err) {
      message.error(err.message || "Login failed");
      setError(err.message || "Login failed");
    }

    setLoading(false);
  };

  /* ---------------- Microsoft Login ---------------- */

  const handleMicrosoftLogin = () => {
    window.location.href = `${config.AUTH_REDIRECT_URL}/microsoft/login?flow=signin`;
  };

  /* ---------------- Loader ---------------- */

  if (!config) {
    return (
      <div className={styles.loader}>
        <Spin size="large" />
      </div>
    );
  }

  /* ---------------- UI ---------------- */

  return (
    <Layout className={styles.loginLayout}>
      {/* Header */}
      <HeaderComponent type="public" />

      {/* Content */}
      <Content className={styles.loginContent}>
        <Row
          justify="center"
          align="middle"
          style={{ width: "100%", minHeight: "100%" }}
        >
          <Col span={24} className={styles.loginCol}>
            <div className={styles.loginCard}>
              <Title level={3} className={styles.loginTitle}>
                Login to {config.companyName}
              </Title>

              <div className={styles.loginForm}>
                <Form layout="vertical" form={form} onFinish={handleLogin}>
                  <Form.Item
                    label="Username"
                    name="username"
                    rules={[
                      { required: true, message: "Username is required" },
                    ]}
                    className={styles.formLabel}
                  >
                    <Input />
                  </Form.Item>

                  <Form.Item
                    label="Password"
                    name="password"
                    rules={[
                      { required: true, message: "Password is required" },
                    ]}
                    className={styles.formLabel}
                  >
                    <Input.Password />
                  </Form.Item>

                  {error && <div className={styles.loginError}>{error}</div>}

                  <Button
                    htmlType="submit"
                    type="primary"
                    loading={loading}
                    block
                    className={styles.loginBtn}
                  >
                    Login
                  </Button>
                  {(googleEnabled || microsoftEnabled) && (
                    <div className={styles.divider}>
                      <span>or</span>
                    </div>
                  )}
                </Form>
              </div>

              {googleEnabled && (
                <Button
                  type="primary"
                  icon={<img src="/assets/queryfic/google.png" />}
                  className={styles.socialBtn}
                >
                  Sign in with google
                </Button>
              )}

              {microsoftEnabled && (
                <Button
                  type="primary"
                  icon={<img src={"/assets/queryfic/microsoft.png"} />}
                  className={styles.socialBtn}
                  onClick={handleMicrosoftLogin}
                >
                  Sign in with microsoft
                </Button>
              )}

              <div className={styles.accountSwitch}>
                <span>{`New to ${config.companyName}?`}</span>
                <span
                  className={styles.accountLink}
                  onClick={() => dispatch(openAuthModal("signup"))}
                >
                  Create an account
                </span>
              </div>
            </div>
          </Col>
        </Row>
      </Content>
      <AuthModal
        open={authOpen}
        onClose={() => dispatch(closeAuthModal())}
        type={authType}
      />
      <FooterPage />
    </Layout>
  );
}

export default Login;
