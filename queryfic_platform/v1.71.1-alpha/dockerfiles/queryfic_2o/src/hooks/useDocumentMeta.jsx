import { useEffect } from "react";
import { useLocation } from "react-router-dom";
import { useSelector } from "react-redux";
import config from "../data/config";

export function useDocumentMeta() {
  const location = useLocation();

  useEffect(() => {
    if (!config?.appTitle) return;

    const title = getTitleFromPath(location.pathname, config.appTitle);

    document.title = title;

    // favicon
    if (config.favicon) {
      let link =
        document.querySelector("link[rel='icon']") ||
        document.createElement("link");

      link.rel = "icon";
      link.href = config.favicon;
      document.head.appendChild(link);
    }
  }, [location.pathname, config]);
}
const getTitleFromPath = (pathname, appTitle) => {
  if (!pathname || pathname === "/") {
    return appTitle;
  }

  // Split path and take last part
  const parts = pathname.split("/").filter(Boolean);
  const lastPart = parts[parts.length - 1] || "";

  // Convert slug to Title Case
  const formatted = lastPart
    .split("-")
    .map((word) => word.charAt(0).toUpperCase() + word.slice(1))
    .join(" ");

  return `${appTitle} | ${formatted}`;
};
