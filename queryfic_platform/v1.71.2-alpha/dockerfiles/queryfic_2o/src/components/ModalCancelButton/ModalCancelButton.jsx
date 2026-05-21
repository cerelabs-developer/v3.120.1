import styles from "./ModalCancelButton.module.css";

export default function ModalCancelButton(props) {
  return (
    <>
      <button
        type="button"
        className={styles.cancelBtn}
        onClick={() => props.onCancel(true)}
      >
        Cancel
      </button>
    </>
  );
}
