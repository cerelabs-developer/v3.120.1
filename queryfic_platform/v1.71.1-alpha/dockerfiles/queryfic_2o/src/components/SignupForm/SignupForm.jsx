import { useState, useEffect } from "react";
import { Form, Input, Button, Row, Col, ConfigProvider } from "antd";
import {
  signup,
  fetchAuthButtons,
  fetchAppsForUser,
} from "../../utils/apiHelper";
import { setApps } from "../../store/chatSlice";
import { useDispatch, useSelector } from "react-redux";
import { useNavigate } from "react-router-dom";
import { v4 as uuidv4 } from "uuid";
import moment from "moment";
import { setSession } from "../../store/sessionSlice";
import { navigateSingleApp } from "../../utils/helper";
import config from "../../data/config";
import styles from "./SignupForm.module.css";
import { closeAuthModal } from "../../store/uiSlice";

const SignupForm = () => {
  const dispatch = useDispatch();
  const navigate = useNavigate();
  const [form] = Form.useForm();
  const [loading, setLoading] = useState(false);
  const [registrationType, setRegistrationType] = useState("Queryfic");
  const [emailReadonly, setEmailReadonly] = useState(false);

  const [microsoftEnabled, setMicrosoftEnabled] = useState(false);
  const [googleEnabled, setGoogleEnabled] = useState(false);
  useEffect(() => {
    if (!config) return;

    const loadButtons = async () => {
      try {
        const data = await fetchAuthButtons(`${config.AUTH}/get_rows`);

        if (data.cIntResponseStatus === 200) {
          const rows = data.cObjResponseData;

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

  const handleMicrosoftLogin = () => {
    window.location.href = `${config.AUTH_REDIRECT_URL}/microsoft/login?flow=signin`;
  };
  /* ===== Submit Handler ===== */
  const handleSubmit = async (values) => {
    try {
      setLoading(true);

      const payload = {
        UH_FirstName: values.firstName,
        UH_LastName: values.lastName,
        UH_LoginExpiryDateTime: (values.expiry || moment())
          .clone()
          .add(config.signupDetail.Expiry_Year, "year")
          .format("YYYY-MM-DD HH:mm:ss"),
        OH_Name: config.signupDetail.Organization_Name,
        UH_LoginName: values.loginName,
        UH_Roles: config.signupDetail.Role,
        UH_Code: values.loginName + uuidv4() || values.userCode,
        UH_UserEmailId: values.email,
        RT_Name: config.authType.Queryfic || values.registrationType,
        UH_LoginPassword: values.password,
      };

      const sessionData = await signup(payload, config.authType.Queryfic);

      dispatch(setSession(sessionData));

      const response = await fetchAppsForUser(
        `${config.APPS}/getApps`,
        sessionData.loginName,
      );

      if (response.cIntResponseStatus === 200) {
        const appList = response.cObjResponseData || [];
        dispatch(setApps(appList));
        appList.length > 1
          ? navigate("/home", { replace: true })
          : navigateSingleApp(navigate, appList[0]);
        return;
      }
    } catch (err) {
      console.error(err, "Error in handleSubmit");
    } finally {
      setLoading(false);
    }
  };

  return (
    <ConfigProvider
      theme={{
        token: {
          colorPrimary: "#3a3a3a",
          colorPrimaryHover: "#3a3a3a",
          colorBgContainer: "#1f1f1f",
          colorBorder: "#3a3a3a",
          colorText: "#ffffff",
          controlOutline: "none",
        },
        components: {
          Select: {
            selectorBg: "#1f1f1f",
            optionActiveBg: "#2a2a2a",
            optionSelectedBg: "#2a2a2a",
            optionSelectedColor: "#ffffff",
            multipleItemBg: "#2a2a2a",
            multipleItemBorderColor: "#3a3a3a",
            multipleItemColor: "#ffffff",
            colorBgElevated: "#1f1f1f",
          },
          DatePicker: {
            colorBgContainer: "#1f1f1f",
            colorBgElevated: "#1f1f1f",
            cellHoverBg: "#2a2a2a",
            cellActiveWithRangeBg: "#2a2a2a",
            cellRangeBorderColor: "#3a3a3a",
            cellActiveBg: "#2a2a2a",
            cellSelectedBg: "#2a2a2a",
            cellTextColor: "#ffffff",
            cellTextDisabledColor: "#6b7280",
            controlItemBgHover: "#2a2a2a",
          },
        },
      }}
    >
      <Form
        layout="vertical"
        className={styles.signupForm}
        initialValues={{
          registrationType: "Queryfic",
        }}
        form={form}
        onFinish={handleSubmit}
      >
        {/* Hidden autofill traps */}
        <input
          type="text"
          name="fake_username"
          autoComplete="username"
          style={{ display: "none" }}
        />

        <input
          type="password"
          name="fake_password"
          autoComplete="new-password"
          style={{ display: "none" }}
        />
        <Row gutter={16}>
          <Col md={12}>
            <Form.Item
              label="First name"
              name="firstName"
              rules={[{ required: true }]}
            >
              <Input className={styles.signupInput} autoComplete="off" />
            </Form.Item>
          </Col>
          <Col md={12}>
            <Form.Item
              label="Last name"
              name="lastName"
              rules={[{ required: true }]}
            >
              <Input className={styles.signupInput} autoComplete="off" />
            </Form.Item>
          </Col>
        </Row>

        <Row gutter={16}>
          <Col md={12}>
            <Form.Item
              label="Username"
              name="loginName"
              rules={[{ required: true }]}
            >
              <Input className={styles.signupInput} autoComplete="off" />
            </Form.Item>
          </Col>
          <Col md={12}>
            <Form.Item
              label="Email"
              name="email"
              rules={[
                { required: true },
                { type: "email", message: "Invalid email" },
              ]}
            >
              <Input
                readOnly={emailReadonly}
                className={styles.signupInput}
                autoComplete="off"
              />
            </Form.Item>
          </Col>
        </Row>
        {registrationType === "Queryfic" && (
          <Row gutter={16}>
            <Col md={12}>
              <Form.Item
                label="Password"
                name="password"
                rules={[
                  { required: true, message: "Password required" },
                  { min: 6, message: "Minimum 6 characters" },
                ]}
              >
                <Input.Password
                  className={styles.signupInput}
                  autoComplete="off"
                />
              </Form.Item>
            </Col>

            <Col md={12}>
              <Form.Item
                label="Confirm password"
                name="confirmPassword"
                dependencies={["password"]}
                rules={[
                  { required: true },
                  ({ getFieldValue }) => ({
                    validator(_, value) {
                      if (!value || getFieldValue("password") === value) {
                        return Promise.resolve();
                      }
                      return Promise.reject(
                        new Error("Passwords do not match"),
                      );
                    },
                  }),
                ]}
              >
                <Input.Password
                  className={styles.signupInput}
                  autoComplete="off"
                />
              </Form.Item>
            </Col>
          </Row>
        )}
        <Row gutter={[24, 10]}>
          <Col span={24}>
            <Button
              type="primary"
              className={styles.signupButton}
              htmlType="submit"
              loading={loading}
              block
            >
              Sign up
            </Button>
          </Col>
        </Row>
        <div className={styles.accountSwitch}>
          <span>Already have an account?</span>
          <span
            className={styles.accountLink}
            onClick={() => navigate("/login")}
          >
            Login
          </span>
        </div>
      </Form>
    </ConfigProvider>
  );
};

export default SignupForm;
