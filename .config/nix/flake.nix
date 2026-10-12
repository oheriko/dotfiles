{
  description = "Nix configuration of erik";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    neovim-nightly.url = "github:nix-community/neovim-nightly-overlay";
  };

  outputs =
    {
      nixpkgs,
      home-manager,
      neovim-nightly,
      ...
    }@inputs:
    let
      system = "x86_64-linux";

      pkgs = import nixpkgs {
        inherit system;
        overlays = [ neovim-nightly.overlays.default ];
      };
    in
    {
      # homeConfigurations."erik" = home-manager.lib.homeManagerConfiguration {
      #   inherit pkgs;
      #   modules = [ ./home.nix ];
      #   extraSpecialArgs = {
      #     inherit inputs;
      #   };
      # };

      devShells.${system} = {
        default = pkgs.mkShell {
          name = "dev";
          buildInputs = with pkgs; [
            air
            bash-language-server
            biome
            bun
            caddy
            cargo
            delve
            dive
            gcc
            go
            gopls
            gotools
            lua
            lua-language-server
            nodejs_24
            openssl
            opentofu
            python312
            ruff
            rustc
            rustywind
            shellcheck
            shfmt
            stylua
            tofu-ls
            typescript-language-server
            yamlfmt
          ];
          shellHook = ''
            echo "🚀 Development environment loaded"
            echo "Node: $(node --version)"
            echo "Go: $(go version)"
            echo "Rust: $(rustc --version)"
            echo "Python: $(python --version)"
          '';
        };

        bun = pkgs.mkShell {
          name = "bun";
          buildInputs = with pkgs; [
            bash-language-server
            biome
            bun
            caddy
            cargo
            openssl
            rustc
            rustywind
            shellcheck
            shfmt
            typescript-language-server
            yamlfmt
          ];
          shellHook = ''
            echo "🐰 Bun Shell"
            echo "Bun: $(bun --version)"
          '';
        };
      };
    };
}
