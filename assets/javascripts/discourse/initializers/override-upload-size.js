import { withPluginApi } from "discourse/lib/plugin-api";

export default {
  name: "override-upload-size",

  initialize() {
    withPluginApi("0.8.7", (api) => {
      const siteSettings = api.container.lookup("service:site-settings");

      if (!siteSettings) return;

      siteSettings.max_attachment_size_kb = 6144000;
      siteSettings.system_user_max_attachment_size_kb = 6144000;
      siteSettings.max_export_file_size_kb = 6144000;

      console.log("[metadata-override] upload size overridden");
    });
  },
};
