import React from "react";
import "./Footer.css"

const Footer = () => {
    return (
    <div>  
    {/* Fixed Footer */}
        <footer className="footer">   
        A product by Cere Labs Pvt. Ltd. 
        <span> © </span>
        <span>{new Date().getFullYear()}</span> 
        </footer>
        </div>
        )
  };
  
  export default Footer;