{inputs, ...}: let
  defaultSopsFile = ../../../secrets/secrets.yaml;
in {
  flake.nixosModules.secrets = {
    config,
    pkgs,
    ...
  }: {
    imports = [inputs.sops-nix.nixosModules.sops];

    environment.systemPackages = [
      pkgs.sops
      pkgs.age
      pkgs.ssh-to-age
    ];

    sops = {
      inherit defaultSopsFile;
      age = {
        sshKeyPaths = ["/etc/ssh/ssh_host_ed25519_key"];
        keyFile = "/var/lib/sops-nix/key.txt";
        generateKey = true;
      };
      secrets = {
        "rushabhp-pass".neededForUsers = true;
        "root-pass".neededForUsers = true;
      };
    };

    users = {
      mutableUsers = false;
      users = {
        rushabhp.hashedPasswordFile = config.sops.secrets."rushabhp-pass".path;
        root.hashedPasswordFile = config.sops.secrets."root-pass".path;
      };
    };
  };

  flake.homeModules.secrets = {config, ...}: {
    imports = [inputs.sops-nix.homeManagerModules.sops];

    sops = {
      inherit defaultSopsFile;
      age.keyFile = "${config.home.homeDirectory}/.config/sops/age/keys.txt";
    };
  };
}
