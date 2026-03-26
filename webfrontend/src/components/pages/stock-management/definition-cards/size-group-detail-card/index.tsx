"use client";
import SizeGroupList from "./size-group-list";
import SizeGroupModal from "./size-group-modal";
import React, { useCallback, useState } from "react";
import DataGrid from "@/components/common/data-grid";
import { IFilter, IStockItem } from "@/types/api/stock-management";
import GenericModal from "@/components/common/modal/generic-modal";
import SizeGroupCreateModal from "../size-group-definition-card/size-group-create-modal";
import { createNewSizeDetailGroup } from "@/services/stock-management/size-group-detail-card";
import { ICreateSizeGroupSubmitProps } from "@/types/api/stock-management/size-group-definition-card";
import { getAllSizesWithPagination, PAGE_SIZE as SIZE_PAGE_SIZE } from "@/services/stock-management/size-definition-card";
import { getAllSizeGroupsWithPagination, PAGE_SIZE as SIZE_GROUP_PAGE_SIZE } from "@/services/stock-management/size-group-definition-card";

const SizeGroupDetailCard: React.FC = () => {
  const [openModal, setOpenModal] = useState(false);
  const [openSizeModal, setOpenSizeModal] = useState(false);
  const [openCreateModal, setOpenCreateModal] = useState(false);
  const [isAddDisabled, setIsAddDisabled] = useState(true);
  const [selectedSizes, setSelectedSizes] = useState<IStockItem[]>([]);

  const [sizeGroups, setSizeGroups] = useState<IStockItem[]>([]);
  const [groupsLoading, setGroupsLoading] = useState(false);
  const [groupFilters, setGroupFilters] = useState<IFilter[]>([]);
  const [groupPageNumber, setGroupPageNumber] = useState(0);
  const [groupTotalElements, setGroupTotalElements] = useState(0);

  const [sizes, setSizes] = useState<IStockItem[]>([]);
  const [sizesLoading, setSizesLoading] = useState(false);
  const [sizeFilters, setSizeFilters] = useState<IFilter[]>([]);
  const [sizePageNumber, setSizePageNumber] = useState(0);
  const [sizeTotalElements, setSizeTotalElements] = useState(0);

  const fetchSizeGroups = useCallback(
    async (page: number, filters: IFilter[]) => {
      setGroupsLoading(true);
      try {
        const { content, page: pageMeta } = await getAllSizeGroupsWithPagination(page, filters);
        setSizeGroups(content);
        setGroupTotalElements(pageMeta?.totalElements || 0);
      } finally {
        setGroupsLoading(false);
      }
    },
    []
  );

  const fetchSizes = useCallback(
    async (page: number, filters: IFilter[]) => {
      setSizesLoading(true);
      try {
        const { content, page: pageMeta } = await getAllSizesWithPagination(page, filters);
        setSizes(content);
        setSizeTotalElements(pageMeta?.totalElements || 0);
      } finally {
        setSizesLoading(false);
      }
    },
    []
  );

  React.useEffect(() => {
    fetchSizeGroups(groupPageNumber, groupFilters);
  }, [fetchSizeGroups, groupPageNumber, groupFilters]);

  React.useEffect(() => {
    if (!openSizeModal) return;
    fetchSizes(sizePageNumber, sizeFilters);
  }, [fetchSizes, sizePageNumber, sizeFilters, openSizeModal]);

  const handleSubmit = async (values: ICreateSizeGroupSubmitProps) => {
    const payload = {
      groupId: values.name,
      sizeIds: selectedSizes.map((size) => size.id),
    };

    const result = await createNewSizeDetailGroup(payload);
    if (result.success) {
      setOpenModal(false);
      fetchSizeGroups(groupPageNumber, groupFilters);
      setSelectedSizes([]);
    }
  };

  const handleGroupFilterChange = useCallback((newFilters: IFilter[]) => {
    setGroupFilters(newFilters);
    setGroupPageNumber(0);
  }, []);

  const handleSizeFilterChange = useCallback((newFilters: IFilter[]) => {
    setSizeFilters(newFilters);
    setSizePageNumber(0);
  }, []);

  const handleSizeSelection = useCallback(
    (val: string | string[]) => {
      const selectedIds = Array.isArray(val) ? val : [val];
      const uniqueIds = Array.from(new Set(selectedIds.filter(Boolean)));

      setSelectedSizes((prev) => {
        const persisted = prev.filter((size) => !sizes.some((s) => s.id === size.id));
        const newlySelected = sizes.filter((size) => uniqueIds.includes(size.id));
        const combined = [...persisted, ...newlySelected];
        const deduped = combined.reduce<IStockItem[]>((acc, item) => {
          if (!acc.some((s) => s.id === item.id)) {
            acc.push(item);
          }
          return acc;
        }, []);
        return deduped;
      });
    },
    [sizes]
  );

  return (
    <>
      <SizeGroupList
        data={sizeGroups}
        loading={groupsLoading}
        page={groupPageNumber}
        pageSize={SIZE_GROUP_PAGE_SIZE}
        totalElements={groupTotalElements}
        setPage={setGroupPageNumber}
        onFilterChange={handleGroupFilterChange}
        onAddClick={() => setOpenModal(true)}
      />

      <SizeGroupModal
        open={openModal}
        data={sizeGroups}
        setOpen={setOpenModal}
        onSubmit={handleSubmit}
        isAddDisabled={isAddDisabled}
        selectedSizes={selectedSizes}
        setSelectedSizes={setSelectedSizes}
        setIsAddDisabled={setIsAddDisabled}
        onOpenSizeModal={() => setOpenSizeModal(true)}
        onOpenCreateModal={() => setOpenCreateModal(true)}
      />

      <GenericModal
        size="lg"
        title="Ölçü seç"
        open={openSizeModal}
        setOpenModal={setOpenSizeModal}
        closeOnOverlayClick={false}
      >
        <DataGrid<IStockItem>
          isMultiSelect
          data={sizes}
          rowKeyField="id"
          loading={sizesLoading}
          selectDisabled={false}
          maxHeight="calc(100vh - 300px)"
          selectedItems={selectedSizes.map((item) => item.id)}
          page={sizePageNumber}
          setPage={setSizePageNumber}
          totalElements={sizeTotalElements}
          pageSize={SIZE_PAGE_SIZE}
          isColumnSearchEnabled
          setFilterState={handleSizeFilterChange}
          setSelectedItems={handleSizeSelection}
        />
      </GenericModal>

      <SizeGroupCreateModal
        open={openCreateModal}
        setOpen={setOpenCreateModal}
        onCreated={() => fetchSizeGroups(0, groupFilters)}
      />
    </>
  );
};

export default SizeGroupDetailCard;
