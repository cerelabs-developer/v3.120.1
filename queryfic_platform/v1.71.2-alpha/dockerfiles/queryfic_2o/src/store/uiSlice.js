import { createSlice } from "@reduxjs/toolkit";
import config from "../data/config"
const slice = createSlice({
  name: "ui",
  initialState: {
    sidebarCollapsed: config.sidebarClosedToMini,
    mobileDrawerOpen: false,
    authModalOpen: false,
    authModalType: "login",
  },
  reducers: {
    toggleSidebar(state) { state.sidebarCollapsed = !state.sidebarCollapsed },
    setMobileDrawer(state, action) { state.mobileDrawerOpen = action.payload },
    openAuthModal(state, action) {
      state.authModalOpen = true;
      state.authModalType = action.payload || "login";
    },
    closeAuthModal(state) {
      state.authModalOpen = false;
    },
  }
});

export const { toggleSidebar, setMobileDrawer, openAuthModal,
  closeAuthModal, } = slice.actions;
export default slice.reducer;
