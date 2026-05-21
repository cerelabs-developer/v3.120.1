import React from "react";
import "./PopUpModal.css"
import { Button } from "antd";

const PopUpModal = ({ isOpen, onClose, onConfirm, message }) => {
  if (!isOpen) return null;

  return (
    <div className="modal-overlay">
      <div className="modal-content">
        <p>{message}</p>
        <div className="modal-buttons">
          <Button className="yes" onClick={onConfirm}>Yes</Button>
          <Button className="no" onClick={onClose}>No</Button>
        </div>
      </div>
    </div>
  );
};

export default PopUpModal;
    