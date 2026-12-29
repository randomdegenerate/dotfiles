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
            # languages and build tools
            openjdk25
            gradle
            maven_4
            clang
            clang-tools
            nodejs
            nodejs_24
            lua
            typescript
            zig
            rustc
            cargo
            go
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
            typescript-language-server
            pyright
            gopls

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
            librewolf
            mysql-workbench
            zed-editor

            # remote desktop interface
            remmina

            # -----------------------------------

            # graphical apps and games
            droidcam
            inputs.nix-gaming.packages.${pkgs.stdenv.hostPlatform.system}.osu-stable
            osu-lazer-bin
            obsidian
            onlyoffice-desktopeditors
            libreoffice
            krita
            teams-for-linux
            vscodium
            vscode
            eclipses.eclipse-java
            planify
            helix
            video-trimmer
            prismlauncher
            (heroic.override {
              extraPkgs = pkgs': with pkgs'; [
                gamescope
                gamemode
              ];
            })
            atlauncher
        ];
}
