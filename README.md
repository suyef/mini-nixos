# Minimal NixOS Flake Template (bspwm + sxbar + dmenu + Nixvim + AI Dev)

An ultra-minimal, battery- and memory-optimized NixOS Flake template configured declaratively with **Home Manager** and **Nixvim**. Designed to drop onto any laptop or workstation by replacing a single `hardware-configuration.nix` file.

---

## Architecture & Low-Memory / Battery Choices

| Layer | Choice | Why |
| :--- | :--- | :--- |
| **Window Manager** | `bspwm` + `sxhkd` | Tiny C X11 binaries (~5 MB RAM combined), zero idle wakeups |
| **Status Bar** | `sxbar` (built from `uint23/sxbar` flake input) | Suckless-inspired C bar, auto-pinned in `flake.lock` with no manual hashes |
| **Launcher / Terminal** | Patched `dmenu` (`dmenu-flexipatch`) + patched `st` (`st-flexipatch`) | Fuzzy/centered/bordered `dmenu` + full-featured `st` (ligatures, reflow/scrollback, sixel, undercurl, wide glyphs, Xresources) with minimal RAM and zero GPU idle wakeups |
| **Login** | Direct TTY1 `startx` | Eliminates GDM/SDDM/LightDM (~30–100 MB RAM saved) |
| **Networking** | `iwd` + `systemd-networkd` + `resolved` | ~4 MB RAM total (replaces NetworkManager + `wpa_supplicant` + ModemManager) |
| **Power & Memory** | `TLP` + `PowerTOP` + `thermald` + `zramSwap` (zstd) + `earlyoom` | Deep C-states, turbo boost disabled on battery, compressed RAM swap, batched disk writes |
| **Theming** | **Stylix** (`Wired MAGI` Base16) | Diegetic 90s CRT / *Lain* / *Evangelion* MAGI palette (phosphor black, warm cream text, MAGI amber, NERV crimson, oscilloscope green, muted violet) applied system-wide across Limine, TTY, `bspwm`, `sxbar`, `dmenu`, `st`, `dunst`, `tmux`, `fzf`, and Neovim |
| **Editor** | Neovim via **Nixvim** | `blink.cmp`, native LSP (lazy per filetype), `fzf-lua`, `oil.nvim`, `mini.nvim`, `codecompanion.nvim` |
| **AI Dev Stack** | `codecompanion.nvim`, `claude-code`, `opencode`, `aider-chat`, `aichat`, `uv`, `direnv` | API-first (zero idle background LLM daemons); per-project Nix `devShells` for Python/ML |

---

## Layout

```text
.
├── flake.nix                            # Inputs, overlays (iosevka-custom, sxbar, st, dmenu), Stylix, devShells
├── pkgs/
│   ├── dmenu.nix                        # Patched dmenu-flexipatch derivation
│   ├── iosevka-custom.nix               # Custom Iosevka font build plan
│   ├── st.nix                           # Full-featured st-flexipatch derivation
│   └── sxbar.nix                        # Derivation for uint23/sxbar
├── hosts/default/
│   ├── configuration.nix                # Bootloader, user, timezone, locale
│   └── hardware-configuration.nix       # Placeholder — replace on target machine
├── modules/nixos/
│   ├── minimal.nix                      # Stripped closure, ZRAM, earlyoom, journal caps, nix-ld
│   ├── power.nix                        # TLP, powertop, thermald, kernel power params
│   ├── networking.nix                   # iwd + systemd-networkd + systemd-resolved
│   ├── x11.nix                          # Minimal Xorg + startx, PipeWire
│   └── theme.nix                        # Stylix Wired/MAGI Base16 theme & fonts
└── home/
    ├── default.nix                      # Home Manager entry point
    ├── desktop/                         # .xinitrc, bspwm, sxhkd, sxbar, dmenu, st, dunst
    ├── shell/                           # Minimal bash, tmux, git, direnv, fzf, rg, fd, xh
    ├── nixvim/                          # Nixvim IDE + CodeCompanion AI setup
    └── ai/                              # claude-code, opencode, aider-chat, aichat, uv, env template
```

---

## Quickstart on Any Machine

