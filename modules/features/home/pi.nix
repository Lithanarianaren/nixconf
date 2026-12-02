{ pkgs, ... }:

{
  home.packages = [ pkgs.pi-coding-agent ];

  # Strata inference server (llama.cpp router-compatible API).
  # No /v1: pi appends it for the inference endpoint.
  #
  # The API key is NOT set here. Store it with `pi` -> /login llama.cpp,
  # which writes it to ~/.pi/agent/auth.json (mode 0600). Models are
  # discovered from the server, so no models.json entry is needed.
  home.sessionVariables.LLAMA_BASE_URL = "http://192.168.1.153:8080";
}
