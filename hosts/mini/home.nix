{ pkgs, user, ... }:

{
  imports = [
    ../../modules/terminal
    ../../modules/terminal/zsh/homebrew.nix
    ../../modules/programs/ghostty.nix
  ];

  home.username = user;
  home.homeDirectory = "/Users/${user}";

  programs.home-manager.enable = true;

  programs.mise.package = pkgs.mise.overrideAttrs {
    cargoBuildNoDefaultFeatures = true;
    cargoBuildFeatures = [
      "rustls-native-roots"
      "self_update"
      "vfox/vendored-lua"
    ];
  };

  programs.mise.globalConfig.tools."github:ggml-org/llama.cpp" = {
    version = "latest";
    version_prefix = "b";
    prerelease = true;
  };

  programs.mise.globalConfig.tools.claude-code = "latest";

  home.packages = with pkgs; [
    exiv2
    smartmontools
    talosctl
  ];

  programs.git = {
    enable = true;
    settings.user = {
      name = "AlapinEnjoyer";
      email = "120122957+AlapinEnjoyer@users.noreply.github.com";
    };
  };

  home.stateVersion = "26.05";
}
