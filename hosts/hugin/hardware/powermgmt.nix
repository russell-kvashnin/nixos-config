{...}: {
  powerManagement = {
    enable = true;
    powertop.enable = false;
  };

  services = {
    # TLP handles AC vs battery power profiles reliably,
    # including Thunderbolt/USB-C dock detection.
    tlp = {
      enable = true;
      settings = {
        # On battery: save power, no boost
        CPU_SCALING_GOVERNOR_ON_BAT = "powersave";
        CPU_BOOST_ON_BAT = 0;
        CPU_HWP_DYN_BOOST_ON_BAT = 0;
        PLATFORM_PROFILE_ON_BAT = "low-power";

        # On AC / dock: full performance, boost enabled
        CPU_SCALING_GOVERNOR_ON_AC = "performance";
        CPU_BOOST_ON_AC = 1;
        CPU_HWP_DYN_BOOST_ON_AC = 1;
        PLATFORM_PROFILE_ON_AC = "performance";

        # NVMe power saving off on AC
        NVME_POWER_MGMT_ON_AC = "med_power_with_dipm";
        NVME_POWER_MGMT_ON_BAT = "med_power_with_dipm";
      };
    };

    # auto-cpufreq disabled in favour of TLP
    auto-cpufreq.enable = false;
  };
}
