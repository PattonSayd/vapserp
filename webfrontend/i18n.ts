// src/i18n.ts
export const locales = ["az", "en", "tr", "ru"];
export const defaultLocale = "az";

export function getLocaleFromPathname(pathname: string): string | undefined {
  return locales.find((locale) => pathname.startsWith(`/${locale}`));
}
