export interface IPaginationPageProps {
  totalElements: number;
  totalPages: number;
  currentPage: number;
  pageSize: number;
};

export interface IPaginationProps {
  page: number;
  pageSize: number;
  siblingCount?: number;
  totalElements: number;
  setPage: (page: number) => void;
}