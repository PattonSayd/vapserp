import jsPDF from "jspdf";
import * as XLSX from "xlsx";
import { CSVDownload } from "react-csv";
import autoTable from "jspdf-autotable";
import { useState, useCallback } from "react";
import { getPrintableValue, getNestedValue } from "@/utils/data-utils"; 

export const useTableExport = <T extends Record<string, unknown>>(
  columns: Array<{ key: string; title?: string }>,
  transformData?: (data: T[]) => T[]
) => {
  const [csvDownload, setCsvDownload] = useState<{
    data: Record<string, string | number | boolean | null>[];
    headers: string[];
    filename: string;
  } | null>(null);

  const exportToPDF = useCallback(
    async (dataToExport: T[]) => {
      const transformedData = transformData
        ? transformData(dataToExport)
        : dataToExport;
      const doc = new jsPDF();

      try {
        const fontUrl = "/fonts/Roboto-Regular.ttf";
        const response = await fetch(fontUrl);
        if (!response.ok) throw new Error("Failed to fetch font.");
        const fontBytes = await response.arrayBuffer();

        const fontBase64 = Array.from(new Uint8Array(fontBytes))
          .map((b) => String.fromCharCode(b))
          .join("");

        doc.addFileToVFS("Roboto-Regular.ttf", fontBase64);
        doc.addFont("Roboto-Regular.ttf", "Roboto", "normal");
        doc.setFont("Roboto");
      } catch (error) {
        console.error(
          "Could not load custom font, falling back to default.",
          error
        );
        doc.setFont("helvetica");
      }

      const headers = columns.map((col) => col.title || col.key);
      const data = transformedData.map((row) =>
        columns.map((col) => {
          const cellValue = getNestedValue(row, col.key);
          return getPrintableValue(cellValue);
        })
      );

      autoTable(doc, {
        head: [headers],
        body: data,
        styles: { font: "Roboto", fontSize: 10 },
        headStyles: { fillColor: [200, 200, 200] },
      });

      doc.save("export.pdf");
    },
    [columns, transformData]
  );

  const exportToExcel = useCallback(
    (dataToExport: T[]) => {
      const transformedData = transformData
        ? transformData(dataToExport)
        : dataToExport;
      const headers = columns.map((col) => col.title || col.key);
      const dataForExcel = [
        headers,
        ...transformedData.map((row) =>
          columns.map((col) => {
            const cellValue = getNestedValue(row, col.key);
            return getPrintableValue(cellValue);
          })
        ),
      ];
      const worksheet = XLSX.utils.aoa_to_sheet(dataForExcel);
      const workbook = XLSX.utils.book_new();
      XLSX.utils.book_append_sheet(workbook, worksheet, "Data");
      XLSX.writeFile(workbook, "export.xlsx");
    },
    [columns, transformData]
  );

  const exportToCSV = useCallback(
    (dataToExport: T[]) => {
      const transformedData = transformData
        ? transformData(dataToExport)
        : dataToExport;
      const data = transformedData.map((row) => {
        const flattenedRow: Record<string, string> = {};
        columns.forEach((col) => {
          const cellValue = getNestedValue(row, col.key);
          flattenedRow[col.key] = getPrintableValue(cellValue);
        });
        return flattenedRow;
      });

      const csvHeaders = columns.map((col) => col.key);

      setCsvDownload({
        data: data,
        headers: csvHeaders,
        filename: "export.csv",
      });
    },
    [columns, transformData]
  );

  const handleExport = useCallback(
    (format: "pdf" | "csv" | "excel", data: T[]) => {
      switch (format) {
        case "pdf":
          exportToPDF(data);
          break;
        case "csv":
          exportToCSV(data);
          break;
        case "excel":
          exportToExcel(data);
          break;
      }
    },
    [exportToPDF, exportToCSV, exportToExcel]
  );

  const CSVDownloadComponent = csvDownload ? (
    <CSVDownload
      headers={csvDownload.headers}
      data={csvDownload.data}
      filename={csvDownload.filename}
      target="_blank"
    />
  ) : null;

  return {
    handleExport,
    CSVDownloadComponent,
  };
};