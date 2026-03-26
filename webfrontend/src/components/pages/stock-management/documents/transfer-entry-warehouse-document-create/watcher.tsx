// import React, { memo, useEffect, useState } from "react";
// import GenericModal from "@/components/common/modal/generic-modal";
// import { ISelectedProductForTransferEntry } from "@/types/api/document/transfer-entry-warehouse-document";
// import { getColorGroupById } from "@/services/stock-management/color-group-definition-card";
// import { getSizeGroupById } from "@/services/stock-management/size-group-definition-card";
// import DataGrid from "@/components/common/data-grid";
// import { colorTableColumns, singleColumnTable } from "@/consts/table-columns";

// interface IProps {
//   openModal: boolean;
//   activeRow: ISelectedProductForTransferEntry | null;
//   setActiveRow: React.Dispatch<
//     React.SetStateAction<ISelectedProductForTransferEntry | null>
//   >;
//   selectedProducts: ISelectedProductForTransferEntry[];
//   setOpenModal: React.Dispatch<React.SetStateAction<boolean>>;
//   setSelectedProducts: React.Dispatch<
//     React.SetStateAction<ISelectedProductForTransferEntry[]>
//   >;
// }

// const Watcher = ({
//   openModal,
//   setOpenModal,
//   activeRow,
// }: IProps) => {
//   const [colors, setColors] = useState([]);
//   const [sizes, setSizes] = useState([]);

//   useEffect(() => {
//     if (!activeRow?.trackingByColor) {
//       const colorGroupId =
//         activeRow && activeRow.colorGroup && activeRow.colorGroup.id;

//       console.log("id:", colorGroupId);

//       getColorGroupById(colorGroupId || "").then((res) => {
//         if (res.colors.length > 0) {
//           setColors(res.colors);
//         }
//       });
//     }

//     if (activeRow?.trackingBySize) {
//       const sizeGroupId =
//         activeRow && activeRow.sizeGroup && activeRow.sizeGroup.id;
//       getSizeGroupById(sizeGroupId || "").then((res) => {
//         setSizes(res.sizes);
//       });
//     }
//   }, [activeRow]);

//   return (
//     <GenericModal
//       size="xl"
//       open={openModal}
//       setOpenModal={setOpenModal}
//       title="Select items"
//     >
//       <div className="grid grid-cols-2 gap-4">
//         {!activeRow?.trackingByColor && (
//           <DataGrid
//             maxHeight="200px"
//             data={colors}
//             columns={colorTableColumns}
//           />
//         )}
//         {!activeRow?.trackingBySize && (
//           <DataGrid
//             data={sizes}
//             maxHeight="200px"
//             columns={singleColumnTable}
//           />
//         )}
//       </div>
//     </GenericModal>
//   );
// };

// export default memo(Watcher);
