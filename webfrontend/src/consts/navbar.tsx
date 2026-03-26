import { signOut } from "next-auth/react";
import { User, Settings, LogOut } from "lucide-react";
import { IDropdownMenuItem } from "@/types/ui/dropdown";

export const userDropdownMenu: IDropdownMenuItem[] = [
  {
    id: "0",
    title: "Profil",
    icon: <User size={16} />,
    link: "",
    action: () => alert("Profil clicked"),
  },
  {
    id: "1",
    title: "Ayarlar",
    icon: <Settings size={16} />,
    link: "",
    action: () => alert("Ayarlar clicked"),
  },
  {
    id: "2",
    title: "Çıxış et",
    icon: <LogOut size={16} />,
    link: "",
    action: () => signOut(),
  },
];
