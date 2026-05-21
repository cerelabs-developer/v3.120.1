import { Layout } from "antd";

import styles from "./Footer.module.css";

import config from "../../data/config";

const { Footer } = Layout;

function FooterPage() {
  // If footer disabled, render nothing
  if (!config.isFooterVisible) return null;

  return <Footer className={styles.footer}>{config.footer}</Footer>;
}

export default FooterPage;
