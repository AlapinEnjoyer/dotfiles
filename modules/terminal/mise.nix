{ lib, config, ... }:

{
  programs.mise = {
    enable = lib.mkDefault true;
    enableZshIntegration = true;
    globalConfig.tools = {
      gdu = "latest";
      uv = "latest";
      opencode = "latest";
      node = "latest";
      pnpm = "latest";
      rust = "latest";
      "github:nklmilojevic/sofka" = "latest";
      "pipx:semble" = { version = "latest"; extras = "mcp"; };
    };
  };

  # Home Manager writes the global config; mise fetches missing configured tools.
  home.activation.miseInstall = lib.mkIf config.programs.mise.enable (
    lib.hm.dag.entryAfter [ "linkGeneration" ] ''
      run ${lib.getExe config.programs.mise.package} install --yes --cd /
    ''
  );
}
