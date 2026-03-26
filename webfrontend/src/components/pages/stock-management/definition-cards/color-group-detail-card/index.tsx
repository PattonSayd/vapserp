"use client";
import React, { useCallback, useState } from "react";
import ColorGroupList from "./color-group-list";
import ColorGroupModal from "./color-group-modal";
import DataGrid from "@/components/common/data-grid";
import { IFilter, IStockItem } from "@/types/api/stock-management";
import { colorTableColumns } from "@/consts/table-columns";
import GenericModal from "@/components/common/modal/generic-modal";
import { createNewColorDetailGroup } from "@/services/stock-management/color-group-detail";
import {
  getAllColorsWithPagination,
  PAGE_SIZE as COLOR_PAGE_SIZE,
} from "@/services/stock-management/color-definition-card";
import { getAllColorGroupsWithPagination, PAGE_SIZE as COLOR_GROUP_PAGE_SIZE } from "@/services/stock-management/color-group-definition-card";
import ColorGroupCreateModal from "../color-group-definition-card/color-group-create-modal";
import { IColorGroupFormValues } from "@/types/api/stock-management/color-group-definition-card";

const ColorGroupDetailCard: React.FC = () => {
  const [isAddDisabled, setIsAddDisabled] = useState(true);
  const [openColorModal, setOpenColorModal] = useState(false);
  const [openGroupModal, setOpenGroupModal] = useState(false);
  const [openCreateGroupModal, setOpenCreateGroupModal] = useState(false);
  const [selectedColors, setSelectedColors] = useState<IStockItem[]>([]);

  const [groups, setGroups] = useState<IStockItem[]>([]);
  const [groupsLoading, setGroupsLoading] = useState(false);
  const [groupFilters, setGroupFilters] = useState<IFilter[]>([]);
  const [groupPageNumber, setGroupPageNumber] = useState(0);
  const [groupTotalElements, setGroupTotalElements] = useState(0);

  const [colors, setColors] = useState<IStockItem[]>([]);
  const [colorsLoading, setColorsLoading] = useState(false);
  const [colorFilters, setColorFilters] = useState<IFilter[]>([]);
  const [colorPageNumber, setColorPageNumber] = useState(0);
  const [colorTotalElements, setColorTotalElements] = useState(0);

  const fetchGroups = useCallback(
    async (page: number, filters: IFilter[]) => {
      setGroupsLoading(true);
      try {
        const { content, page: pageMeta } = await getAllColorGroupsWithPagination(page, filters);
        setGroups(content);
        setGroupTotalElements(pageMeta?.totalElements || 0);
      } finally {
        setGroupsLoading(false);
      }
    },
    []
  );

  const fetchColors = useCallback(
    async (page: number, filters: IFilter[]) => {
      setColorsLoading(true);
      try {
        const { content, page: pageMeta } = await getAllColorsWithPagination(page, filters);
        setColors(content);
        setColorTotalElements(pageMeta?.totalElements || 0);
      } finally {
        setColorsLoading(false);
      }
    },
    []
  );

  React.useEffect(() => {
    fetchGroups(groupPageNumber, groupFilters);
  }, [fetchGroups, groupPageNumber, groupFilters]);

  React.useEffect(() => {
    if (!openColorModal) return;
    fetchColors(colorPageNumber, colorFilters);
  }, [fetchColors, colorPageNumber, colorFilters, openColorModal]);

  const handleGroupSubmit = async (values: IColorGroupFormValues) => {
    const payload = {
      groupId: values?.name,
      colorIds: selectedColors.map((color) => color.id),
    };

    const result = await createNewColorDetailGroup(payload);
    if (result.success) {
      setOpenGroupModal(false);
      fetchGroups(groupPageNumber, groupFilters);
      setSelectedColors([]);
    }
  };

  const handleGroupFilterChange = useCallback((newFilters: IFilter[]) => {
    setGroupFilters(newFilters);
    setGroupPageNumber(0);
  }, []);

  const handleColorFilterChange = useCallback((newFilters: IFilter[]) => {
    setColorFilters(newFilters);
    setColorPageNumber(0);
  }, []);

  const handleColorSelection = useCallback(
    (val: string | string[]) => {
      const selectedIds = Array.isArray(val) ? val : [val];
      const uniqueIds = Array.from(new Set(selectedIds.filter(Boolean)));

      setSelectedColors((prev) => {
        const persisted = prev.filter((color) => !colors.some((c) => c.id === color.id));
        const newlySelected = colors.filter((color) => uniqueIds.includes(color.id));
        const merged = [...persisted, ...newlySelected];
        const deduped = merged.reduce<IStockItem[]>((acc, item) => {
          if (!acc.some((c) => c.id === item.id)) {
            acc.push(item);
          }
          return acc;
        }, []);
        return deduped;
      });
    },
    [colors]
  );

  return (
    <>
      <ColorGroupList
        data={groups}
        loading={groupsLoading}
        page={groupPageNumber}
        pageSize={COLOR_GROUP_PAGE_SIZE}
        totalElements={groupTotalElements}
        setPage={setGroupPageNumber}
        onFilterChange={handleGroupFilterChange}
        onAddClick={() => setOpenGroupModal(true)}
      />

      <ColorGroupModal
        data={groups}
        open={openGroupModal}
        setOpen={setOpenGroupModal}
        onSubmit={handleGroupSubmit}
        isAddDisabled={isAddDisabled}
        selectedColors={selectedColors}
        setSelectedColors={setSelectedColors}
        setIsAddDisabled={setIsAddDisabled}
        onOpenColorModal={() => setOpenColorModal(true)}
        onOpenCreateModal={() => setOpenCreateGroupModal(true)}
      />

      <GenericModal
        size="lg"
        title="Rəng seç"
        open={openColorModal}
        setOpenModal={setOpenColorModal}
        closeOnOverlayClick={false}
      >
        <DataGrid<IStockItem>
          isMultiSelect
          data={colors}
          rowKeyField="id"
          selectDisabled={false}
          loading={colorsLoading}
          maxHeight="calc(100vh - 300px)"
          columns={colorTableColumns}
          selectedItems={selectedColors.map((item) => item.id)}
          page={colorPageNumber}
          setPage={setColorPageNumber}
          totalElements={colorTotalElements}
          pageSize={COLOR_PAGE_SIZE}
          isColumnSearchEnabled
          setFilterState={handleColorFilterChange}
          setSelectedItems={handleColorSelection}
        />
      </GenericModal>

      <ColorGroupCreateModal
        onCreated={() => fetchGroups(0, groupFilters)}
        open={openCreateGroupModal}
        setOpen={setOpenCreateGroupModal}
      />
    </>
  );
};

export default ColorGroupDetailCard;