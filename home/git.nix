{
  programs = {
    git = {
      enable = true;
      settings = {
        user = {
          name = "Alexander Nabokikh";
          email = "alexander.nabokikh@olx.pl";
        };
        pull.rebase = true;
      };
      signing = {
        key = "881B259AD65A41A4264CCDB60F7FDC7FC5810093";
        format = "openpgp";
        signByDefault = true;
      };
    };

    gpg.enable = true;

    delta = {
      enable = true;
      enableGitIntegration = true;
      options.syntax-theme = "ansi";
    };

    lazygit = {
      enable = true;
      settings = {
        gui.showNumstatInFilesView = true;
        git.diffRenderers = [
          {
            command = "delta --paging=never";
          }
        ];
      };
    };
  };
}
