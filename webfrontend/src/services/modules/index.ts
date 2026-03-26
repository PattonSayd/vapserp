import axios from "@/lib/axios";

export const getAllModules = async () => await axios.get("/api/modules");
