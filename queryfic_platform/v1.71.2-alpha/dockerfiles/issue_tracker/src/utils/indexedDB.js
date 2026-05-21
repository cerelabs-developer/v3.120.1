// import { openDB } from "idb";

// const DB_NAME = "DataTableDB";
// const STORE_NAME = "tableData";


// const initDB = async () => {
//   return openDB(DB_NAME, 1, {
//     upgrade(db) {
//       if (!db.objectStoreNames.contains(STORE_NAME)) {
//         db.createObjectStore(STORE_NAME, { keyPath: "id" });
//       }
//     },
//   });
// };

// export async function saveCorrectionList(key, data) {
//   const db = await initDB();  
//   const store = db.transaction(STORE_NAME, "readwrite").objectStore(STORE_NAME);
//   await store.put({ id: key, data });
// }

// export async function getCorrectionList(key) {
//   const db = await initDB();
//   const store = db.transaction(STORE_NAME, "readwrite").objectStore(STORE_NAME);
//   await store.put({ id: key, data });
// }

// export const saveData = async (data) => {
//   const db = await initDB();
//   const tx = db.transaction(STORE_NAME, "readwrite");
//   const store = tx.objectStore(STORE_NAME);
//   await store.clear(); // Clear old data before inserting new
//   data.forEach((item) => store.put(item));
//   await tx.done;
// };

// export const loadData = async () => {
//   const db = await initDB();
//   return (await db.getAll(STORE_NAME)) || [];
// };

// export const clearData = async () => {
//   const db = await initDB();
//   const tx = db.transaction(STORE_NAME, "readwrite");
//   await tx.objectStore(STORE_NAME).clear();
//   await tx.done;
// };



import { openDB } from "idb";

const DB_NAME = "DataTableDB";
const STORE_NAME = "tableData";

const initDB = async () => {
  return openDB(DB_NAME, 1, {
    upgrade(db) {
      if (!db.objectStoreNames.contains(STORE_NAME)) {
        db.createObjectStore(STORE_NAME, { keyPath: "id" });
      }
    },
  });
};

export async function saveCorrectionList(key, data) {
  const db = await initDB();  
  const store = db.transaction(STORE_NAME, "readwrite").objectStore(STORE_NAME);
  await store.put({ id: key, data });
}

export async function getCorrectionList(key) {
  const db = await initDB();
  const tx = db.transaction(STORE_NAME, "readonly"); // Use readonly for reading
  const store = tx.objectStore(STORE_NAME);
  const data = await store.get(key); // Corrected to get the data by key
  await tx.done;
  return data;
}

export const saveData = async (data) => {
  const db = await initDB();
  const tx = db.transaction(STORE_NAME, "readwrite");
  const store = tx.objectStore(STORE_NAME);
  await store.clear(); // Clear old data before inserting new
  data.forEach((item) => store.put(item));
  await tx.done;
};

export const loadData = async () => {
  const db = await initDB();
  return (await db.getAll(STORE_NAME)) || [];
};

export const clearData = async () => {
  const db = await initDB();
  const tx = db.transaction(STORE_NAME, "readwrite");
  await tx.objectStore(STORE_NAME).clear();
  await tx.done;
};
