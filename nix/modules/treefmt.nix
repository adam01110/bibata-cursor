{inputs, ...}: {
  imports = [inputs.treefmt-nix.flakeModule];

  perSystem = {pkgs, ...}: {
    treefmt.projectRootFile = "flake.nix";

    treefmt.programs = {
      biome = {
        enable = true;
        formatCommand = "format";
        includes = ["*.json"];
        settings.formatter = {
          indentStyle = "space";
          indentWidth = 2;
        };
      };

      xmllint = {
        enable = true;
        includes = ["*.xml"];
      };

      # keep-sorted start block=yes
      alejandra.enable = true;
      deadnix.enable = true;
      nixf-diagnose.enable = true;
      ruff-check.enable = true;
      ruff-format.enable = true;
      rumdl-format.enable = true;
      shellcheck = {
        enable = true;
        severity = "style";
      };
      shfmt.enable = true;
      statix.enable = true;
      tombi.enable = true;
      yamllint.enable = true;
      # keep-sorted end

      yamlfmt = {
        enable = true;
        settings.formatter.include_document_start = true;
      };

      keep-sorted.enable = true;
    };

    treefmt.settings = {
      formatter = {
        svgo = {
          command = "${pkgs.svgo}/bin/svgo";
          includes = ["*.svg"];
          options = [
            "--multipass"
            "--quiet"
          ];
        };
      };

      global.excludes = [
        # keep-sorted start
        "*.py[cod]"
        ".tack/*"
        "__pycache__/*"
        "bin/*"
        "bitmaps/*"
        "dist/*"
        "hyprcursor-build/*"
        "node_modules/*"
        "result*"
        # keep-sorted end
      ];
    };
  };
}
