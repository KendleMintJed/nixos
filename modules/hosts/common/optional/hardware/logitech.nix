{...}: {
  flake.nixosModules.logitech = {
    pkgs,
    lib,
    config,
    ...
  }: let
    cfg = config.optionals.hardware.logitech;
  in {
    options.optionals.hardware.logitech = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = false;
      };
    };

    config = lib.mkIf cfg.enable {
      hardware.logitech.wireless.enable = true;
      services.ratbagd.enable = true;
      environment.systemPackages = with pkgs; [piper];
    };
  };
}
