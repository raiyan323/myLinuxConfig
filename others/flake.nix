{
  description = "My NixOS Configuration";

  inputs ={
      nixpkgs.url = "git+https://github.com/NixOS/nixpkgs?ref=nixos-unstable";
      silentSDDM = {
          url = "github:uiriansan/SilentSDDM";
          inputs.nixpkgs.follows = "nixpkgs";
        };
  };

  outputs = { self, nixpkgs,silentSDDM, ... }: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      modules = [
        ./configuration.nix
	silentSDDM.nixosModules.default
      ];
    };
  };
}
