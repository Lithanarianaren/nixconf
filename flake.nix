{
  description = "Flake.";

  inputs = {
    #nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";
    nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
    import-tree.url = "github:denful/import-tree";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    lithic = {
      url = "github:NotAShelf/lithic";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # Hermes Agent (Nous Research). Pinned to a tag: Nix is a Tier 2 platform there
    # and main breaks without notice. Do NOT follow our nixpkgs — the package builds
    # a sealed uv2nix Python env against the nixpkgs/interpreter pinned in pm/lock.json.
    hermes-agent.url = "github:NousResearch/hermes-agent/v2026.9.24";
  };

  outputs = {self, nixpkgs, home-manager, ... }@inputs: {
    nixosConfigurations.nixos-vivobook = nixpkgs.lib.nixosSystem {
      specialArgs = {inherit inputs;};
      modules = [
        ./configuration.nix
	
	home-manager.nixosModules.home-manager
	{
	  home-manager = {
            useGlobalPkgs = true;
	    useUserPackages = true;
	    users.lithanarianaren = import ./home.nix;
	    extraSpecialArgs = {inherit inputs;};
	  };
	}
      ];
    };
  };
}
