{...}: {
  flake.nixosModules.scribus = {
    pkgs,
    lib,
    config,
    ...
  }: let
    cfg = config.optionals.media.scribus;
  in {
    options.optionals.media.scribus = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = config.optionals.media.autoEnable;
      };
    };

    config = lib.mkIf cfg.enable {
      environment.systemPackages = [pkgs.scribus];
    };
  };
}
