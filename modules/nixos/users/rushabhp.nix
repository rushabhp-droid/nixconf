{...}: {
  flake.nixosModules.users-rushabhp = _: {
    users.users.rushabhp = {
      description = "Rushabh Patil";
      isNormalUser = true;
      extraGroups = [
        "networkmanager"
        "wheel"
      ];
    };
  };
}
