import { createSlice } from "@reduxjs/toolkit";
import { getExpireAt } from "../utils/helper";

const initialState = {
  user: null,
  loaded: false
};

const sessionSlice = createSlice({
  name: "session",
  initialState,
  reducers: {
    // setSession: (state, action) => {
    //   state.user = action.payload;
    //   if (action.payload) {
    //     localStorage.setItem("session", JSON.stringify(action.payload));
    //   }
    // },
    setSession: (state, action) => {
      if (!action.payload) return;

      const session = {
        ...action.payload,
        expiresAt: getExpireAt()
      };

      state.user = session;
      localStorage.setItem("session", JSON.stringify(session));
    },

    clearSession: (state) => {
      state.user = null;
      // localStorage.removeItem("session");
      localStorage.clear();
    },
    // loadSession: (state) => {
    //   const saved = localStorage.getItem("session");
    //   if (saved) {
    //     const session = JSON.parse(saved);
    //     if (Date.now() < session?.expiresAt) {
    //       state.user = session;
    //     } else {
    //       localStorage.removeItem("session");
    //     }
    //   }
    //   state.loaded = true;
    // }
    loadSession: (state) => {
      try {
        const saved = localStorage.getItem("session");

        if (saved) {
          const session = JSON.parse(saved);

          if (session && Date.now() < session?.expiresAt) {
            state.user = session;
          } else {
            localStorage.removeItem("session");
            state.user = null;
          }
        }
      } catch (error) {
        console.error("Invalid session data in storage:", error);
        localStorage.removeItem("session");
        state.user = null;
      }

      state.loaded = true;
    }
  }
});

export const { setSession, clearSession, loadSession } = sessionSlice.actions;
export default sessionSlice.reducer;
