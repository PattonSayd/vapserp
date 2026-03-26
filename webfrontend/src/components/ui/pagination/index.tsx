import React, { useMemo } from "react";
import { IPaginationProps } from "@/types/ui/pagination";
import { ChevronLeft, ChevronRight, ChevronsLeft, ChevronsRight } from "lucide-react";



const Pagination: React.FC<IPaginationProps> = ({ 
  page, 
  setPage,
  totalElements,
  pageSize = 20,
  siblingCount = 1,
}) => {
  const totalPages = useMemo(() => {
    return Math.ceil(totalElements / pageSize);
  }, [totalElements, pageSize]);

  const paginationRange = useMemo(() => {
    const totalPageNumbers = siblingCount + 5;

    if (totalPageNumbers >= totalPages) {
      return Array.from({ length: totalPages }, (_, i) => i);
    }

    const leftSiblingIndex = Math.max(page - siblingCount, 1);
    const rightSiblingIndex = Math.min(page + siblingCount, totalPages - 2);

    const shouldShowLeftDots = leftSiblingIndex > 2;
    const shouldShowRightDots = rightSiblingIndex < totalPages - 2;

    const firstPageIndex = 0;
    const lastPageIndex = totalPages - 1;

    if (!shouldShowLeftDots && shouldShowRightDots) {
      const leftItemCount = 3 + 2 * siblingCount;
      const leftRange = Array.from({ length: leftItemCount }, (_, i) => i);
      return [...leftRange, "dots", lastPageIndex];
    }

    if (shouldShowLeftDots && !shouldShowRightDots) {
      const rightItemCount = 3 + 2 * siblingCount;
      const rightRange = Array.from(
        { length: rightItemCount },
        (_, i) => totalPages - rightItemCount + i
      );
      return [firstPageIndex, "dots", ...rightRange];
    }

    const middleRange = Array.from(
      { length: rightSiblingIndex - leftSiblingIndex + 1 },
      (_, i) => leftSiblingIndex + i
    );
    return [firstPageIndex, "dots", ...middleRange, "dots", lastPageIndex];
  }, [page, totalPages, siblingCount]);

  const handlePageChange = (newPage: number) => {
    if (newPage >= 0 && newPage < totalPages) {
      setPage(newPage);
    }
  };

  if (totalPages <= 1) return null;

  const isFirstPage = page === 0;
  const isLastPage = page === totalPages - 1;


  // ActionButtons stilinə uyğun base button class
  const baseButtonClass = `
    flex items-center justify-center
    h-8 min-w-8 px-2
    text-xs font-medium
    bg-white border border-base-300 
    rounded-md
    transition-all duration-200
    hover:bg-base-50 hover:border-base-400
    disabled:opacity-50 disabled:cursor-not-allowed disabled:hover:bg-white disabled:hover:border-base-300
    focus:outline-none
  `;

  const activeButtonClass = `
    flex items-center justify-center
    h-8 min-w-8 px-2
    text-xs font-semibold
    bg-base-600 border border-base-600
    text-white
    rounded-md
    transition-all duration-200
    hover:bg-base-700 hover:border-base-700
    focus:outline-none
  `;

  return (
      <nav 
        role="navigation" 
        aria-label="Pagination"
        className="flex items-center justify-center gap-1"
      >
        {/* First Page Button */}
        <button
          onClick={() => handlePageChange(0)}
          disabled={isFirstPage}
          className={baseButtonClass}
          aria-label="First page"
          title="İlk səhifə"
          type="button"
        >
          <ChevronsLeft size={13} />
        </button>

        {/* Previous Button */}
        <button
          onClick={() => handlePageChange(page - 1)}
          disabled={isFirstPage}
          className={baseButtonClass}
          aria-label="Previous page"
          title="Əvvəlki səhifə"
          type="button"
        >
          <ChevronLeft size={13} />
        </button>

        {/* Page Numbers */}
        <div className="flex items-center gap-1">
          {paginationRange.map((pageNumber, idx) => {
            if (pageNumber === "dots") {
              return (
                <span
                  key={`dots-${idx}`}
                  className="flex items-center justify-center h-8 min-w-8 text-gray-400 select-none"
                  aria-hidden="true"
                >
                  <svg className="w-4 h-4" viewBox="0 0 24 24" fill="currentColor">
                    <circle cx="5" cy="12" r="2"/>
                    <circle cx="12" cy="12" r="2"/>
                    <circle cx="19" cy="12" r="2"/>
                  </svg>
                </span>
              );
            }

            const isActive = pageNumber === page;
            
            return (
              <button
                key={pageNumber}
                onClick={() => handlePageChange(pageNumber as number)}
                className={isActive ? activeButtonClass : baseButtonClass}
                aria-label={`Səhifə ${(pageNumber as number) + 1}`}
                aria-current={isActive ? "page" : undefined}
                title={`Səhifə ${(pageNumber as number) + 1}`}
                type="button"
              >
                {(pageNumber as number) + 1}
              </button>
            );
          })}
        </div>

        {/* Next Button */}
        <button
          onClick={() => handlePageChange(page + 1)}
          disabled={isLastPage}
          className={baseButtonClass}
          aria-label="Next page"
          title="Növbəti səhifə"
          type="button"
        >
          <ChevronRight size={13} />
        </button>

        {/* Last Page Button */}
        <button
          onClick={() => handlePageChange(totalPages - 1)}
          disabled={isLastPage}
          className={baseButtonClass}
          aria-label="Last page"
          title="Son səhifə"
        >
          <ChevronsRight size={13} />
        </button>
      </nav>
  );
};

export default Pagination;