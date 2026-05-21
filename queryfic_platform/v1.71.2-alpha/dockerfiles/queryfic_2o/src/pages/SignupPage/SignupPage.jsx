import { Layout, Row, Col, Typography } from "antd";
import SignupForm from "../../components/SignupForm/SignupForm";
import FooterPage from "../../components/Footer/Footer";
import HeaderComponent from "../../components/Header/Header";
const { Content } = Layout;
const { Title } = Typography;
import styles from "./SignupPage.module.css";

const SignupPage = () => {
  return (
    <Layout className={styles.signupPageLayout}>
      {/* HEADER */}
      <HeaderComponent type="public" />

      {/* BODY */}
      <Content className={styles.signupPageContent}>
        <Row align="middle" justify="center" className={styles.signupPageRow}>
          <Col
            xs={24}
            sm={20}
            md={14}
            lg={10}
            className={styles.signupPageCard}
          >
            <Title level={3} className={styles.signupPageTitle}>
              Create account
            </Title>
            <SignupForm />
          </Col>
        </Row>
      </Content>

      {/* FOOTER */}
      <FooterPage />
    </Layout>
  );
};

export default SignupPage;
