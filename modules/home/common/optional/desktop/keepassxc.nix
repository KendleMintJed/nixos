{...}: {
  flake.homeModules.keepassxc = {
    lib,
    config,
    ...
  }: let
    cfg = config.optionals.desktop.keepassxc;
  in {
    options.optionals.desktop.keepassxc = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = config.optionals.desktop.autoEnable;
      };
    };

    config = lib.mkIf cfg.enable {
      xdg.autostart.enable = true;

      programs.keepassxc = {
        enable = true;
        autostart = true;
        settings = {
          General = {
            ConfigVersion = 2;
            MinimizeAfterUnlock = true;
          };

          Browser = {
            AllowExpiredCredentials = true;
            CustomProxyLocation = "";
            Enabled = true;
          };

          GUI = {
            ApplicationTheme = "classic";
            MinimizeOnClose = true;
            # MinimizeOnStartup = true;
            MinimizeToTray = true;
            ShowTrayIcon = true;
            TrayIconAppearance = "colorful";
          };

          PasswordGenerator = {
            AdditionalChars = "";
            ExcludedChars = "";
            Length = 32;
          };

          Security.IconDownloadFallback = true;
        };
      };
    };
  };
}
