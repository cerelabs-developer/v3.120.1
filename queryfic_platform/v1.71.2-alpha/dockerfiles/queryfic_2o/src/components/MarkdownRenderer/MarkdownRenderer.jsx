import { marked } from "marked";
import DOMPurify from "dompurify";
import styles from "./MarkdownRenderer.module.css";

marked.setOptions({
  gfm: true,
  breaks: true,
  smartLists: true,
  smartypants: false,
});

export default function MarkdownRenderer({ content }) {
  if (!content || typeof content !== "string") return null;

  const cleanHtml = DOMPurify.sanitize(marked.parse(content), {
    USE_PROFILES: { html: true },
    ADD_ATTR: ["target", "rel"],
  });

  return (
    <div
      className={styles.markdownBody}
      dangerouslySetInnerHTML={{ __html: cleanHtml }}
    />
  );
}
