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
  }: {
    options.optionals.vscode = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = false;
      };
    };

    config = lib.mkIf config.optionals.vscode.enable {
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
      home = {
        sessionVariables.NIXOS_OZONE_WL = "1";
        packages = with pkgs; [
          nixd
        ];
      };
    };
  };
}
