import { createSlice } from "@reduxjs/toolkit";

const taskSlice = createSlice({
  name: "task",
  initialState: {
    currentTask: null,
    task_details: [],
    isTaskModalOpen: false,
  },
  reducers: {
    setCurrentTask: (state, action) => {
      state.currentTask = action.payload;
      state.isTaskModalOpen = true; 
    },

    closeTaskModal: (state) => {
      state.isTaskModalOpen = false;
      state.currentTask = null;
    },
    setTaskDetails: (state, action) => {
      state.task_details = action.payload;

    },

    clearTaskDetails: (state) => {
      state.task_details = [];
    },
  },
});

export const { setCurrentTask, clearCurrentTask, setTaskDetails, clearTaskDetails } = taskSlice.actions;
export default taskSlice.reducer;