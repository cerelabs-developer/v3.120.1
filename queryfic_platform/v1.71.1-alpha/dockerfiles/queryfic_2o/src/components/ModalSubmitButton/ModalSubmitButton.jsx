import React from "react";
import styles from "./ModalSubmitButton.module.css";

export default function ModalSubmitButton(props) {
  return (
    <>
      <button type="submit" className={styles.submitBtn}>
        {props.isConfirmed ? "Uploading..." : "Submit"}
      </button>
    </>
  );
}
