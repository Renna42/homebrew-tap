{...}: {
  git-hooks.hooks = {
    alejandra.enable = true;
    keep-sorted.enable = true;

    brew-style = {
      enable = true;
      name = "brew style";
      entry = "env HOMEBREW_NO_AUTO_UPDATE=1 brew style --fix";
      files = "^(Formula|Casks)/.*\\.rb$";
      pass_filenames = true;
    };
  };
}
