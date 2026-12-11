_: {
  flake.homeModules.zsh = {pkgs, ...}: {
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

      starship = {
        enable = true;
        enableZshIntegration = true;
      };

      zoxide = {
        enable = true;
        enableZshIntegration = true;
      };

      fzf = {
        enable = true;
        enableZshIntegration = true;
      };

      eza = {
        enable = true;
        enableZshIntegration = true;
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
