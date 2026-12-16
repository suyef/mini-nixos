{
  description = "flaked";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixvim = {
      url = "github:nix-community/nixvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    stylix = {
      url = "github:nix-community/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    mango = {
      url = "github:mangowm/mango";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      nixvim,
      stylix,
      mango,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      user = "sf";
      stateVersion = "25.11";

      pkgs = import nixpkgs {
        inherit system;
        overlays = [ self.overlays.default ];
        config.allowUnfree = true;
      };

      mkHost =
        host:
        nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = {
            inherit
              inputs
              user
              host
              stateVersion
              ;
          };

          modules = [
            {
              nixpkgs.overlays = [ self.overlays.default ];
              nixpkgs.config.allowUnfree = true;
            }

            stylix.nixosModules.stylix
            mango.nixosModules.mango

            ./hosts/default/hardware-configuration.nix
            ./hosts/default/configuration.nix

            ./modules/nixos/minimal.nix
            ./modules/nixos/power.nix
            ./modules/nixos/networking.nix
            ./modules/nixos/wayland.nix
            ./modules/nixos/theme.nix

            home-manager.nixosModules.home-manager
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                backupFileExtension = "bak";
                extraSpecialArgs = {
                  inherit
                    inputs
                    user
                    stateVersion
                    ;
                };
                sharedModules = [
                  nixvim.homeModules.nixvim
                  mango.hmModules.mango
                ];
                users.${user} = import ./home;
              };
            }
          ];
        };
    in
    {
      overlays.default = final: _prev: {
        iosevka-custom = final.callPackage ./pkgs/iosevka-custom.nix { };
      };

      packages.${system} = {
        inherit (pkgs) iosevka-custom;
      };

      nixosConfigurations = rec {
        x201 = mkHost "x201";
        tpad = mkHost "tpad";
        default = x201;
        minimal = mkHost "minimal";
        nixos = mkHost "nixos";
        tuna = mkHost "tuna";
      };

      devShells.${system} = {
        default = pkgs.mkShell {
          packages = with pkgs; [
            nixd
            nixfmt
            git
            uv
          ];
        };

        ai-python = pkgs.mkShell {
          packages = with pkgs; [
            python3
            uv
            ruff
            basedpyright
            stdenv.cc.cc.lib
            zlib
          ];
          LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath [
            pkgs.stdenv.cc.cc.lib
            pkgs.zlib
          ];
        };
      };

      formatter.${system} = pkgs.nixfmt;
    };
}
