{ pkgs, ... }:

{
  # Python with matplotlib for chart generation (case work).
  # pkgs.python3 bundles pip/venv/ensurepip; matplotlib goes through withPackages.
  home.packages = [ (pkgs.python3.withPackages (ps: [ ps.matplotlib ])) ];
}
