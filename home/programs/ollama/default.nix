{ config, pkgs, lib, ... }:
{
  # darwin: run `ollama serve` as a launchd user agent at login.
  services.ollama = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
    enable = true;
  };

  # The upstream module only restarts on crash, so start it at load and log
  # to ~/Library/Logs/ollama.log to make failures debuggable.
  launchd.agents.ollama.config = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
    RunAtLoad = true;
    StandardOutPath = "${config.home.homeDirectory}/Library/Logs/ollama.log";
    StandardErrorPath = "${config.home.homeDirectory}/Library/Logs/ollama.log";
  };

  home.packages = [ pkgs.ollama ];
}
