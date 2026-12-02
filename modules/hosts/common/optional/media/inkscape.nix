{...}: {
  flake.nixosModules.inkscape = {
    pkgs,
    lib,
    config,
    ...
  }: {
    options.optionals.media.inkscape = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = config.optionals.media.autoEnable;
      };
    };

    config = lib.mkIf config.optionals.media.inkscape.enable {
      environment.systemPackages = [pkgs.inkscape];
    };
  };
}
