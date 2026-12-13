{
  description = "Catppuccin userstyle for Tangled";

  outputs = {self, ...} @ args: let
    inputs =
      (import ./.tack {
        overrides = args.tackOverrides or {};
        flakeInputs = args;
      })
      // {
        self = self // {inherit inputs;};
      };
    inherit (inputs) flake-parts import-tree;
  in
    flake-parts.lib.mkFlake {inherit inputs;} {
      systems = ["x86_64-linux" "aarch64-linux"];
      imports = [(import-tree ./nix/modules)];
    };
}
