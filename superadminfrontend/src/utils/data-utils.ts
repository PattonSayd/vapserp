export const getNestedValue = (obj: Record<string, unknown> | null | undefined, path: string): unknown => {
  if (obj === null || obj === undefined) return undefined;

  return path.split('.').reduce((acc: unknown, part: string) => {
    if (typeof acc === 'object' && acc !== null && part in (acc as Record<string, unknown>)) {
      return (acc as Record<string, unknown>)[part];
    }
    return undefined;
  }, obj);
};

export const getPrintableValue = (value: unknown): string => {
  if (value === null || value === undefined) return "";
  if (typeof value !== "object") return String(value);
  const obj = value as Record<string, unknown>;
  if (obj.name) return String(obj.name);
  return JSON.stringify(value);
};