# TODO LIST FOR NIXOS CONFIG

In no particular order,

- Configure hiawatha-specific settings, etc.
    - 2026-11-28: Haven't had to change these substantially in many months. Can probably hunt down any specific comments and maybe close this out.
- Configure software
    - Configure Neovim
        - Look into additional plugins?
        - Should nvim configuration actually be system-wide since install is system-wide?
        - 2026-11-28: This has been replaced by evil-helix for quite some time. Seems to do everything I need.
    - Configure Solaar Rules declaratively?
- Experiment with new software
    - Rust-based utilities (See NoBoilerPlate video)
        - uutils coreutils?
        - gitui?
        - ncspot -- is there a youtube equivalent?
        - presenterm?
- Change wallpaper dir again?
    - users/${username}/${hostname}.jpg would allow any user to select per-host wallpapers
    - would have to pass username from shell or something rather than from nixos flake as-is
    - ... because currently it would be static, and would not improve this.
- Take another look at hosts/system concept... figure out which programs should really be universal
- Related to above: clean up/refactor codebase. Addition of server has raised some questions as to what ought to be universal. It's a mess right now.
