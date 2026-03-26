import { ThemeItem } from "@/types/common/theme";
import { CloudSun, Droplet, Shield, Zap } from "lucide-react";

export const myThemes: ThemeItem[] = [
  {
    displayName: "Corporate blue",
    name: "corporate-blue",
    icon: <CloudSun size={16} />,
  },
  {
    displayName: "Minimal green",
    name: "minimal-green",
    icon: <Droplet size={16} />,
  },
  {
    displayName: "Neutral grey",
    name: "neutral-grey",
    icon: <Shield size={16} />,
  },
  {
    displayName: "Slate & Teal",
    name: "slate",
    icon: <Zap size={16} />,
  },
];
