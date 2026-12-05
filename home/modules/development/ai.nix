{
  pkgs,
  inputs,
  ...
}: {
  home.packages = with pkgs; [
    # MCP servers
    mcp-nixos

    # CLI agents
    # inputs.kilocode.packages.${pkgs.system}.default
  ];
}
