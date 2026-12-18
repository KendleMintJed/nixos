{...}: {
  flake.configs.firefoxModules.policies = {...}: {
    ExtensionSettings = {
      "sponsorBlocker@ajay.app" = {
        private_browsing = true;
        default_area = "navbar";
      };
      "keepassxc-browser@keepassxc.org" = {
        private_browsing = true;
        default_area = "navbar";
      };
      "{7a7a4a92-a2a0-41d1-9fd7-1e92480d612d}".private_browsing = true; # stylus
    };
  };
}
