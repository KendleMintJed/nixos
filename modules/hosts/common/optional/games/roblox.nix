{inputs, ...}: {
  flake.nixosModules.roblox = {
    lib,
    config,
    ...
  }: let
    cfg = config.optionals.games.roblox;
  in {
    options.optionals.games.roblox = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = config.optionals.games.autoEnable;
      };
    };

    imports = [inputs.nix-flatpak.nixosModules.nix-flatpak];

    config = lib.mkIf cfg.enable {
      services.flatpak = {
        enable = true;
        packages = ["org.vinegarhq.Sober"];
      };
    };
  };
}
