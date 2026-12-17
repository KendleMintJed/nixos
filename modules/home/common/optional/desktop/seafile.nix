{...}: {
  flake.homeModules.seafile = {
    lib,
    config,
    pkgs,
    ...
  }: {
    options.optionals.desktop.seafile = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = config.optionals.desktop.autoEnable;
      };
    };

    config = lib.mkIf config.optionals.desktop.seafile.enable {
      xdg.autostart = {
        enable = true;
        entries = [
          "${pkgs.seafile-client}/share/applications/com.seafile.seafile-applet.desktop"
        ];
      };
    };
  };
}
