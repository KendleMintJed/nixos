{...}: {
  flake.configs.vscodeProfiles.Python = {pkgs, ...}: {
    extensions = with pkgs.vscode-extensions; [
      ms-python.python
      ms-pyright.pyright
      # ms-python.debugpy
      ms-toolsai.jupyter
      ms-toolsai.jupyter-renderers
      ms-toolsai.jupyter-keymap
      ms-toolsai.vscode-jupyter-cell-tags
      ms-toolsai.vscode-jupyter-slideshow
    ];
  };
}
