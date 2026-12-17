{...}: {
  flake.homeModules.keepassxc = {
    lib,
    config,
    ...
  }: {
    options.optionals.desktop.keepassxc = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = config.optionals.desktop.autoEnable;
      };
    };

    config = lib.mkIf config.optionals.desktop.keepassxc.enable {
      xdg.autostart.enable = true;

      programs.keepassxc = {
        enable = true;
        autostart = true;
        settings = {
          GUI = {
            ApplicationTheme = "classic";
            MinimizeOnStartup = true;
          };
          Browser = {
            Enabled = true;
            AllowExpiredCredentials = true;
          };
          Security.IconDownloadFallback = true;
        };
      };
    };
  };
}
