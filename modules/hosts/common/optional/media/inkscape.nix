{...}: {
  flake.nixosModules.inkscape = {
    pkgs,
    lib,
    config,
    ...
  }: let
    cfg = config.optionals.media.inkscape;
  in {
    options.optionals.media.inkscape = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = config.optionals.media.autoEnable;
      };
    };

    config = lib.mkIf cfg.enable {
      environment.systemPackages = [pkgs.inkscape];
    };
  };
}
