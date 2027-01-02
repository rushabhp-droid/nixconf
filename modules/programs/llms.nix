{inputs, ...}: {
  flake.modules.homeManager.programs = {pkgs, ...}: {
    home.packages = with inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}; [
      antigravity-hub
      opencode
    ];
  };
}
