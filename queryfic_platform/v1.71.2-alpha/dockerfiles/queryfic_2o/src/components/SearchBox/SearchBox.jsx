// import { useState } from "react";
// import { FaSearch } from "react-icons/fa";
// import styles from "./SearchBox.module.css";
// import config from "../../data/config";

// export default function SearchBox({
//   tasks = [],
//   onSubmit = () => {},
//   onQueryChange = () => {},
//   onResetPage = () => {},
//   placeholder = "",
//   maxSuggestions = 5,
// }) {
//   const [searchTerm, setSearchTerm] = useState("");
//   const [suggestions, setSuggestions] = useState([]);

//   const handleBlur = () => {
//     // small delay to allow click on suggestion to register
//     setTimeout(() => setSuggestions([]), 150);
//   };

//   const handleSearchChange = (e) => {
//     const value = e.target.value;
//     setSearchTerm(value);
//     onResetPage(); // parent can pass setCurrentPage(1)
//     onQueryChange(value);

//     if (!value.trim()) {
//       setSuggestions([]);
//       return;
//     }

//     const unique = new Set();
//     const result = [];

//     for (const task of tasks) {
//       if (typeof task.fileName !== "string") continue;

//       const fileLower = task.fileName.toLowerCase();

//       if (fileLower.includes(value.toLowerCase())) {
//         if (!unique.has(fileLower)) {
//           unique.add(fileLower);
//           result.push(task.fileName);
//         }
//       }

//       if (result.length >= maxSuggestions) break;
//     }
//     if (result.length <= 0) result.push(config.noFileFound);
//     setSuggestions(result);
//   };

//   const handleSuggestionClick = (fileName) => {
//     if (!fileName.trim()) {
//       onSubmit([]);
//       return;
//     }
//     setSearchTerm(fileName);
//     setSuggestions([]);

//     const ids = tasks
//       .filter((t) => {
//         const docVal =
//           t && typeof t.fileName === "string" ? t.fileName.toLowerCase() : "";
//         if (!docVal.includes(fileName.trim().toLowerCase())) return false;
//         return true;
//       })
//       .map((t) => t.id?.toString());
//     onSubmit(ids);
//   };

//   return (
//     <div className={styles.searchBox}>
//       <span className={styles.searchLabel}>Search </span>
//       <input
//         type="text"
//         placeholder={placeholder}
//         value={searchTerm}
//         onChange={handleSearchChange}
//         onBlur={handleBlur}
//         autoComplete="off"
//         className={styles.searchInput}
//       />
//       <FaSearch
//         className={styles.searchIcon}
//         onClick={() => handleSuggestionClick(searchTerm)}
//       />
//       {searchTerm?.length > 0 && (
//         <ul className={styles.searchSuggestions}>
//           {suggestions.map((suggetion, index) => (
//             <li
//               key={suggetion + " " + index}
//               onClick={() => handleSuggestionClick(suggetion)}
//               className={styles.searchSuggestionItem}
//             >
//               {suggetion.length >= 20
//                 ? suggetion.slice(0, 20) + "..."
//                 : suggetion}
//             </li>
//           ))}
//         </ul>
//       )}
//     </div>
//   );
// }



import { useState } from "react";
import { FaSearch } from "react-icons/fa";
import styles from "./SearchBox.module.css";

export default function SearchBox({
  tasks = [],
  onSubmit = () => {},
  onQueryChange = () => {},
  onResetPage = () => {},
  placeholder = "",
}) {
  const [searchTerm, setSearchTerm] = useState("");

  const handleSearchChange = (e) => {
    const value = e.target.value;
    setSearchTerm(value);

    onResetPage();
    onQueryChange(value);

    if (!value.trim()) {
      onSubmit([]);
      return;
    }

    const ids = tasks
      .filter((t) => {
        const docVal =
          t && typeof t.fileName === "string"
            ? t.fileName.toLowerCase()
            : "";
        return docVal.includes(value.toLowerCase());
      })
      .map((t) => t.id?.toString());

    onSubmit(ids);
  };

  return (
    <div className={styles.searchBox}>
      <span className={styles.searchLabel}>Search </span>

      <input
        type="text"
        placeholder={placeholder}
        value={searchTerm}
        onChange={handleSearchChange}
        autoComplete="off"
        className={styles.searchInput}
      />

      <FaSearch className={styles.searchIcon} />
    </div>
  );
}