{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixos-apple-silicon = {
      url = "github:nix-community/nixos-apple-silicon";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixvim.url = "github:nix-community/nixvim";

    utils.url = "github:numtide/flake-utils";

    self.submodules = true;
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      utils,
      ...
    }:
    let
      commonModules = [
        ./common.nix
        inputs.home-manager.nixosModules.default

        {
          home-manager.extraSpecialArgs = { inherit inputs; };
        }
      ];
    in
    utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs { inherit system; };
      in
      {
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            nixd
            nixfmt
          ];
        };
      }
    )
    // {
      nixosConfigurations = {
        desktop = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs; };
          modules = [
            ./hosts/desktop/configuration.nix
          ]
          ++ commonModules;
        };

        mac = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs; };
          modules = [
            ./hosts/mac/configuration.nix
            inputs.nixos-apple-silicon.nixosModules.default
          ]
          ++ commonModules;
        };
      };
    };
}
