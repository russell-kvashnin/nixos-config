{pkgs, ...}: {
  home.packages = with pkgs; [
    # MCP servers
    mcp-nixos

    # CLI agents
    kilo
  ];
}
