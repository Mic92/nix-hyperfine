{ self, ... }:
{
  perSystem =
    { pkgs, ... }:
    let
      treefmt = pkgs.treefmt.withConfig {
        runtimeInputs = [
          pkgs.deadnix
          pkgs.nixfmt-rs
          pkgs.ruff
          pkgs.mypy
        ];
        settings.formatter = {
          deadnix = {
            command = "deadnix";
            options = [ "--edit" ];
            includes = [ "*.nix" ];
          };
          nixfmt = {
            command = "nixfmt";
            includes = [ "*.nix" ];
          };
          ruff-check = {
            command = "ruff";
            options = [
              "check"
              "--fix"
            ];
            includes = [ "*.py" ];
          };
          ruff-format = {
            command = "ruff";
            options = [ "format" ];
            includes = [ "*.py" ];
          };
          mypy = {
            command = "sh";
            options = [
              "-euc"
              "exec mypy ."
            ];
            includes = [ "*.py" ];
          };
        };
      };
    in
    {
      formatter = treefmt;
      checks.treefmt = treefmt.check self;
    };
}
