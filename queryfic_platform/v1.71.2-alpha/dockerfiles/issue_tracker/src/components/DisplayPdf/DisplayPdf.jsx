import React, { useState, useEffect, useRef } from "react";
import { Worker, Viewer, SpecialZoomLevel } from "@react-pdf-viewer/core";
import { searchPlugin } from "@react-pdf-viewer/search";
import { toolbarPlugin } from "@react-pdf-viewer/toolbar";
import { pageNavigationPlugin } from "@react-pdf-viewer/page-navigation"; 
import "pdfjs-dist/build/pdf.worker.entry";
import "@react-pdf-viewer/core/lib/styles/index.css";
import "@react-pdf-viewer/search/lib/styles/index.css";
import "@react-pdf-viewer/toolbar/lib/styles/index.css";
import "./DisplayPdf.css";
import { ChevronLeft, ChevronRight } from "lucide-react";
import { LeftOutlined, RightOutlined } from "@ant-design/icons";
import { Button } from "antd";

const DisplayPdf = ({ searchTerm, setSearchTerm, pageNo, pdfFile }) => {
  console.log("Display page number pageNO:", pageNo);

  const searchPluginInstance = searchPlugin();
  const { highlight, jumpToMatch, searchFor } = searchPluginInstance;

  const toolbarPluginInstance = toolbarPlugin();


  const pageNavigationPluginInstance = pageNavigationPlugin();
  const { jumpToPage } = pageNavigationPluginInstance;

  const viewerRef = useRef(null);
  const [matchIndex, setMatchIndex] = useState(0);
  const [totalMatches, setTotalMatches] = useState(0);
  const [currentPage, setCurrentPage] = useState(1);
  const [searchResults, setSearchResults] = useState([]);
  const [isPdfLoaded, setIsPdfLoaded] = useState(false);

  useEffect(() => {
    if (searchTerm && pdfFile) {
      const maxSearchTermLength = 500;
      const searchTermProcessed =
        searchTerm.length > maxSearchTermLength
          ? searchTerm.slice(0, maxSearchTermLength)
          : searchTerm;

      highlight(searchTermProcessed);

      setTimeout(() => {
        const highlights = document.querySelectorAll(".rpv-search__highlight");
        const uniqueMatches = Array.from(new Set(highlights));

        setTotalMatches(uniqueMatches.length);
        setSearchResults(uniqueMatches);
        setMatchIndex(0);

        if (uniqueMatches.length > 0) {
          const firstMatch = uniqueMatches[0];
          const page = getPageFromMatch(firstMatch);
          jumpToPage(page - 1); 
          firstMatch.scrollIntoView({ behavior: "smooth", block: "center" });
          firstMatch.classList.add("active-search-result");
          setCurrentPage(page);
        }
      }, 500);
    }
  }, [searchTerm, pdfFile]);

  useEffect(() => {
    if (searchTerm && searchFor) {
      searchFor(searchTerm).then((matches) => {
        setTotalMatches(matches.length);
        setMatchIndex(0);
        if (matches.length > 0) jumpToMatch(0);
      });
    }
  }, [searchTerm, jumpToMatch, searchFor]);


  useEffect(() => {
    if (pageNo != null) {
      jumpToPage(pageNo - 1);
      setCurrentPage(pageNo);
    }
  }, [pageNo, jumpToPage]);

  const getPageFromMatch = (match) => {
    const pageLayer = match.closest(".rpv-core__page-layer");
    return pageLayer
      ? parseInt(pageLayer.getAttribute("data-page-number")) || 1
      : 1;
  };

  const goToPreviousMatch = () => {
    if (matchIndex > 0) {
      const newIndex = matchIndex - 2;
      if (!searchResults[newIndex]) return;
      const page = getPageFromMatch(searchResults[newIndex]);

      jumpToPage(page - 1);
      setMatchIndex(newIndex);
      jumpToMatch(newIndex);
    }
  };

  const goToNextMatch = () => {
    if (matchIndex < totalMatches - 1) {
      const newIndex = matchIndex + 2;
      if (!searchResults[newIndex]) return;
      const page = getPageFromMatch(searchResults[newIndex]);

      jumpToPage(page - 1);
      setMatchIndex(newIndex);
      jumpToMatch(newIndex);
    }
  };

  return (
    <div className="pdf-container">
      <div className="pdf-preview">
        <div className="custom-toolbar">
          <toolbarPluginInstance.Toolbar>
            {(props) => {
              const { Zoom, ZoomIn, ZoomOut } = props;
              return (
                <div className="toolbar-container">
                  <div className="toolbar-left">
                    <ZoomOut />
                    <Zoom>
                      {(zoomProps) => (
                        <span className="zoom-percentage">
                          {Math.round(zoomProps.scale * 100)}%
                        </span>
                      )}
                    </Zoom>
                    <ZoomIn />
                  </div>
                  <h6 className="toolbar-title">Preview</h6>

                  {searchTerm && (
                    <div className="toolbar-right">
                      <Button
                        type="text"
                        icon={<LeftOutlined />}
                        onClick={goToPreviousMatch}
                        disabled={totalMatches === 0}
                      />

                      <span className="search-navigation-span">
                        {totalMatches > 0
                          ? `${matchIndex / 2 + 1} of ${totalMatches / 2}`
                          : "0"}
                      </span>

                      <Button
                        type="text"
                        icon={<RightOutlined />}
                        onClick={goToNextMatch}
                        disabled={totalMatches === 0}
                      />
                    </div>
                  )}
                </div>
              );
            }}
          </toolbarPluginInstance.Toolbar>
        </div>

        <div className="pdf-viewer-container">
          {pdfFile ? (
            <Worker workerUrl="https://cdnjs.cloudflare.com/ajax/libs/pdf.js/3.11.174/pdf.worker.min.js">
              <Viewer
                ref={viewerRef}
                fileUrl={pdfFile}
                plugins={[
                  searchPluginInstance,
                  toolbarPluginInstance,
                  pageNavigationPluginInstance, 
                ]}
                defaultScale={SpecialZoomLevel.PageWidth}
                initialPage={currentPage - 1}
              />
            </Worker>
          ) : (
            <div>Loading PDF...</div>
          )}
        </div>
      </div>
    </div>
  );
};

export default DisplayPdf;

