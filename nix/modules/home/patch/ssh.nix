{ ... }: {
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings = {
      mini = {
        HostName = "192.168.1.251";
        User = "root";
      };
      dev = {
        HostName = "192.168.1.252";
        User = "patch";
      };
    };
  };
}
