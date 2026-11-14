{ pkgs, ... }:

{
	programs.fish = {
		enable = true;
		shellAliases = {
            nixconfig="nvim ~/nixsystem/.";
            nixrebuild="sudo nixos-rebuild switch --flake ~/nixsystem/#GumiTeto";
			# developer aliases
			nix-shell="nix-shell --run $SHELL";
            "nix develop"="nix develop --command $SHELL";
			## Useful aliases
			# Replace ls with eza
			ls="eza -al --color=always --group-directories-first --icons=always"; # preferred listing
			la="eza -a --color=always --group-directories-first --icons=always";  # all files and dirs
			ll="eza -l --color=always --group-directories-first --icons=always";  # long format
			lt="eza -aT --color=always --group-directories-first --icons=always"; # tree listing
			"l."="eza -a | grep -e '^\.'";                                     # show only dotfiles

            # pdf viewing
            pdf="zathura --fork";
            mdview="pandoc $argv -o view.pdf && zathura --fork view.pdf -d1;";

            # lockin vim config 
            vi="NVIM_APPNAME=clean-nvim nvim";

		};
	};

	environment.systemPackages = with pkgs; [
		  eza
		  fishPlugins.pure
		  fishPlugins.grc
		  grc
	  ];
}
