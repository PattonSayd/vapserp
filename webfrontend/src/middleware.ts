import { routing } from "./i18n/routing";
import { getToken } from "next-auth/jwt";
import { IExtendedToken } from "./types/api/auth";
import createIntlMiddleware from "next-intl/middleware";
import { NextRequest, NextResponse } from "next/server";

// Internationalization (i18n) middleware
const intlMiddleware = createIntlMiddleware(routing);

export async function middleware(req: NextRequest) {
  const { pathname } = req.nextUrl;

  // Redirect plain `/login` → default locale `/en/login` (or other default locale)
  if (pathname === "/login") {
    const url = req.nextUrl.clone();
    url.pathname = `/${routing.defaultLocale}/login`;
    return NextResponse.redirect(url);
  }

  // Get user token from NextAuth (JWT stored in cookies/session)
  const token = (await getToken({
    req,
    secret: process.env.NEXTAUTH_SECRET,
  })) as IExtendedToken | null;

  const isAuth = !!token; // Is user authenticated?
  const isExpired = token?.exp && Date.now() > token.exp * 1000; // Token expiration check

  // Detect if current page is a localized login page (/en/login, /az/login, etc.)
  const isLoginPage = routing.locales.some(
    (locale) => pathname === `/${locale}/login`
  );

  const isRegisterPage = routing.locales.some(
    (locale) => pathname === `/${locale}/register`
  );

  // If not authenticated OR expired → redirect to login page
  if ((!isAuth || isExpired) && !isLoginPage && !isRegisterPage) {
    const url = req.nextUrl.clone();
    url.pathname = `/${routing.defaultLocale}/login`;
    return NextResponse.redirect(url);
  }

  // If authenticated & token valid → prevent access to login page
  if (isAuth && !isExpired && isLoginPage) {
    return NextResponse.redirect(new URL("/", req.url));
  }

  // Apply internationalization middleware (locale handling)
  return intlMiddleware(req);
}

// Apply middleware to all routes except:
//   - /api/*
//   - Next.js internals (_next/*)
//   - Static assets (images, fonts, css, js, pdf, zip, etc.)
export const config = {
  matcher: [
    "/((?!api|_next/static|_next/image|favicon.ico|.*\\.(?:png|jpg|jpeg|gif|svg|webp|ico|woff|woff2|ttf|eot|css|js|pdf|zip)$).*)",
  ],
};
