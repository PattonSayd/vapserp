 import { IFilter } from "@/types/api/request";
 import { IUseInfiniteFetchProps } from "@/types/hooks/useInfinityFetch";
 import { useState, useCallback, useEffect } from "react";

export const useInfiniteFetch = <T>({
  fetcher,
  pageSize,
  initialFilters = [],
}: IUseInfiniteFetchProps<T>) => {
  const [page, setPage] = useState(0);
  const [data, setData] = useState<T[]>([]);
  const [loading, setLoading] = useState(false);
  const [hasMore, setHasMore] = useState(true);
  const [filters, setFilters] = useState(initialFilters);

  const fetchAllData = useCallback(async () => {
    let allData: T[] = [];
    let currentPage = 0;
    let moreData = true;

    while (moreData) {
      try {
        const list = await fetcher(currentPage, filters);
        allData = [...allData, ...list];
        moreData = pageSize ? list.length === pageSize : false;
        if (moreData) {
          currentPage += 1;
        }
      } catch (error) {
        console.error("Fetch error:", error);
        moreData = false;
      }
    }
    return allData;
  }, [fetcher, filters, pageSize]);

  const fetchPage = useCallback(
    async (p: number, currentFilters: typeof filters, resetData = false) => {
      setLoading(true);
      try {
        const list = await fetcher(p, currentFilters);

        setData((d) => (p === 0 || resetData ? list : [...d, ...list]));
        setHasMore(pageSize ? list.length === pageSize : false);
      } catch {
        setHasMore(false);
      } finally {
        setLoading(false);
      }
    },
    [fetcher, pageSize]
  );

  const fetchMore = useCallback(() => {
    if (loading || !hasMore) return;
    const next = page + 1;
    setPage(next);
    fetchPage(next, filters);
  }, [loading, hasMore, page, fetchPage, filters]);

  useEffect(() => {
    setPage(0);
    fetchPage(0, filters);
  }, [filters, fetchPage]);

  const setFilterState = useCallback((newFilters: IFilter[]) => {
    setFilters(newFilters);
  }, []);

  const refetch = useCallback(() => {
    setPage(0);
    fetchPage(0, filters, true);
  }, [fetchPage, filters]);

  return {
    data,
    loading,
    hasMore,
    fetchMore,
    filters,
    setFilterState,
    refetch,
    fetchAllData,
  };
};
