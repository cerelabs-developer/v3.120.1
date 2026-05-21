import { configureStore } from "@reduxjs/toolkit";
import sessionReducer from "./sessionSlice";
import chatReducer from './chatSlice'
import uiReducer from './uiSlice'
import taskReducer from "./taskSlice";
export const store = configureStore({
  reducer: {
    session: sessionReducer,
    chat: chatReducer,
    ui: uiReducer,
    task: taskReducer,

  }
});
