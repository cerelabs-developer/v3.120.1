import styles from "./DeleteModal.module.css";

const DeleteModal = ({ isOpen, onClose, onConfirm, taskName }) => {
  if (!isOpen) {
    return null;
  }

  return (
    <div className={styles.modalOverlay}>
      <div className={styles.modalContent}>
        <div className={styles.confirmIcon}>!</div>
        <p>
          Do you want to permanently delete the task:{" "}
          <strong>{taskName}</strong>?
        </p>
        <div className={styles.modalActions}>
          <button onClick={onClose}  className={`${styles.btn} ${styles.btnCancel}`}>
            Cancel
          </button>
          <button onClick={onConfirm} className={`${styles.btn} ${styles.btnConfirmDelete}`}>
            Delete
          </button>
        </div>
      </div>
    </div>
  );
};

export default DeleteModal;
