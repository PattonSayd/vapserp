import { AdminFormHandle, GeneralFormHandle, SettingsFormHandle } from "./form-values-type";

export type CreateMainPageProps = {
  generalRef?: React.Ref<GeneralFormHandle>;
  adminRef?: React.Ref<AdminFormHandle>;
  settingsRef?: React.Ref<SettingsFormHandle>;
};
