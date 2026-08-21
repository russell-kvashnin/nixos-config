{pkgs, ...}: {
  home.packages = with pkgs; [
    uv

    # MCP servers
    mcp-nixos
  ];
}
