_: {
  flake.modules.homeManager.programs = {pkgs, ...}: {
    home.packages = with pkgs; [
      ripgrep
      fd
    ];

    programs = {
      zsh = {
        enable = true;
        autosuggestion.enable = true;
        syntaxHighlighting.enable = true;
      };

      starship.enable = true;

      zoxide.enable = true;

      fzf = {
        enable = true;
        enableZshIntegration = true;
      };

      eza = {
        enable = true;
        icons = "auto";
        extraOptions = [
          "--group-directories-first"
          "--header"
        ];
      };

      bat.enable = true;

      btop = {
        enable = true;
        settings = {
          color_theme = "noctalia";
          theme_background = false;
        };
      };
    };
  };
}
