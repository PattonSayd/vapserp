export interface IAreaDefinitionCardCreateProps {
  open: boolean;
  refetchArea: () => void;
  setOpenModal: (open: boolean) => void;
}
export interface IAreaTypeWatcherProps {
  currentAreaType: string;
  setCurrentAreaType: (value: string) => void;
  currentParentId: string;
  setCurrentParentId: (value: string) => void;
}
export interface IAreaCreateValues {
  code: string;
  name: string;
  areaType: string | number;
  description: string;
  parentId: string | null;
}
export interface IArea {
  id: string;
  parentId: string | null;
  code: string;
  name: string;
  areaType: number;
  description: string;
}
export interface IAreaListItem extends Record<string, unknown> {
  id: string;
  name: string;
  code: string;
  parentId: string | null;
  areaType: string | number;
  description: string;
}