import React from "react";
import { Tabs, Badge } from "antd";
import "./TabsComponent.css";

const TabsComponent = ({ activeTab, setActiveTab, issueCounts }) => {
  const items = [
    {
      key: "open_issue",
      label: (
        <div className="tab-label">
          Open issues
          {issueCounts.open > 0 && (
            <Badge
              count={issueCounts.open}
              className="circle-indicator open"
            />
          )}
        </div>
      ),
    },
    {
      key: "resolved",
      label: (
        <div className="tab-label">
          Resolved issues
          {issueCounts.resolved > 0 && (
            <Badge
              count={issueCounts.resolved}
              className="circle-indicator resolved"
            />
          )}
        </div>
      ),
    },
    {
      key: "rejected",
      label: (
        <div className="tab-label">
          Ignored issues
          {issueCounts.rejected > 0 && (
            <Badge
              count={issueCounts.rejected}
              className="circle-indicator rejected"
            />
          )}
        </div>
      ),
    },
  ];

  return (
    <div className="tabs-container">
      <Tabs
        activeKey={activeTab}
        onChange={(key) => setActiveTab(key)}
        items={items}
        className="custom-tabs"
      />
    </div>
  );
};

export default TabsComponent;
