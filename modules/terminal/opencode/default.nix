{ config, lib, pkgs, ... }:

{
  programs.opencode = {
    enable = lib.mkDefault true;
    # mise owns the executable for bleeding-edge updates; this empty package
    # satisfies Home Manager without installing a second opencode binary.
    # package = null would be cleaner but hits an upstream bug in
    # release-26.05 (lib.versionAtLeast null "1.2.15" in warnings).
    package = pkgs.emptyDirectory;
    context = ./AGENTS.md;
    agents.semble-search = ./agents/semble-search.md;
    settings = {
      "$schema" = "https://opencode.ai/config.json";
      autoupdate = false;
      username = "Pesto";
      model = "github-copilot/gpt-6-luna";
      agents.title.model = "opencode/mimo-v2.6-flash-free.";

      compaction.auto = false;

      permission.bash = {
        "*" = "allow";
        git = "allow";
        "git *" = "allow";
        "git commit*" = "ask";
        "git push*" = "ask";
        "git rebase*" = "ask";
        "git reset*" = "ask";
        "git checkout*" = "ask";
        rm = "ask";
        "rm *" = "ask";
        "python *" = "deny";
        "python3 *" = "deny";
        "pip *" = "deny";
        "pip3 *" = "deny";
        "npm *" = "ask";
      };

      mcp.servers.semble = {
        command = [ "${config.home.homeDirectory}/.local/share/mise/shims/semble" ];
        type = "local";
        protocol = "2026-07-28";
      };

      provider."llama.cpp" = {
        npm = "@ai-sdk/openai-compatible";
        name = "llama.cpp";
        options.baseURL = "http://localhost:9931/v1";
        models.local.name = "local";
      };
    };
  };

  xdg.configFile."opencode/plugins/copilot-models.js" = lib.mkIf config.programs.opencode.enable {
    source = ./plugins/copilot-models.js;
  };

  home.sessionVariables.OPENCODE_ENABLE_EXA = "1";

  programs.zsh.initContent = lib.mkOrder 550 ''
    if [[ -r "$HOME/projects/dotfiles/.env" ]]; then
      source "$HOME/projects/dotfiles/.env"
    fi
  '';

  # JSONC was never owned by this module; it can override the generated JSON.
  # Let Home Manager handle conflicts for AGENTS.md and the subagent normally.
  home.activation.checkLegacyOpencodeConfig = lib.mkIf config.programs.opencode.enable (
    lib.hm.dag.entryBefore [ "checkLinkTargets" ] ''
      legacy=${lib.escapeShellArg "${config.xdg.configHome}/opencode/opencode.jsonc"}
      if [ -e "$legacy" ] || [ -L "$legacy" ]; then
        printf 'Reconcile and back up %s outside the OpenCode config directory before activation. No files were removed.\n' "$legacy" >&2
        exit 1
      fi
    ''
  );
}
