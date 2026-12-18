{self, ...}: {
  flake.nixosModules.must = {
    system,
    lib,
    config,
    ...
  }: let
    cfg = config.optionals.media.must;
  in {
    options.optionals.media.must = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = config.optionals.media.autoEnable;
      };
    };

    config.environment.systemPackages = lib.mkIf cfg.enable [self.packages.${system}.must];
  };
}
