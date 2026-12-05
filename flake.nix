{
  description = "Russell's multi-device NixOS configuration";

  inputs = {
    nixpkgs = {
      url = "github:NixOS/nixpkgs/nixos-26.11";
    };

    nixpkgs-unstable = {
      url = "github:NixOS/nixpkgs/nixos-unstable";
    };

    nixos-hardware = {
      url = "github:NixOS/nixos-hardware/master";
    };

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hyprland = {
      url = "github:hyprwm/Hyprland";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    niri = {
      url = "github:epireyn/niri-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    kilocode = {
      url = "github:Kilo-Org/kilocode";
    };
  };

  outputs = {
    nixpkgs,
    nixpkgs-unstable,
    home-manager,
    ...
  } @ inputs: let
    system = "x86_64-linux";

    overlays = import ./overlays {inherit inputs;};

    overlayedPkgs = import nixpkgs {
      inherit system;

      overlays = [
        overlays.additions
        overlays.modifications
      ];

      config.allowUnfree = true;
    };

    utilsLib = import ./lib {inherit (nixpkgs) lib;};

    pkgsUnstable = import nixpkgs-unstable {
      inherit system;
      config.allowUnfree = true;
    };

    mkHost = hostName:
      nixpkgs.lib.nixosSystem {
        inherit system;

        specialArgs = {
          inherit inputs hostName utilsLib pkgsUnstable;
        };

        modules = [
          inputs.niri.nixosModules.niri

          {
            nixpkgs.pkgs = overlayedPkgs;

            environment.systemPackages = [
              inputs.home-manager.packages.${system}.home-manager
            ];
          }

          ./hosts/${hostName}

          home-manager.nixosModules.home-manager
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;

              extraSpecialArgs = {
                inherit inputs system hostName utilsLib pkgsUnstable;
                pkgs = overlayedPkgs;
                isNixOs = true;
              };

              backupFileExtension = "backup";

              users.russell = import ./home/users/russell/home.nix;
            };
          }

          {
            system.nixos.label = hostName;
          }
        ];
      };
  in {
    lib = utilsLib;

    overlays = overlays;

    formatter.${system} = overlayedPkgs.alejandra;

    nixosConfigurations.hugin = mkHost "hugin";

    homeConfigurations = {
      "russell@hugin" = home-manager.lib.homeManagerConfiguration {
        pkgs = overlayedPkgs;

        modules = [
          inputs.niri.homeModules.niri
          {programs.niri.package = overlayedPkgs.niri;}

          ./home/users/russell/home.nix
        ];

        extraSpecialArgs = {
          inherit inputs system utilsLib pkgsUnstable;

          hostName = "hugin";
          pkgs = overlayedPkgs;
        };
      };
    };
  };
}
