{self, ...}: {
  flake.homeModules.ortie = {...}: {
    imports = with self.homeModules; [
      core
      optionals
    ];

    optionals = {
      vscode.enable = true;
      media.autoEnable = true;
    };
  };
}
