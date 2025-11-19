{ pkgs, ... }:

{
  # https://devenv.sh/basics/
  env = {
    __NV_PRIME_RENDER_OFFLOAD = "1";
    __NV_PRIME_RENDER_OFFLOAD_PROVIDER = "NVIDIA-G0";
    __GLX_VENDOR_LIBRARY_NAME = "nvidia";
    __VK_LAYER_NV_optimus = "NVIDIA_only";
  };

  # https://devenv.sh/packages/
  packages = with pkgs; [
    cudatoolkit
    cudaPackages.cudnn
    cudaPackages.cudnn-frontend
    gdb

    python313Packages.ruff
    python313Packages.jedi-language-server
    python313Packages.python-lsp-server
    python313Packages.ipykernel
    duckdb
  ];

  # https://devenv.sh/languages/
  languages = {
    c.enable = true;
    nix.enable = true;
    python = {
      enable = true;
      uv = {
        enable = true;
        sync.enable = true;
      };
    };
  };

  # https://devenv.sh/binary-caching/
  cachix.pull = [ "nix-community" ];

  # https://devenv.sh/processes/
  # processes.dev.exec = "${lib.getExe pkgs.watchexec} -n -- ls -la";

  # https://devenv.sh/scripts/
  scripts.hello.exec = ''
    echo "Hello, World!"
  '';

  # https://devenv.sh/basics/
  enterShell = ''
    hello         # Run scripts directly
    ${pkgs.git} --version # Use packages
  '';

  # https://devenv.sh/tasks/
  # tasks = {
  #   "myproj:setup".exec = "mytool build";
  #   "devenv:enterShell".after = [ "myproj:setup" ];
  # };

  # https://devenv.sh/tests/
  enterTest = ''
    echo "Running tests"
    git --version | grep --color=auto "${pkgs.git.version}"
  '';

  # https://devenv.sh/git-hooks/
  git-hooks.hooks = {
    clang-format.enable = true;
    nixfmt.enable = true;
    ruff.enable = true;
    ruff-format.enable = true;
  };

  # See full reference at https://devenv.sh/reference/options/
}
