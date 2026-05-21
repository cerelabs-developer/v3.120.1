import { useState, useEffect } from "react";
import styles from "./FilterByDateModal.module.css";
import DatePicker from "react-datepicker";
import "react-datepicker/dist/react-datepicker.css";

export default function FilterByDateModal({
  isOpen,
  onClose,
  tasks = [],
  onApply,
}) {
  const [preset, setPreset] = useState("custom");
  const [startValue, setStartValue] = useState("");
  const [endValue, setEndValue] = useState("");
  const [docFilter, setDocFilter] = useState("");
  const [toolFilter, setToolFilter] = useState("");
  const [error, setError] = useState("");

  const [inputsDisabled, setInputsDisabled] = useState(preset !== "custom");

  useEffect(() => {
    if (!isOpen) {
      setPreset("custom");
      setStartValue("");
      setEndValue("");
      setDocFilter("");
      setToolFilter("");
      setError("");
    } else {
      setPreset("custom");
    }
  }, [isOpen]);

  function pad(n) {
    return String(n).padStart(2, "0");
  }

  function toLocalInputFormat(d) {
    const year = d.getFullYear();
    const month = pad(d.getMonth() + 1);
    const day = pad(d.getDate());
    const hour = pad(d.getHours());
    const minute = pad(d.getMinutes());
    return `${year}-${month}-${day}T${hour}:${minute}`;
  }

  function applyPreset(p) {
    const now = new Date();
    let start, end;
    if (p === "today") {
      start = new Date(
        now.getFullYear(),
        now.getMonth(),
        now.getDate(),
        0,
        0,
        0,
      );
      end = now;
    } else if (p === "last7") {
      end = now;
      start = new Date(now.getTime() - 7 * 24 * 60 * 60 * 1000);
    } else if (p === "last30") {
      end = now;
      start = new Date(now.getTime() - 30 * 24 * 60 * 60 * 1000);
    } else {
      return;
    }
    setStartValue(toLocalInputFormat(start));
    setEndValue(toLocalInputFormat(end));
  }

  useEffect(() => {
    if (preset === "custom" || !preset) {
      setInputsDisabled(false);
      return;
    }
    setInputsDisabled(true);
    applyPreset(preset);
  }, [preset]);

  function inputToDate(value) {
    if (!value) return null;
    const d = new Date(value);
    return isNaN(d.getTime()) ? null : d;
  }

  function handleSubmit(e) {
    e.preventDefault();
    setError("");
    const startDate = inputToDate(startValue);
    const endDate = inputToDate(endValue);

    if (startDate && endDate && startDate > endDate) {
      setError("Start date/time must be before end date/time.");
      return;
    }

    const noDateRange = !startDate && !endDate;
    const noTextFilters = !docFilter.trim() && !toolFilter.trim();
    if (noDateRange && noTextFilters) {
      onApply?.([]);
      onClose?.();
      return;
    }

    const filtered = tasks
      .filter((t) => {
        if (!noDateRange) {
          const possibleDateFields = [
            "startTime",
            "startedAt",
            "date",
            "timestamp",
            "time",
          ];
          let taskDate = null;
          for (const f of possibleDateFields) {
            if (t && t[f]) {
              const d = new Date(t[f]);
              if (!isNaN(d.getTime())) {
                taskDate = d;
                break;
              }
            }
          }
          if (!taskDate) return false;

          const ts = taskDate.getTime();
          if (startDate && ts < startDate.getTime()) return false;
          if (endDate && ts > endDate.getTime()) return false;
        }
        if (docFilter.trim()) {
          const docVal =
            t && typeof t.fileName === "string" ? t.fileName.toLowerCase() : "";
          if (!docVal.includes(docFilter.trim().toLowerCase())) return false;
        }

        if (toolFilter.trim()) {
          const toolVal =
            t && typeof t.taskName === "string" ? t.taskName.toLowerCase() : "";
          if (!toolVal.includes(toolFilter.trim().toLowerCase())) return false;
        }

        return true;
      })
      .map((t) => t.id?.toString());
    onApply?.(filtered);
    onClose?.();
  }

  function handleClear() {
    setPreset("custom");
    setStartValue("");
    setEndValue("");
    setDocFilter("");
    setToolFilter("");
    setError("");
    onApply?.([]);
  }

  if (!isOpen) return null;

  const startDateObj = startValue ? new Date(startValue) : null;
  const endDateObj = endValue ? new Date(endValue) : null;

  return (
    <div className={styles.modalOverlay}>
      <div className={styles.modalContent}>
        <div className={styles.modalHeader}>
          <h2 className={styles.filterModalTitle}>Filter tasks</h2>
          <button
            type="button"
            className={styles.clearBtn}
            onClick={handleClear}
          >
            Clear
          </button>
        </div>

        <form onSubmit={handleSubmit} className={styles.filterForm}>
          <div className={styles.presetRow}>
            <label className={styles.presetLabel}>
              <input
                type="radio"
                name="preset"
                checked={preset === "today"}
                onChange={() => setPreset("today")}
              />
              <span>Today</span>
            </label>

            <label className={styles.presetLabel}>
              <input
                type="radio"
                name="preset"
                checked={preset === "last7"}
                onChange={() => setPreset("last7")}
              />
              <span>Last 7 days</span>
            </label>

            <label className={styles.presetLabel}>
              <input
                type="radio"
                name="preset"
                checked={preset === "last30"}
                onChange={() => setPreset("last30")}
              />
              <span>Last 30 days</span>
            </label>
          </div>

          <div className={styles.customRow}>
            <label className={`${styles.presetLabel} ${styles.customRadio}`}>
              <input
                type="radio"
                name="preset"
                checked={preset === "custom"}
                onChange={() => setPreset(preset === "custom" ? "" : "custom")}
              />
              <span>Custom</span>
            </label>

            <div className={styles.datetimePair}>
              <label className={styles.docToolLabel}>
                <span>Start</span>
                <DatePicker
                  selected={startDateObj}
                  onChange={(date) =>
                    setStartValue(date ? toLocalInputFormat(date) : "")
                  }
                  showTimeSelect
                  timeIntervals={5}
                  dateFormat="yyyy-MM-dd HH:mm"
                  disabled={inputsDisabled}
                  className={`${styles.datepickerInput} ${
                    inputsDisabled ? styles.inputDisabled : ""
                  }`}
                  placeholderText="Select start"
                />
              </label>

              <label className={styles.docToolLabel}>
                <span>End</span>
                <DatePicker
                  selected={endDateObj}
                  onChange={(date) =>
                    setEndValue(date ? toLocalInputFormat(date) : "")
                  }
                  showTimeSelect
                  timeIntervals={5}
                  dateFormat="yyyy-MM-dd HH:mm"
                  disabled={inputsDisabled}
                  className={`react-datepicker-input ${inputsDisabled ? `${styles.inputDisabled}` : ""}`}
                  placeholderText="Select end"
                />
              </label>
            </div>
          </div>

          <div className={styles.docToolRow}>
            <label className={`${styles.docToolLabel} ${styles.labelFirst}`}>
              <span>Document</span>
              <input
                type="text"
                value={docFilter}
                onChange={(e) => setDocFilter(e.target.value)}
                placeholder="Document name"
              />
            </label>

            <label className={styles.docToolLabel}>
              <span>Tool</span>
              <input
                type="text"
                value={toolFilter}
                onChange={(e) => setToolFilter(e.target.value)}
                placeholder="Tool name"
              />
            </label>
          </div>

          {error && <p className={styles.errorText}>{error}</p>}

          <div className={styles.actionsRow}>
            <div className={styles.actionsLeft}>
              <button
                type="button"
                className={styles.cancelBtn}
                onClick={onClose}
              >
                Cancel
              </button>
            </div>
            <div className={styles.actionsRight}>
              <button type="submit" className={styles.applyBtn}>
                Apply filter
              </button>
            </div>
          </div>
        </form>
      </div>
    </div>
  );
}
