import { Session } from "next-auth";
import { toast } from "react-toastify";
import { getSession } from "next-auth/react";
import axios, { AxiosInstance, AxiosError } from "axios";

const errorMessages: Record<number | string, string> = {
  400: "Sorğu düzgün deyil. Zəhmət olmasa məlumatları yoxlayın.",
  401: "Giriş icazəniz yoxdur. Zəhmət olmasa yenidən daxil olun.",
  403: "Bu əməliyyatı yerinə yetirməyə icazəniz yoxdur.",
  404: "Məlumat tapılmadı.",
  405: "Bu əməliyyat icazəli deyil.",
  408: "Server cavab vermədi. Zəhmət olmasa bir az sonra yenidən cəhd edin.",
  409: "Ziddiyyətli məlumat. Bu məlumat artıq mövcuddur.",
  422: "Göndərilən məlumatlarda xəta var.",
  429: "Çox sayda sorğu göndərildi. Zəhmət olmasa bir az gözləyin.",
  500: "Serverdə gözlənilməz xəta baş verdi.",
  502: "Server hazırda əlçatan deyil (Bad Gateway).",
  503: "Xidmət müvəqqəti olaraq əlçatan deyil.",
  504: "Server vaxtında cavab vermədi.",
  network: "Serverə qoşulmaq mümkün olmadı.",
  default: "Naməlum xəta baş verdi.",
};

const instance: AxiosInstance = axios.create({
  baseURL: process.env.NEXT_PUBLIC_BACKEND_URL,
  headers: {
    "Content-Type": "application/json",
  },
});

instance.interceptors.request.use(
  async (config) => {
    const session: Session | null = await getSession();
    const token = session?.accessToken;

    if (token) {
      config.headers.Authorization = `Bearer ${token}`;
    }

    return config;
  },
  (error: AxiosError) => Promise.reject(error)
);

instance.interceptors.response.use(
  (response) => response,
  (error: AxiosError) => {
    const status = error.response?.status;

    if (status && errorMessages[status]) {
      toast.error(errorMessages[status]);
    } else if (
      error.message === "Network Error" ||
      error.toString().includes("ERR_FAILED")
    ) {
      toast.error(errorMessages.network);
    } else {
      toast.error(errorMessages.default);
    }

    return Promise.reject(error);
  }
);

export default instance;
