{...}: {
  users.users.russell = {
    isNormalUser = true;
    description = "Russell";
    group = "russell";
    extraGroups = [
      "audio"
      "input"
      "networkmanager"
      "video"
      "wheel"
    ];
  };

  users.groups.russell = {};
}
