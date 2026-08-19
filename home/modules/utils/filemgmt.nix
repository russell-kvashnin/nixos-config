{pkgs, ...}: {
  home.packages = with pkgs; [
    thunar
  ];

  programs.yazi.enable = true;
}
