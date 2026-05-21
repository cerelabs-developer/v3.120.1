import React, { useState } from "react";
import { FaKey } from "react-icons/fa";
import { Modal, Form, Input, Button, message } from "antd";
import { useSelector } from "react-redux";
import CryptoJS from "crypto-js";
import config from "../../data/config";
import styles from "./ChangePasswordModal.module.css";

function ChangePasswordModal({ open, onClose }) {
  const [form] = Form.useForm();

  const session = useSelector((state) => state.session.user);

  const [loading, setLoading] = useState(false);

  /* ================= AES ================= */

  const aesEncrypt = (text) => {
    const key = CryptoJS.enc.Utf8.parse(config.aesKey);

    return CryptoJS.AES.encrypt(text, key, {
      mode: CryptoJS.mode.ECB,
      padding: CryptoJS.pad.Pkcs7,
    }).toString();
  };

  /* ================= SUBMIT ================= */

  const handleSubmit = async (values) => {
    const { currentPassword, newPassword, confirmPassword } = values;

    if (currentPassword === newPassword) {
      return message.error("New password cannot be same as current password");
    }

    if (newPassword !== confirmPassword) {
      return message.error("New password and confirm password must match");
    }

    setLoading(true);

    try {
      const payload = {
        username: session.username,
        Currentpassword: aesEncrypt(currentPassword),
        Newpassword: aesEncrypt(newPassword),
      };

      const response = await fetch(`${config.AUTH}/ChangePasswordV2`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(payload),
      });

      const data = await response.json();

      if (data.cIntResponseStatus === 201) {
        message.success("Password updated successfully");
        form.resetFields();
        onClose();
      } else {
        message.error(data.cStrResponseMessage || "Password update failed");
      }
    } catch (err) {
      console.error(err);
      message.error("Something went wrong");
    }

    setLoading(false);
  };

  return (
    <Modal
      open={open}
      title={
        <span className={styles.modalTitle}>
          <FaKey style={{ marginRight: 13 }} />
          Change Password
        </span>
      }
      footer={null}
      width={380}
      centered
      onCancel={() => {
        form.resetFields();
        onClose();
      }}
      destroyOnHidden
      className={styles.changePasswordModal}
    >
      <Form
        layout="vertical"
        form={form}
        onFinish={handleSubmit}
        autoComplete="off"
      >
        <Form.Item
          label="Current Password"
          name="currentPassword"
          rules={[{ required: true, message: "Enter current password" }]}
        >
          {/* Hidden fields to catch the autofill */}
          <input
            type="password"
            name="fake_password"
            style={{ display: "none" }}
          />
          <Input.Password className={styles.input} autoComplete="off" />
        </Form.Item>

        <Form.Item
          label="New Password"
          name="newPassword"
          rules={[{ required: true, message: "Enter new password" }]}
        >
          <Input.Password className={styles.input} autoComplete="off" />
        </Form.Item>

        <Form.Item
          label="Confirm New Password"
          name="confirmPassword"
          rules={[{ required: true, message: "Confirm new password" }]}
        >
          <Input.Password className={styles.input} autoComplete="off" />
        </Form.Item>

        <Button
          type="primary"
          htmlType="submit"
          loading={loading}
          block
          className={styles.submitBtn}
        >
          Change Password
        </Button>
      </Form>
    </Modal>
  );
}

export default ChangePasswordModal;
