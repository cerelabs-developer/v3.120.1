import { message, Modal } from "antd";
import styles from "./ConfirmDelete.module.css";

const ConfirmDelete = ({
  title,
  content,
  onConfirm,
  successMessage,
  errorMessage,
}) => {
  Modal.confirm({
    title,
    content,
    centered: true,
    icon: null,
    okText: "Delete",
    cancelText: "Cancel",
    okButtonProps: {
      danger: true,
      className: styles.deleteBtn,
    },
    cancelButtonProps: {
      className: styles.cancelBtn,
    },
    className: styles.confirmModal,
    onOk: async () => {
      try {
        await onConfirm();
        message.success(successMessage);
      } catch (error) {
        message.error(errorMessage);
      }
    },
  });
};

export default ConfirmDelete;
