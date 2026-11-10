{pkgs, inputs, ... }:
{
  # Users
  users.users.sandil = {
   	isNormalUser = true;
	extraGroups = [ "wheel" "networkmanager" "docker" "audio" "input" ]; # Enable ‘sudo’ for the user.
	shell = pkgs.fish;
  };

  users.extraGroups.vboxusers.members = [ "sandil" ];

  users.users.sandil.packages =
        with pkgs;
        [
            # languages
            clang
            jdk25
            nodejs
            jdk
            nodejs_24
            lua
            typescript
            zig
            rustc
            cargo

            # python
            uv
            python3
            #LaTeX
            texliveFull
            (pkgs.zathura.override {
                plugins = with pkgs.zathuraPkgs; [ zathura_pdf_mupdf zathura_cb ];
            })
            pandoc

            #language servers
            lua-language-server
            nixd
            jdt-language-server

            # dev tools
            netcat-gnu
            tmux
            zellij
            gh
            rustcat

            # AI BULLSHIT
            opencode
            ollama
            llama-cpp-rocm

            # dev apps
            ungoogled-chromium
            mysql-workbench
            eclipses.eclipse-java
            zed-editor

            # remote desktop interface
            remmina

            # -----------------------------------

            # graphical apps and games
            inputs.nix-gaming.packages.${pkgs.stdenv.hostPlatform.system}.osu-stable
            osu-lazer-bin
            obsidian
            onlyoffice-desktopeditors
            krita
            vscodium
            spotify
            planify
            helix
            (prismlauncher.override {
            # Add binary required by some mod
            additionalPrograms = [ ffmpeg ];
            # Change Java runtimes available to Prism Launcher
            jdks = [
              graalvmPackages.graalvm-ce
              zulu8
              zulu17
              zulu
            ];
            })
        ];
}
