{
  self,
  inputs,
  ...
}:
{
  flake.nixosModules.sound = { ... }: {
    services.pipewire = {
      enable = true;
      wireplumber.enable = true;
      pulse.enable = true;
      alsa = {
        enable = true;
        support32Bit = true;
      };
    };
  };
}
