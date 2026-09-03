{ ... }: {

  programs = {
    ssh = { enable = true; };
    keychain = {
      enable = true;
      keys = [ "id_rsa" ];
    };
  };

}
