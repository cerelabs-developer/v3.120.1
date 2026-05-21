import React, { useState, useEffect, useRef } from "react";
import "./DataTable.css";
import { CheckSquare, Edit, Trash } from "lucide-react";
import { saveData, loadData, clearData } from "../../utils/indexedDB";
import TabsComponent from "../Tabs/TabsComponent";
import { Button } from "antd";
import { DeleteOutlined, EditOutlined } from "@ant-design/icons";
import { Select, Input } from "antd";
import { ConfigProvider } from "antd";
import { LeftOutlined, RightOutlined } from "@ant-design/icons";

const DataTable = ({
  correctionData,
  searchTerm,
  setSearchTerm,
  onSearchAndPageChange,
  setHasUnsavedChanges,
}) => {
  console.log(correctionData);
  const [tableData, setTableData] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);
  const [activeTab, setActiveTab] = useState("open_issue");

  // Row search select
  const [highlightedRow, setHighlightedRow] = useState(null); // Tracks row selection separately
  const [expandedRows, setExpandedRows] = useState({});
  const rowRefs = useRef({});
  const editableRef = useRef(null);

  const [selectedRows, setSelectedRows] = useState({
    open_issue: [],
    resolved: [],
    rejected: [],
  });

  const rowsPerPage = 5;
  const [tabPages, setTabPages] = useState({
    open_issue: 1,
    resolved: 1,
    rejected: 1,
  });
  const currentPage = tabPages[activeTab] || 1; // Ensure default to page 1 if undefined

  const [filtersByTab, setFiltersByTab] = useState({
    open_issue: { category: "", page: "", location: "" },
    resolved: { category: "", page: "", location: "" },
    rejected: { category: "", page: "", location: "" },
  });

  const currentFilters = filtersByTab[activeTab] || {};
  const {
    category: categoryFilter,
    page: pageFilter,
    location: locationFilter,
  } = currentFilters;

  const [filterValues, setFilterValues] = useState({
    search: "",
    category: "",
    status: "",
  });
  const [isFilterChange, setIsFilterChange] = useState(false);

  // Suggested correction edit
  const [editingRow, setEditingRow] = useState(null);
  const [editValue, setEditValue] = useState("");

  // Tabs Handling
  const [selectedTab, setSelectedTab] = useState(0);
  const issueCounts = {
    open: tableData.filter((row) => row.status === "open_issue").length,
    resolved: tableData.filter((row) => row.status === "resolved").length,
    rejected: tableData.filter((row) => row.status === "rejected").length,
  };

  const tableRef = useRef(null);

  useEffect(() => {
    const handleClickOutside = (event) => {
      if (tableRef.current && !tableRef.current.contains(event.target)) {
        setEditingRow(null); // Exit edit mode
      }
    };

    document.addEventListener("mousedown", handleClickOutside);
    return () => {
      document.removeEventListener("mousedown", handleClickOutside);
    };
  }, []);

  useEffect(() => {
    if (!correctionData) return;

    const initializeData = async () => {
      try {
        const apiData = correctionData.datatable || correctionData;
        if (!Array.isArray(apiData)) {
          throw new Error("Invalid decoded data: Expected an array");
        }
        // Always clear and reload from API
        await clearData();
        let serialCounter = 1;
        const formattedData = apiData.map((pageData, pageIndex) => ({
          id: `${pageIndex}`,
          srNo: serialCounter++,
          page: pageData["Page Number"] ?? "Unknown",
          category: pageData["Category Name"] ?? "Unknown",
          location: pageData["Location"] ?? "Unknown",
          issue: pageData["Issue"] ?? "Unknown",
          correction: pageData["Suggested Correction"] ?? "N/A",
          correctionText: pageData["Correction Text"] ?? "N/A",
          issueText: pageData["Issue Text"] ?? "N/A",
          correctionCategory: pageData["Correction Category"] ?? "N/A",
          issueTextStart: pageData["Issue Text Start"],
          issueTextEnd: pageData["Issue Text End"],
          status: ["resolved", "rejected", "open_issue"].includes(
            pageData.status
          )
            ? pageData.status
            : "open_issue",
          checked: false,
        }));
        // Sort data in ascending order
        formattedData.sort((a, b) => {
          const aPage = parseInt(a.page);
          const bPage = parseInt(b.page);

          // Treat non-numeric or "Unknown" pages as very large so they go to the end
          const aVal = isNaN(aPage) ? Infinity : aPage;
          const bVal = isNaN(bPage) ? Infinity : bPage;

          return aVal - bVal;
        });
        // save data in state after sorting
        setTableData(formattedData);
        await saveData(formattedData); // Always overwrite
      } catch (err) {
        console.error(err);
        setError(err.message);
      } finally {
        setLoading(false);
      }
    };

    initializeData();
  }, [correctionData]);

  useEffect(() => {
    const validPages = new Set(
      tableData
        .filter((row) => !categoryFilter || row.category === categoryFilter)
        .map((row) => String(row.page))
    );
    if (pageFilter && !validPages.has(pageFilter)) {
      setPageFilter(""); // Reset page filter if it's invalid
    }
  }, [categoryFilter, tableData]);

  useEffect(() => {
    const validCategories = new Set(
      tableData
        .filter((row) => !pageFilter || String(row.page) === pageFilter)
        .map((row) => row.category)
    );
    if (categoryFilter && !validCategories.has(categoryFilter)) {
      setCategoryFilter(""); // Reset category filter if it's invalid
    }
  }, [pageFilter, tableData]);

  useEffect(() => {
    const filteredLength = tableData.filter(
      (row) =>
        row.status === activeTab &&
        (categoryFilter ? row.category === categoryFilter : true) &&
        (locationFilter
          ? row.location.toLowerCase().includes(locationFilter.toLowerCase())
          : true) &&
        (pageFilter ? String(row.page) === pageFilter : true)
    ).length;

    const newTotalPages = Math.ceil(filteredLength / rowsPerPage) || 1;
    const currentTabPage = tabPages[activeTab] || 1;

    if (isFilterChange) {
      setTabPages((prev) => ({
        ...prev,
        [activeTab]: 1, // jump to first page when filters change
      }));
      setIsFilterChange(false); // reset flag
    } else if (currentTabPage > newTotalPages) {
      setTabPages((prev) => ({
        ...prev,
        [activeTab]: newTotalPages, // only go back to valid page when data shrinks
      }));
    }
  }, [tableData, categoryFilter, locationFilter, pageFilter, activeTab]);

  useEffect(() => {
    if (editingRow !== null && editableRef.current) {
      const el = editableRef.current;
      el.focus();

      // Optional: place cursor at the end
      const range = document.createRange();
      range.selectNodeContents(el);
      range.collapse(false);
      const sel = window.getSelection();
      sel.removeAllRanges();
      sel.addRange(range);
    }
  }, [editingRow]);

  const updateTableData = async (newData) => {
    setTableData(newData);
    await saveData(newData);

    // Get filtered data count for the active tab
    const filteredDataCount = newData.filter(
      (row) => row.status === activeTab
    ).length;
    const newTotalPages = Math.ceil(filteredDataCount / rowsPerPage);

    setTabPages((prevPages) => ({
      ...prevPages,
      [activeTab]: Math.min(prevPages[activeTab], newTotalPages || 1), // Ensure valid page
    }));
  };

  const handleCheckboxChange = (id) => {
    setSelectedRows((prevSelected) => {
      const updatedTabSelection = prevSelected[activeTab].includes(id)
        ? prevSelected[activeTab].filter((item) => item !== id) // Unselect
        : [...prevSelected[activeTab], id]; // Select

      return { ...prevSelected, [activeTab]: updatedTabSelection };
    });
  };

  const handleSelectAll = () => {
    const allIds = filteredData.map((row) => row.id);
    setSelectedRows((prevSelected) => ({
      ...prevSelected,
      [activeTab]:
        selectedRows[activeTab]?.length === allIds.length ? [] : allIds,
    }));
  };

  const handleReject = async (id = null) => {
    const selectedIds = id ? [id] : selectedRows[activeTab] || [];
    if (selectedIds.length === 0) return;

    const newData = tableData.map((row) =>
      selectedIds.includes(row.id) ? { ...row, status: "rejected" } : row
    );

    await updateTableData(newData);
    setSelectedRows((prev) => ({ ...prev, [activeTab]: [] }));
    if (setHasUnsavedChanges) {
      setHasUnsavedChanges(true);
    }
  };

  const handleAccept = async () => {
    const selectedIds = selectedRows[activeTab] || []; // Get selected rows for active tab
    if (selectedIds.length === 0) return; // Prevent unnecessary updates

    const newData = tableData.map((row) =>
      selectedIds.includes(row.id) ? { ...row, status: "resolved" } : row
    );

    await updateTableData(newData);
    setSelectedRows((prev) => ({ ...prev, [activeTab]: [] })); // Clear selected rows for active tab
    if (setHasUnsavedChanges) {
      setHasUnsavedChanges(true);
    }
  };

  const handleEditDoubleClick = (rowId, value) => {
    setEditingRow(rowId);
    setEditValue(value);
  };

  const handleEditChange = (e) => {
    setEditValue(e.target.value);
  };

  const handleBlur = async (rowId, updatedText) => {
    const originalRow = tableData.find((row) => row.id === rowId);

    // Avoid unnecessary updates or save flags
    if (!originalRow || originalRow.correctionText === updatedText) {
      setEditingRow(null);
      return;
    }

    const newData = tableData.map((row) =>
      row.id === rowId ? { ...row, correctionText: updatedText } : row
    );

    await updateTableData(newData);

    // Set unsaved changes flag ONLY if something changed
    if (setHasUnsavedChanges) {
      setHasUnsavedChanges(true);
    }
    setEditingRow(null);
  };

  const toggleRowSelection = (id, issueText, pageNo) => {
    setSearchTerm(issueText); // Update search term only when clicking row
    setHighlightedRow(id); // Only highlight row, do not modify checkboxes
    onSearchAndPageChange(pageNo);
    console.log("Data Table Page Number:", pageNo);
  };

  const handleTabChange = (newTab) => {
    setSelectedTab(newTab);
    setActiveTab(newTab);
    setIsFilterChange(true);
  };

  const filteredData = tableData.filter(
    (row) =>
      row.status === activeTab &&
      (categoryFilter ? row.category === categoryFilter : true) &&
      (locationFilter
        ? row.location.toLowerCase().includes(locationFilter.toLowerCase())
        : true) &&
      (pageFilter ? String(row.page) === pageFilter : true)
  );

  useEffect(() => {
    if (filteredData.length === 0 && tableData.length > 0) {
      const currentTabData = tableData.filter(
        (row) => row.status === activeTab
      );

      const categoryExistsAnywhere =
        categoryFilter &&
        currentTabData.some((row) => row.category === categoryFilter);

      const pageExistsForCategory =
        categoryFilter &&
        pageFilter &&
        currentTabData.some(
          (row) =>
            row.category === categoryFilter && String(row.page) === pageFilter
        );

      // Case 1: Category still exists but not on selected page → Reset only page
      if (categoryExistsAnywhere && !pageExistsForCategory) {
        setFiltersByTab((prev) => ({
          ...prev,
          [activeTab]: {
            ...prev[activeTab],
            page: "",
          },
        }));
      }

      // Case 2: Category does not exist at all → Reset both filters
      if (!categoryExistsAnywhere) {
        setFiltersByTab((prev) => ({
          ...prev,
          [activeTab]: {
            category: "",
            page: "",
            location: prev[activeTab].location || "",
          },
        }));
      }

      // Case 3: If category exists on current page → do nothing (preserve filters)
    }
  }, [filteredData, tableData, activeTab]);

  const totalPages = Math.ceil(filteredData.length / rowsPerPage);
  const paginatedData = filteredData.slice(
    (currentPage - 1) * rowsPerPage,
    currentPage * rowsPerPage
  );

  const scrollToTopOfTable = () => {
    if (tableRef.current) {
      tableRef.current.scrollIntoView({ behavior: "auto", block: "start" });
    }
  };

  const handleNextPage = () => {
    if (currentPage < totalPages) {
      setTabPages((prevPages) => ({
        ...prevPages,
        [activeTab]: currentPage + 1, // Store new page for current tab
      }));
      scrollToTopOfTable();
    }
  };

  const handlePrevPage = () => {
    if (currentPage > 1) {
      setTabPages((prevPages) => ({
        ...prevPages,
        [activeTab]: currentPage - 1, // Store new page for current tab
      }));
      scrollToTopOfTable();
    }
  };

  const handleCategoryChange = (e) => {
    setFiltersByTab((prev) => ({
      ...prev,
      [activeTab]: { ...prev[activeTab], category: e.target.value },
    }));
    setIsFilterChange(true);
  };

  const handlePageFilterChange = (e) => {
    setFiltersByTab((prev) => ({
      ...prev,
      [activeTab]: { ...prev[activeTab], page: e.target.value },
    }));
    setIsFilterChange(true);
  };

  const handleLocationFilterChange = (e) => {
    setFiltersByTab((prev) => ({
      ...prev,
      [activeTab]: { ...prev[activeTab], location: e.target.value },
    }));
    setIsFilterChange(true);
  };

  const toggleExpandRow = (rowId) => {
    setExpandedRows((prev) => ({
      ...prev,
      [rowId]: !prev[rowId],
    }));
  };

  if (loading)
    return (
      <div className="loader-container">
        <div className="dual-ring"></div>
        <p className="loader-text">Loading data...</p>
      </div>
    );

  if (error) return <p>Error: {error}</p>;

  return (
    <div className="table-container">
      {/* <h4>Issue tracker</h4> */}
      {/* Filters */}
      <div className="filter-wrapper">
        <div className="filter-container">
          <label>Filters:</label>
          {/* <select value={categoryFilter} onChange={handleCategoryChange}>
        <option value="">All categories</option>
        {[...new Set(
          tableData
            .filter((row) =>
              row.status === activeTab &&
              (pageFilter ? String(row.page) === pageFilter : true)
            )
            .map((row) => row.category)
        )].map((category) => (
          <option key={category} value={category}>
            {category}
          </option>
        ))}
      </select> */}

          <ConfigProvider
            theme={{
              token: {
                colorTextPlaceholder: "#4e4d4dff",
              },
            }}
          >
            <Select
              value={categoryFilter ?? ""}
              onChange={(value) =>
                handleCategoryChange({ target: { value } })
              }
              className="filter-select"
              style={{ minWidth: 165 }}       
              dropdownMatchSelectWidth={true} 
            >
              <Select.Option value="">All categories</Select.Option>

              {[...new Set(
                tableData
                  .filter(
                    (row) =>
                      row.status === activeTab &&
                      (pageFilter ? String(row.page) === pageFilter : true)
                  )
                  .map((row) => row.category)
              )].map((category) => (
                <Select.Option key={category} value={category}>
                  {category}
                </Select.Option>
              ))}
            </Select>

          </ConfigProvider>

          {/* Page Number Dropdown */}
          {/* <select value={pageFilter} onChange={handlePageFilterChange}>
            <option value="">All pages</option>
            {[
              ...new Set(
                tableData
                  .filter(
                    (row) =>
                      row.status === activeTab &&
                      (categoryFilter ? row.category === categoryFilter : true)
                  )
                  .map((row) => String(row.page))
              ),
            ].map((page) => (
              <option key={page} value={page}>
                {page}
              </option>
            ))}
          </select> */}

          <ConfigProvider
            theme={{
              token: {
                colorTextPlaceholder: "#4e4d4dff",
              },
            }}
          >
          <Select
            value={pageFilter ?? ""}
            onChange={(value) =>
              handlePageFilterChange({ target: { value } })
            }
            className="filter-select"
            style={{ minWidth: 100 }}        
            dropdownMatchSelectWidth={true} 
          >
            <Select.Option value="">All pages</Select.Option>

            {[...new Set(
              tableData
                .filter(
                  (row) =>
                    row.status === activeTab &&
                    (categoryFilter ? row.category === categoryFilter : true)
                )
                .map((row) => String(row.page))
            )].map((page) => (
              <Select.Option key={page} value={page}>
                {page}
              </Select.Option>
            ))}
          </Select>

          </ConfigProvider>

          {/* <input
            type="text"
            placeholder="Filter by section..."
            value={locationFilter}
            onChange={handleLocationFilterChange}
          /> */}
          <Input
            placeholder="Filter by section..."
            value={locationFilter}
            onChange={handleLocationFilterChange}
            className="filter-input"
          />
        </div>
        {selectedRows[activeTab]?.length > 0 && filteredData.length > 0 && (
          <div className="accept-all-btn-container">
            {activeTab !== "resolved" && (
              <Button
                className="accept-all-btn"
                onClick={handleAccept}
                title="Accept selected issues"
              >
                Accept <EditOutlined />
              </Button>
            )}
            {activeTab !== "rejected" && (
              <Button
                className="reject-all-btn"
                onClick={() => handleReject()}
                title="Ignore selected issues"
              >
                Ignore <DeleteOutlined />
              </Button>
            )}
          </div>
        )}
      </div>

      {/* Tabs Component */}
      <TabsComponent
        activeTab={activeTab}
        setActiveTab={handleTabChange}
        issueCounts={{
          open: tableData.filter((row) => row.status === "open_issue").length,
          resolved: tableData.filter((row) => row.status === "resolved").length,
          rejected: tableData.filter((row) => row.status === "rejected").length,
        }}
      />

      {/* Table Wrapper with Scrollable Content */}
      <div className="tab-content">
        <div className="table-scroll">
          <table ref={tableRef}>
            <thead>
              <tr>
                <th>
                  <input
                    type="checkbox"
                    checked={
                      selectedRows[activeTab]?.length > 0 &&
                      selectedRows[activeTab]?.length === filteredData.length
                    }
                    onChange={handleSelectAll}
                    title="Select all"
                  />
                </th>
                <th>Page no.</th>
                <th>Category</th>
                <th>Section</th>
                <th>Issue</th>
                <th>Suggested correction</th>
                <th>Correction text</th>
                {activeTab !== "rejected" && <th>Ignore</th>}
              </tr>
            </thead>
            <tbody>
              {filteredData.length > 0 ? (
                paginatedData.map((row) => (
                  <tr
                    key={row.id}
                    className={highlightedRow === row.id ? "selected-row" : ""}
                    onClick={(e) => {
                      if (e.target.type !== "checkbox") {
                        toggleRowSelection(row.id, row.issueText, row.page); // Only highlights, doesn't check
                      }
                    }}
                  >
                    <td>
                      <input
                        type="checkbox"
                        checked={selectedRows[activeTab]?.includes(row.id)}
                        onChange={(e) => {
                          e.stopPropagation(); // Prevents row click event when clicking checkbox
                          handleCheckboxChange(row.id);
                        }}
                      />
                    </td>
                    <td>{row.page}</td>
                    <td>{row.category}</td>
                    <td>{row.location}</td>
                    <td>{row.issue}</td>
                    <td>{row.correction}</td>
                    <td
                      ref={(el) => {
                        rowRefs.current[row.id] = el;
                      }}
                      className={`editable-cell ${
                        editingRow === row.id ? "editing" : ""
                      }`}
                      onDoubleClick={() => {
                        if (editingRow !== row.id) {
                          handleEditDoubleClick(row.id, row.correctionText);
                        }
                      }}
                    >
                      {editingRow === row.id ? (
                        <div
                          ref={editableRef}
                          contentEditable
                          suppressContentEditableWarning={true}
                          onBlur={(e) =>
                            handleBlur(row.id, e.currentTarget.innerText)
                          }
                          onKeyDown={(e) => {
                            if (e.key === "Enter" && !e.shiftKey) {
                              e.preventDefault();
                              e.currentTarget.blur(); // triggers onBlur
                            }
                          }}
                        >
                          {row.correctionText}
                        </div>
                      ) : (
                        <div>
                          {expandedRows[row.id] ||
                          row.correctionText.length <= 100
                            ? row.correctionText
                            : `${row.correctionText.slice(0, 75)}... `}
                          {row.correctionText.length > 75 && (
                            <span
                              className="read-more"
                              style={{
                                color: "blue",
                                cursor: "pointer",
                                marginLeft: 4,
                              }}
                              onClick={(e) => {
                                e.stopPropagation();

                                const isCollapsing = expandedRows[row.id];
                                toggleExpandRow(row.id);

                                if (isCollapsing) {
                                  setTimeout(() => {
                                    const target = rowRefs.current[row.id];
                                    if (target) {
                                      target.scrollIntoView({
                                        behavior: "smooth",
                                        block: "start",
                                      });
                                    }
                                  }, 100); // Delay to allow collapse animation/render
                                }
                              }}
                            >
                              {expandedRows[row.id]
                                ? " Read less"
                                : " Read more"}
                            </span>
                          )}
                          <span
                            className="edit-icon"
                            onClick={(e) => {
                              e.stopPropagation();
                              handleEditDoubleClick(row.id, row.correctionText);
                            }}
                            title="Edit"
                            style={{ marginLeft: 8 }}
                          >
                            <EditOutlined />
                          </span>
                        </div>
                      )}
                    </td>
                    {activeTab !== "rejected" && (
                      <td>
                        <Button
                          className="reject-btn"
                          title="Ignore suggestion"
                          onClick={() => handleReject(row.id)}
                        >
                          <DeleteOutlined />
                        </Button>
                      </td>
                    )}
                  </tr>
                ))
              ) : (
                <tr>
                  <td
                    colSpan="8"
                    style={{
                      textAlign: "center",
                      padding: "10px",
                      fontWeight: "bold",
                    }}
                  >
                    No matching records found.
                  </td>
                </tr>
              )}
            </tbody>
          </table>
          {/* {totalPages > 1 && (
            <div className="pagination">
             
              <Button
                onClick={handlePrevPage}
                disabled={currentPage === 1}
                icon={<LeftOutlined />}
              />

              {[...Array(totalPages)].map((_, index) => {
                const page = index + 1;
                const isActive = page === currentPage;

                return (
                  <Button
                    key={page}
                    className={`page-btn ${isActive ? "active-page" : ""}`}
                    onClick={() =>
                      setTabPages((prev) => ({
                        ...prev,
                        [activeTab]: page,
                      }))
                    }
                  >
                    {page}
                  </Button>
                );
              })}

              <Button
                onClick={handleNextPage}
                disabled={currentPage === totalPages}
                icon={<RightOutlined />}
              />
            </div>
          )} */}
           {/* Pagination Controls */}
  {totalPages > 1 && (
  <div className="pagination">
    <button onClick={handlePrevPage} disabled={currentPage === 1}>Previous</button>
    <span> Page {currentPage} of {totalPages} </span>
    <button onClick={handleNextPage} disabled={currentPage === totalPages}>Next</button>
  </div>
  )}
        </div>
      </div>
    </div>
  );
};

export default DataTable;
