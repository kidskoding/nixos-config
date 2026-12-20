{...}: {
  flake.homeModules.dev = {pkgs, ...}: {
    home.packages = with pkgs; [
      awscli2 # aws cli
      azure-cli # azure cli
      databricks-cli # databricks cli
      devenv # nix-powered dev environments
      duckdb # analytical sql database cli
      harlequin # sql ide for the terminal
      markitdown # converts files to markdown
      mermaid-cli # renders mermaid diagrams
      mongosh # mongodb shell
      vi-mongo # mongodb tui
      postgresql # postgres
      sqlite # sqlite
      sshfs # mounts remote servers as local folders
      stripe-cli # stripe api testing
      terraform # infrastructure as code
    ];
  };
}
