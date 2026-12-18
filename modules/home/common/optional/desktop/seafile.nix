{...}: {
  flake.homeModules.seafile = {
    lib,
    config,
    pkgs,
    ...
  }: let
    cfg = config.optionals.desktop.seafile;
  in {
    options.optionals.desktop.seafile = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = config.optionals.desktop.autoEnable;
      };
    };

    config = lib.mkIf cfg.enable {
      xdg.autostart = {
        enable = true;
        entries = [
          "${pkgs.seafile-client}/share/applications/com.seafile.seafile-applet.desktop"
        ];
      };
    };
  };
}
