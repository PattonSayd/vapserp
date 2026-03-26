import { useCallback } from "react";
import { getPrintableValue, getNestedValue } from "@/utils/data-utils"; 

export const useTablePrint = <T extends Record<string, unknown>>(
  columns: Array<{ key: string; title?: string }>,
  tableTitle?: string,
  transformData?: (data: T[]) => T[]
) => {
  const printData = useCallback(
    (dataToPrint: T[]) => {
      const transformedData = transformData
        ? transformData(dataToPrint)
        : dataToPrint;

      let tableHtml = "<table><thead><tr>";

      columns.forEach((col) => {
        tableHtml += `<th>${col.title || col.key}</th>`;
      });

      tableHtml += "</tr></thead><tbody>";

      transformedData.forEach((row) => {
        tableHtml += "<tr>";
        columns.forEach((col) => {
          const cellValue = getNestedValue(row, col.key);
          tableHtml += `<td>${getPrintableValue(cellValue)}</td>`;
        });
        tableHtml += "</tr>";
      });

      tableHtml += "</tbody></table>";

      const iframe = document.createElement("iframe");
      iframe.style.position = "absolute";
      iframe.style.left = "-9999px";
      document.body.appendChild(iframe);

      const iframeDoc =
        iframe.contentDocument ??
        (iframe.contentWindow?.document as Document);

      iframeDoc.write(`
        <!DOCTYPE html>
        <html>
        <head>
        <title>${tableTitle || "Print"}</title>
        <style>
        body { font-family: Arial, sans-serif; }
        table { width: 100%; border-collapse: collapse; }
        th, td { border: 1px solid #ccc; padding: 8px; text-align: left; }
        th { background-color: #f2f2f2; font-weight: bold; }
        </style>
        </head>
        <body>
        ${tableHtml}
        </body>
        </html>
      `);
      iframeDoc.close();
      iframe.onload = () => {
        iframe.contentWindow?.focus();
        iframe.contentWindow?.print();
        setTimeout(() => document.body.removeChild(iframe), 100);
      };
    },
    [columns, tableTitle, transformData]
  );

  return { printData };
};