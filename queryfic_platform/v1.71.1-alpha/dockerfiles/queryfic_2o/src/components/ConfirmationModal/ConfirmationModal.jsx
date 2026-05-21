import styles from "./ConfirmationModal.module.css";

const ConfirmationModal = ({ isOpen, onConfirm, onCancel }) => {
  if (!isOpen) return null;

  return (
    <div className={styles.confirmOverlay}>
      <div className={styles.confirmBox}>
        <div className={styles.confirmIcon}>!</div>
        <h1>Do you want to cancel?</h1>
        <p>Any unsaved changes will be lost.</p>
        <div className={styles.confirmActions}>
          <button className={styles.noBtn} onClick={onCancel}>
            No
          </button>
          <button className={styles.yesBtn} onClick={onConfirm}>
            Yes
          </button>
        </div>
      </div>
    </div>
  );
};

export default ConfirmationModal;
