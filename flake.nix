{
  description = "NixOS configuration";

  inputs = {
    # Pkgs
    unstable.url = "github:nixos/nixpkgs/nixos-unstable";
    stable.url = "github:nixos/nixpkgs/nixos-26.05";
    # Disko
    disko.url =  "github:nix-community/disko";
    disko.inputs.nixpkgs.follows = "nixpkgs";
    # Home-Manger
    home-manager.url = "github:nix-community/home-manager";
};
  outputs = { self, nixpkgs, home-manager ... }@inputs:
    let
      nixpkgs = inputs.unstable;
      system = "x86_64-linux";
      forAllSystems = nixpkgs.lib.genAttrs;
    in
    {
      formatter = forAllSystems (
        system: nixpkgs.legacyPackages.${system}.nixfmt-tree
      );
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [
         ./configuration.nix
         inputs.disko.nixosModules.disko
         home-manager.nixosModules.home-manager
         {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.extraSpecialArgs = { inherit inputs; };
          home-manager.users.jdoe = ./home.nix;
         }
        ];
specialArgs = {
  inherit inputs;
      };
  };
};
}
