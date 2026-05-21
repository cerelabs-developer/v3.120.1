import React from "react";
import "./NavBar.css";
import { QUERYFIC_LOGOUT_URL } from "../../config";
import { Dropdown, Breadcrumb } from "antd";
import { HomeOutlined, RightOutlined } from "@ant-design/icons";
import { QUERYFIC_TASKLIST_URL } from "../../config";
import { useSearchParams } from "react-router-dom";

const NavBar = ({ onChangePassword }) => {
  const [searchParams] = useSearchParams();
  const username = searchParams.get("username") || "User";

  const menuItems = [
    {
      key: "change-password",
      label: "Change Password",
      onClick: () => onChangePassword?.(),
    },
    {
      key: "logout",
      label: "Sign Out",
      onClick: () => window.location.replace(QUERYFIC_LOGOUT_URL),
    },
  ];

  return (
    <nav className="navbar">
      <div className="navbar-left">
        <img src="/queryfic_logo.svg" alt="logo" className="navbar-logo" />{" "}
        
      </div>

      <div className="navbar-right">
        {/* Breadcrumb */}
        <Breadcrumb className="navbar-breadcrumb" separator={<RightOutlined />}>
          {/* <Breadcrumb.Item href={QUERYFIC_APPS_HOME}>Home</Breadcrumb.Item> */}
          {/* <Breadcrumb.Item href={QUERYFIC_TASKLIST_URL}>Task List</Breadcrumb.Item>
          <Breadcrumb.Item>Issue Tracker</Breadcrumb.Item> */}

          
          <Breadcrumb.Item>Issue Tracker</Breadcrumb.Item>
        </Breadcrumb>
        <div className="issue-tracker">
          <span className="issuetracker"></span>
        </div>

        {/* PROFILE IMAGE DROPDOWN */}
      
      </div>
    </nav>
  );
};

export default NavBar;
