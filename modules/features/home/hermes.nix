# Hermes Agent (Nous Research) — user-level, via the flake's Home Manager module.
# Picked up automatically by the import-tree in ../home.nix.
{ inputs, pkgs, ... }:

{
  imports = [ inputs.hermes-agent.homeManagerModules.default ];

  services.hermes-agent = {
    # Declarative ~/.hermes/config.yaml + managed mode. No daemon: the CLI is
    # the client. gateway.enable / backend.mode would need
    # users.users."lithanarianaren".linger = true on the NixOS side.
    enable = true;

    # `default` = full build with every optional extra (~700 MB closure).
    # `minimal` is the CLI + TUI without messaging/voice/search extras.
    package = inputs.hermes-agent.packages.${pkgs.stdenv.hostPlatform.system}.minimal;

    # ── API keys stay IMPERATIVE, the way pi keeps them in ~/.pi/agent/auth.json ──
    # Nothing is declared under `environment` / `environmentFiles`, and that is
    # the whole trick:
    #   * the module rewrites ~/.hermes/.env only when one of those options is
    #     set, so a hand-written .env survives every rebuild untouched;
    #   * `hermes auth add` writes the credential pool into ~/.hermes/auth.json
    #     (0600) and is NOT blocked by managed mode — managed mode only locks
    #     config.yaml and .env writes.
    #
    # So keys are added at runtime, two ways:
    #   hermes auth add strata --api-key <key>     # → ~/.hermes/auth.json pool
    #   echo 'STRATA_API_KEY=<key>' >> ~/.hermes/.env
    # and read with `hermes auth list`, dropped with `hermes auth remove strata`.
    #
    # Never put a key in `settings` or `environment`: both land in the world
    # readable /nix/store. Only the env var *name* below is in the store.

    settings = {
      model = {
        provider = "custom:strata-local";
        supports_vision = true;    # llama-server reports input_modalities [text, image] (mmproj attached)

        # Declared on purpose: ~/.hermes/config.yaml on disk still carries the
        # old LM Studio endpoint (192.168.1.153:1234). The module deep-merges
        # Nix keys over the file, so anything Nix does not name is preserved —
        # naming these keeps that stale base_url from shadowing the provider.
        base_url = "http://192.168.1.226:8080/v1";
        api_mode = "chat_completions";
      };

      # Named custom provider. /v1 is required here (pi omits it, Hermes does not).
      providers.strata = {
        api = "http://192.168.1.153:8080/v1";
        transport = "chat_completions";
        key_env = "STRATA_API_KEY";   # value lives in .env / auth.json, never here
        context_length = 204800;      # llama-server n_ctx (server reports 204800)
        discover_models = true;
      };
      providers.strata-public = {
        api = "http://38.180.216.239:11314/v1";
        transport = "chat_completions";
        key_env = "STRATA_API_KEY";   # value lives in .env / auth.json, never here
        context_length = 204800;      # llama-server n_ctx (server reports 204800)
        discover_models = true;
      };
      providers.strata-local = {
        api = "http://192.168.1.226:8080/v1";
        transport = "chat_completions";
        key_env = "STRATA_API_KEY";   # value lives in .env / auth.json, never here
        context_length = 204800;      # llama-server n_ctx (server reports 204800)
        discover_models = true;
      };

      terminal.backend = "local";

      # ── Toolsets ──
      # Two layers gate a toolset: agent.disabled_toolsets (global suppression,
      # applied LAST) and platform_toolsets.cli (an explicit saved list is
      # authoritative for that platform). Both are lists, and the config merge
      # REPLACES lists wholesale — so the full remaining list must be declared,
      # not just the removals. web/code_execution/todo/memory/session_search/
      # delegation/cronjob/search/clarify are deliberately absent from
      # disabled_toolsets and present in platform_toolsets.cli.
      agent.disabled_toolsets = [
        "a2a" "bot_room" "browser" "computer_use" "connections"
        "context_engine" "desktop_ui" "discord" "discord_admin" "feishu_doc"
        "feishu_drive" "image_gen" "kanban" "project" "setup"
        "spotify" "stt" "tts" "video" "video_gen" "x_search" "yuanbao"
      ];
      platform_toolsets.cli = [
        "file" "skills" "terminal" "vision"
        "web" "search" "code_execution" "todo" "memory" "session_search"
        "delegation" "cronjob" "clarify"
      ];

      # The memory tool needs the built-in store switched on too — the toolset
      # alone is not enough (memory.memory_enabled gates MEMORY.md/USER.md).
      memory = {
        memory_enabled = true;
        user_profile_enabled = true;
      };

      # Google Docs/Drive via community MCP server (OAuth desktop app).
      # Client ID/secret live in ~/.config/google-workspace-mcp/credentials.json
      # (file-based auth) — never here; only non-secret env goes into the store.
      mcp_servers.google-workspace = {
        command = "npx";
        args = [ "-y" "@dguido/google-workspace-mcp" ];
        env.GOOGLE_WORKSPACE_SERVICES = "docs,drive";
        timeout = 120;
      };
    };
  };

  # `hermes` on PATH + HERMES_HOME exported for interactive shells.
  programs.hermes-agent.enable = true;
}
