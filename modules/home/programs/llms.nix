{inputs, ...}: {
  flake.homeModules.llms = {pkgs, ...}: {
    home.packages = with inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}; [
      antigravity-hub
      codex
      gemini-cli
    ];
  };
}
