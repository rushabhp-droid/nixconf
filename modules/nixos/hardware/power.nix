_: {
  flake.nixosModules.power = _: {
    services = {
      power-profiles-daemon.enable = true;
      upower.enable = true;
    };
  };

  flake.nixosModules.tlp = _: {
    services = {
      power-profiles-daemon.enable = false;
      upower.enable = true;

      tlp = {
        enable = true;
        # Power-profiles-daemon compatible D-Bus interface (works with Noctalia/desktop widgets)
        pd.enable = true;
        settings = {
          CPU_SCALING_GOVERNOR_ON_AC = "performance";
          CPU_SCALING_GOVERNOR_ON_BAT = "powersave";

          CPU_ENERGY_PERF_POLICY_ON_AC = "performance";
          CPU_ENERGY_PERF_POLICY_ON_BAT = "balance_power";

          CPU_BOOST_ON_AC = 1;
          CPU_BOOST_ON_BAT = 0;

          PLATFORM_PROFILE_ON_AC = "performance";
          PLATFORM_PROFILE_ON_BAT = "low-power";

          PCIE_ASPM_ON_BAT = "powersupersave";
        };
      };
    };
  };
}
