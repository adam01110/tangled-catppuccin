{inputs, ...}: {
  imports = [inputs.treefmt-nix.flakeModule];

  perSystem = {
    # keep-sorted start
    lib,
    pkgs,
    # keep-sorted end
    ...
  }: let
    inherit (lib) getExe;
  in {
    treefmt = {
      projectRootFile = "flake.nix";
      settings.global.excludes = ["node_modules/**" ".test-output/**" "tests/fixtures/**" "markdown-test.md" ".tack/*"];

      programs = {
        # keep-sorted start
        alejandra.enable = true;
        deadnix.enable = true;
        nixf-diagnose.enable = true;
        statix.enable = true;
        # keep-sorted end

        # keep-sorted start
        keep-sorted.enable = true;
        rumdl-format.enable = true;
        tombi.enable = true;
        yamllint.enable = true;
        # keep-sorted end

        yamlfmt = {
          enable = true;
          settings.formatter.include_document_start = true;
        };
      };

      settings.formatter.oxfmt = {
        command = getExe pkgs.oxfmt;
        options = ["--write"];
        includes = ["*.css" "*.json" "*.less" "*.ts"];
      };
    };
  };
}
