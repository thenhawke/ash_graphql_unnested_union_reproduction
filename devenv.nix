{ pkgs, ... }:

{
  languages.elixir = {
    enable = true;
    package = pkgs.beam28Packages.elixir_1_20;
  };
}
