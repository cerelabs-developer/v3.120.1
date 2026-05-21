import { Layout, Row, Col, Image, Typography } from "antd";
import styles from "./Landing.module.css";
import config from "../../data/config";
import FooterPage from "../../components/Footer/Footer";
import HeaderComponent from "../../components/Header/Header";
import { useNavigate } from "react-router-dom";
import { useState, useEffect } from "react";
import AuthModal from "../../components/AuthModal/AuthModal";
import { useDispatch, useSelector } from "react-redux";
import { closeAuthModal } from "../../store/uiSlice";

const { Content } = Layout;
const { Title } = Typography;

function Landing() {
  const navigate = useNavigate();
  const dispatch = useDispatch();

  const authOpen = useSelector((state) => state.ui.authModalOpen);
  const authType = useSelector((state) => state.ui.authModalType);

  const [animate, setAnimate] = useState(false);

  useEffect(() => {
    setAnimate(true);
  }, []);

  return (
    <Layout className={styles.landingLayout}>
      {/* Header */}
      <HeaderComponent
        type="public"
        showLoginButton
        showSignupButton
        onLoginClick={() => navigate("/login")}
      />

      {/* Content */}
      <Content className={styles.landingContent}>
        <Row align="middle" justify="center" className={styles.landingRow}>
          <Col
            xs={24}
            md={12}
            className={`${styles.landingTextBox} ${
              animate ? styles.textAnimate : ""
            }`}
          >
            <Title level={2}>{config.companyName}</Title>

            <div
              className={styles.landingDescription}
              dangerouslySetInnerHTML={{
                __html: config.landingDescription,
              }}
            />
          </Col>

          <Col
            xs={24}
            md={12}
            className={`${styles.landingImageBox} ${
              animate ? styles.imageAnimate : ""
            }`}
          >
            <Image
              src={config.companyImg}
              preview={false}
              className={styles.landingImage}
            />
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

export default Landing;
