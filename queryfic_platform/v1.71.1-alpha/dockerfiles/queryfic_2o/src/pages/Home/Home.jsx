import { useEffect, useState } from "react";
import { Layout, Row, Col, Dropdown, Typography, Spin } from "antd";

import { useNavigate } from "react-router-dom";
import { useDispatch, useSelector } from "react-redux";

import styles from "./Home.module.css";

import FooterPage from "../../components/Footer/Footer";
import config from "../../data/config";

import { fetchAppsForUser } from "../../utils/apiHelper";
import { clearSession } from "../../store/sessionSlice";
import ChangePasswordModal from "../../components/ChangePasswordModal/ChangePasswordModal";

import { clearChat, setApps, setCurrentApp } from "../../store/chatSlice";
import HeaderComponent from "../../components/Header/Header";
import { authChannel } from "../../utils/helper";
import {setCurrentChat} from "../../store/chatSlice";
const { Header, Content } = Layout;
const { Title } = Typography;

function Home() {
  const navigate = useNavigate();
  const dispatch = useDispatch();

  const session = useSelector((state) => state.session.user);
  const apps = useSelector((state) => state.chat.appList);

  const [loading, setLoading] = useState(true);
  const [passwordModal, setPasswordModal] = useState(false);

  const isSocialLogin =
    session?.authType ||
    "Queryfic" == config?.authType?.Microsoft ||
    session?.authType ||
    "Queryfic" === config?.authType?.Google;
  /* ---------------- Load Apps ---------------- */

  useEffect(() => {
    dispatch(setCurrentChat(null));
    console.log("checking session", session);
    if (!session?.username && !session?.loginName) return;

    const loadApps = async () => {
      try {
        setLoading(true);

        const response = await fetchAppsForUser(
          `${config.APPS}/getApps`,
          session?.loginName || session?.username,
        );

        console.log("checking apps count", response);

        if (response?.cIntResponseStatus === 200) {
          dispatch(setApps(response.cObjResponseData || []));
        }
      } catch (err) {
        console.error("Failed to load apps", err);
      } finally {
        setLoading(false);
      }
    };

    loadApps();
  }, [session]);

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
  /* ---------------- App Click ---------------- */

  const handleAppClick = (app) => {

    dispatch(setCurrentApp(app));
    if (app.App_Type === "Agent") {
      navigate("/home/tasklist");
    }

    if (app.App_Type === "Chatbot") {
      navigate("/home/chatbot");
    }
  };

  /* ---------------- User Menu ---------------- */

  const menuItems = [
    !isSocialLogin && {
      key: "changePassword",
      label: "Change Password",
      onClick: () => setPasswordModal(true),
    },
    {
      key: "logout",
      label: "Sign Out",
      onClick: handleLogout,
    },
  ].filter(Boolean);

  /* ---------------- UI ---------------- */

  return (
    <Layout className={styles.homeLayout}>
      {/* Header */}
      <HeaderComponent
        type="private"
        onChangePassword={() => setPasswordModal(true)}
      />

      {/* Content */}
      <Content className={styles.homeContent}>
        <Title level={4} className={styles.homeTitle}>
          Apps
        </Title>

        {loading ? (
          <div className={styles.loader}>
            <Spin size="large" />
          </div>
        ) : apps?.length === 0 ? (
          <div className={styles.noApps}>
            <h3>No Apps Available</h3>
            <p>Please contact your administrator to get access.</p>
          </div>
        ) : (
          <Row className={styles.appsRow}>
            {apps?.map((app) => (
              <Col key={app.A_Id}>
                <div
                  className={styles.appTile}
                  onClick={() => handleAppClick(app)}
                >
                  {/* Header */}
                  <div className={styles.tileHeader}>
                    <div className={styles.tileIcon}>
                      <img src={app.A_Icon} alt={app.A_Name} />
                    </div>

                    <div className={styles.tileHeading}>
                      <h4>{app.A_Name}</h4>
                      <span>{app.App_Type}</span>
                    </div>
                  </div>

                  {/* Description */}
                  <p className={styles.tileDesc}>{app.A_Description}</p>
                </div>
              </Col>
            ))}
          </Row>
        )}
      </Content>
      <ChangePasswordModal
        open={passwordModal}
        onClose={() => setPasswordModal(false)}
      />
      <FooterPage />
    </Layout>
  );
}

export default Home;
