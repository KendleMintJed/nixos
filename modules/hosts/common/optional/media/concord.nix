{self, ...}: {
  flake.nixosModules.concord = {
    lib,
    config,
    system,
    ...
  }: let
    cfg = config.optionals.media.concord;
  in {
    options.optionals.media.concord = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = config.optionals.media.autoEnable;
      };
    };

    config.environment.systemPackages = lib.mkIf cfg.enable [
      self.packages.${system}.concord-tui
    ];
  };
}
