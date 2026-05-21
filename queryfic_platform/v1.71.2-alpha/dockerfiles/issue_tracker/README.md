# issue-tracker

## Welcome to issue-tracker 


## Description
> This is an react component issue tracker of Queryfic for Hygiene check correction.

## Features
**Issue Tracker Table:** Displays all issues in a tabular format with options to filter and sort.

**Filtering:** Allows users to filter issues based on category, page number, and section.

**Tabs:** Enables sorting of issues by category using tabs.

**Pagination:** Supports navigation through multiple pages of issues.

**Accept/Reject Buttons:** Lets users accept or reject individual issues.

**Preview:** Provides a PDF preview with issue highlighting and navigation controls.

**Save Draft:** Saves current progress and checked corrections for later access.

**Finish:** Submits the final list of corrections.

**Search and Highlight:** Clicking a row in the correction list highlights and navigates to the corresponding issue in the PDF viewer.

---

## Dependencies

This project uses the following dependencies:

| Package                              | Version    | Description |
|--------------------------------------|-----------|-------------|
| `@mui/material`                      | ^7.0.1    | Material UI components |
| `@mui/icons-material`                | ^7.0.1    | MUI icon library |
| `@react-pdf-viewer/core`             | ^3.12.0   | Core PDF viewer functionality |
| `@react-pdf-viewer/default-layout`   | ^3.12.0   | Default layout for the PDF viewer |
| `@react-pdf-viewer/highlight`        | ^3.12.0   | Highlighting functionality for PDFs |
| `@react-pdf-viewer/search`           | ^3.12.0   | Search feature for PDFs |
| `@react-pdf-viewer/toolbar`          | ^3.12.0   | Toolbar for PDF viewer |
| `axios`                              | ^1.8.2    | HTTP client for API requests |
| `bootstrap`                          | ^5.3.3    | Bootstrap framework for UI styling |
| `idb`                                | ^8.0.2    | IndexedDB wrapper for local storage |
| `lucide-react`                       | ^0.479.0  | React icon library |
| `pdfjs-dist`                         | ^3.11.174 | PDF.js library for PDF rendering |
| `react`                              | ^19.0.0   | React framework |
| `react-bootstrap`                    | ^2.10.9   | React components for Bootstrap |
| `react-dom`                          | ^19.0.0   | React DOM rendering |
| `react-fontawesome`                  | ^1.7.1    | Font Awesome icons for React |
| `react-icons`                        | ^5.5.0    | Various icon libraries for React |
| `react-pdf`                          | ^8.0.0    | React component for PDF rendering |
| `react-router-dom`                   | ^7.3.0    | Routing for React applications |

--- 

## Install

```sh
npm install .
```

## Author

👤 **Charudatt Palvi**

## License

[![Version](https://img.shields.io/npm/v/issue-tracker.svg)](https://www.npmjs.com/package/issue-tracker)
[![License: Cere Labs Pvt. Ltd.](https://img.shields.io/badge/License-Cere Labs Pvt. Ltd.-yellow.svg)](#)

## Show your support

Give a ⭐️ if this project helped you!

---

## changelog

### v1.3.0
```text
1. Added Dark Theme
```


### v1.2.0
```text
1. Added download button to download the save draft corrected odt file.
2. Save Draft button will remain disabled until any changes done in the table.
3. Download button will remain disabled if the status of task context key is disabled and vise versa.
4. Correction text column cell - Go to next line in that cell by pressing "Shift + Enter".
5. Entries in table will be sorted in ascending order.
6. Renamed Cancel button to Close button.
```


### v1.1.0
```text
1. Filter section changed to be depended on each other and tabs bug fix.
2. Correction Text column editable cell changed from <textarea> to contentEditable.
3. Bug fixes.
```

### v1.0.1
```text
1. Correction category bug fix.
```

### v1.0.0
```text
1. Initial release
```

***