1. **Customize defaults** in `flake.nix` (`user`, `host`, `system`, `stateVersion`) and `hosts/default/configuration.nix` (`time.timeZone`, `i18n.defaultLocale`).

2. **Replace the placeholder hardware configuration** on your target machine:
   ```bash
   # On a fresh NixOS installer or existing NixOS system:
   nixos-generate-config --show-hardware-config > hosts/default/hardware-configuration.nix
   ```
   *(Optional)* Add `noatime` to your `/` mount options and uncomment your CPU microcode (`intel` or `amd`).

3. **Initialize git** (Nix flakes only see tracked files):
   ```bash
   git init && git add .
   ```

4. **Build and switch**:
   ```bash
   sudo nixos-rebuild switch --flake .#tpad
   ```
   *(Available attributes: `tpad`, `default`, `minimal`, `nixos`, `tuna` — add your own hostname under `nixosConfigurations` in `flake.nix` if using bare `--flake .`.)*

5. **Set your user password** (on a fresh install):
   ```bash
   sudo passwd dev
   ```

6. **Connect to Wi-Fi** using `iwctl`:
   ```bash
   iwctl station wlan0 scan
   iwctl station wlan0 get-networks
   iwctl station wlan0 connect "<SSID>"
   ```

7. **Log in on TTY1** — `startx` launches `bspwm`, `sxhkd`, and `sxbar` automatically.

---

## AI Dev Setup

1. **Configure API keys** (kept outside `/nix/store`):
   ```bash
   cp ~/.config/ai/env.example ~/.config/ai/env
   chmod 600 ~/.config/ai/env
   nvim ~/.config/ai/env
   ```
   Uncomment the provider keys you use (`ANTHROPIC_API_KEY`, `OPENAI_API_KEY`, `GEMINI_API_KEY`, `OPENROUTER_API_KEY`). Bash loads them automatically and passes them to Neovim (`CodeCompanion`), `claude`, `opencode`, `aider`, and `aichat`.

2. **Python / ML isolated dev shell** (with `uv` + C++ runtime libs wired for native wheels):
   ```bash
   nix develop .#ai-python
   uv venv && source .venv/bin/activate
   ```

3. **On-demand local LLMs** (zero idle RAM/battery cost):
   ```bash
   nix run nixpkgs#llama-cpp -- -hf <org/repo> -p "Explain Nix flakes in 3 bullets"
   ```

---

## Keybindings

### Desktop (`bspwm` + `sxhkd`)
| Shortcut | Action |
| :--- | :--- |
| `Super + Enter` | Open terminal (`st`) |
| `Super + d` | Application launcher (`dmenu`) |
| `Super + Shift + a` | Launch OpenCode AI terminal |
| `Super + h/j/k/l` | Focus window (vim directions) |
| `Super + Shift + h/j/k/l` | Swap window |
| `Super + 1..6` / `Shift + 1..6` | Switch / move window to workspace |
| `Super + q` / `Shift + q` | Close / force-kill window |
| `Super + f` / `t` / `s` / `m` | Fullscreen / tiled / floating / monocle |
| `Super + Shift + x` | Lock screen (`slock`) |
| `Super + Alt + r` / `q` | Reload / quit `bspwm` |
| `Print` / `Super + Print` | Full / region screenshot to clipboard |

### Neovim (Leader = `Space`)
| Shortcut | Action |
| :--- | :--- |
| `<leader>ac` | Toggle CodeCompanion AI Chat |
| `<leader>ai` | Inline AI edit (normal or visual selection) |
| `<leader>aa` | AI Actions menu |
| `<leader>ff` / `fg` / `fb` | Find files / live grep / buffers (`fzf-lua`) |
| `-` | Open directory buffer (`oil.nvim`) |
| `gd` / `gr` / `K` | Go to definition / references / hover |
| `<leader>rn` / `ca` | LSP rename / code actions |

---

## Battery Tuning Tips

- Check live discharge wattage & tunables on battery with `sudo powertop`.
- If you're on a ThinkPad (or other laptop supporting charge thresholds), uncomment `START_CHARGE_THRESH_BAT0` / `STOP_CHARGE_THRESH_BAT0` in `modules/nixos/power.nix`.
- If you want Bluetooth later, flip `hardware.bluetooth.enable = true;` in `modules/nixos/power.nix`.
