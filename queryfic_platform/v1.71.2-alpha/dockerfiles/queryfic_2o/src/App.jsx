import { useEffect } from "react";
import { useDispatch, useSelector } from "react-redux";
import { Routes, Route, Navigate, useNavigate } from "react-router-dom";
import { useDocumentMeta } from "./hooks/useDocumentMeta";
import { clearSession, loadSession } from "./store/sessionSlice";
import Landing from "./pages/Landing/Landing";
import Login from "./pages/Login/Login";
import Home from "./pages/Home/Home";
import Chat from "./pages/Chat/Chat";
import Tasklist from "./pages/Tasklist/Tasklist";
import { Spin } from "antd";
import SignupPage from "./pages/SignupPage/SignupPage";
import { authChannel } from "./utils/helper";

function App() {
  const dispatch = useDispatch();
  const navigate = useNavigate();
  const { user, loaded } = useSelector((state) => state.session);
  // Session expiry code
  // useEffect(() => {
  //   if (!user) return;
  //   const remaining = user.expiresAt - Date.now();
  //   const logout = () => {
  //     dispatch(clearSession());
  //     localStorage.removeItem("session");
  //     window.location.href = "/login";
  //   };
  //   if (remaining <= 0) {
  //     logout();
  //     return;
  //   }
  //   const timer = setTimeout(logout, remaining);
  //   return () => clearTimeout(timer);
  // }, [user, dispatch]);
  useEffect(() => {
    if (!user) return;

    const MAX_TIMEOUT = 2147483647; // ~24.8 days

    const logout = () => {
      dispatch(clearSession());
      localStorage.removeItem("session");
      navigate("/login");
    };

    const scheduleLogout = () => {
      const remaining = user.expiresAt - Date.now();

      if (remaining <= 0) {
        logout();
        return;
      }

      const nextTimeout = Math.min(remaining, MAX_TIMEOUT);

      const timer = setTimeout(scheduleLogout, nextTimeout);

      return () => clearTimeout(timer);
    };

    const cleanup = scheduleLogout();

    return cleanup;
  }, [user, dispatch]);

  useEffect(() => {
    authChannel.onmessage = (event) => {
      if (event.data === "logout") {
        dispatch(clearSession());
      }

      if (event.data === "login") {
        dispatch(loadSession());
      }
    };
  }, [dispatch]);

  // Keeps browser tab title and favicon in sync with current page
  useDocumentMeta();

  useEffect(() => {
    /* Load session from localStorage */
    dispatch(loadSession());
  }, [dispatch]);

  if (!loaded) return null;

  return (
    <Routes>
      {/* Public Routes */}
      <Route
        path="/"
        element={user ? <Navigate to="/home" replace /> : <Landing />}
      />
      <Route
        path="/login"
        element={user ? <Navigate to="/home" replace /> : <Login />}
      />
      <Route
        path="/signup"
        element={user ? <Navigate to="/home" replace /> : <SignupPage />}
      />
      {/* Protected Routes */}
      <Route
        path="/home"
        element={user ? <Home /> : <Navigate to="/login" replace />}
      />
      <Route
        path="/home/chatbot"
        element={user ? <Chat /> : <Navigate to="/login" replace />}
      />
      <Route
        path="/home/tasklist"
        element={user ? <Tasklist /> : <Navigate to="/login" replace />}
      />

      <Route path="*" element={<Navigate to="/" replace />} />
    </Routes>
  );
}

export default App;
