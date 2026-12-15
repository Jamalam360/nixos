{config, ...}: {
  sops.secrets.gitlab-runner-token = {};
  virtualisation.docker.enable = true;

  services.gitlab-runner = {
    enable = true;
    settings.concurrent = 2;
    clear-docker-cache.enable = true;
    services.default = {
      # CI_SERVER_URL=https://<gitlab>
      # CI_SERVER_TOKEN=glrt-...
      authenticationTokenConfigFile = config.sops.secrets."gitlab-runner-token".path;
      dockerImage = "debian:stable";
    };
  };

  systemd.services.gitlab-runner.onFailure = ["notify-failure@%n.service"];
}
