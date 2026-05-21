import React, { useState } from "react";
import { BrowserRouter as Router, Route, Routes, Navigate } from "react-router-dom";
import NavBar from "./components/NavBar/NavBar";
import Home from "./components/Home/Home";
import 'antd/dist/reset.css';



function App() {
  const [searchTerm, setSearchTerm] = useState(""); // Search term state

  return (
    <Router>
      <NavBar setSearchTerm={setSearchTerm} />  {/* Pass setSearchTerm to NavBar */}
      <div className="content">
        <Routes>
          <Route path="/" element={<Navigate to="/issue_tracker" />} /> 
          <Route path="/issue_tracker" element={<Home />} />
        </Routes>
      </div>

    </Router>
    
  );
}

export default App;