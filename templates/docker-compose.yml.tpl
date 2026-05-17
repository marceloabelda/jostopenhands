services:
  openhands:
    image: docker.all-hands.dev/all-hands-ai/openhands:${openhands_version}
    container_name: openhands
    pull_policy: always
    restart: unless-stopped
    ports:
      - "3000:3000"
    volumes:
      - /var/run/docker.sock:/var/run/docker.sock
      - ${workspace_dir}:/opt/workspace_base
    environment:
      - SANDBOX_RUNTIME_CONTAINER_IMAGE=docker.all-hands.dev/all-hands-ai/runtime:${openhands_version}-nikolaik
      - SANDBOX_USER_ID=1000
      - WORKSPACE_MOUNT_PATH=${workspace_dir}
      - SANDBOX_RUNTIME=${sandbox_runtime}
    extra_hosts:
      - "host.docker.internal:host-gateway"
