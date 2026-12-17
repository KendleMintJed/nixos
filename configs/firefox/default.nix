{self, ...}: {
  flake.configs.firefox = {
    pkgs,
    lib,
    system,
    ...
  }:
    with self.configs.firefoxModules; {
      enable = true;
      settings = settings {};

      globalExtensions = extensions {inherit system;};
      policies = policies {};

      profiles.default = profile {inherit pkgs lib;};
    };
}
