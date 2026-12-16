{ pkgs, ... }:

{
  home.packages = with pkgs; [
    claude-code
    opencode
    codex 
    antigravity-cli
    herdr
    aider-chat
    aichat
    uv
    gh
  ];

  xdg.configFile."ai/env.example".text = ''
    # Copy to ~/.config/ai/env (chmod 600) so secrets stay out of /nix/store
    # export ANTHROPIC_API_KEY=""
    # export OPENAI_API_KEY=""
    # export GEMINI_API_KEY=""
    # export OPENROUTER_API_KEY=""
  '';
}
