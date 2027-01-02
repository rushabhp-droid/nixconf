{
  inputs,
  self,
  ...
}: {
  flake.modules.nixos.base = {
    config,
    pkgs,
    ...
  }: {
    imports = [
      inputs.sops-nix.nixosModules.sops
    ];

    environment.systemPackages = with pkgs; [
      age
      sops
    ];

    sops = {
      defaultSopsFile = self + "/secrets/secrets.yaml";
      defaultSopsFormat = "yaml";

      age = {
        keyFile = "/var/lib/sops-nix/key.txt";
        sshKeyPaths = [];
      };

      secrets."root-password" = {
        neededForUsers = true;
      };
    };

    users.users.root.hashedPasswordFile = config.sops.secrets."root-password".path;
  };
}
