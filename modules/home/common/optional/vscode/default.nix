{
  inputs,
  self,
  ...
}: {
  flake.homeModules.vscode = {
    config,
    pkgs,
    host,
    lib,
    ...
  }: let
    cfg = config.optionals.vscode;
  in {
    options.optionals.vscode = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = false;
      };
    };

    config = lib.mkIf cfg.enable {
      nixpkgs = {
        config.allowUnfree = true;
        overlays = [inputs.nix-vscode-extensions.overlays.default];
      };
      programs.vscodium = let
        mergeProfiles = base: super: let
          merged = lib.recursiveUpdate base super;
          mergedExtensions =
            (super.extensions or []) ++ (base.extensions or []);
          mergedKeybindings =
            (super.keybindings or []) ++ (base.keybindings or []);
        in
          merged
          // {
            extensions = mergedExtensions;
            keybindings = mergedKeybindings;
          };
      in {
        enable = true;
        profiles =
          builtins.mapAttrs (
            _: profile:
              mergeProfiles
              (self.configs.vscodeProfiles.Default {inherit pkgs host;})
              (profile {inherit pkgs host;})
          )
          self.configs.vscodeProfiles;
      };
      home.packages = with pkgs; [
        nixd
      ];
    };
  };
}
