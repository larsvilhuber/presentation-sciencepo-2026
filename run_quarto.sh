#!/bin/bash
# Render the presentation in this project's Docker image (see .myconfig.sh).
# Reuses the RStudio container from start_rstudio.sh if it is running.

. ./.myconfig.sh

# Render, then hand the output back to the host user: the container runs as
# root, so generated files would otherwise be root-owned.
HOST_IDS="$(id -u):$(id -g)"
scripta=(bash -c "bash presentation/render_presentation.sh; rc=\$?; chown -R $HOST_IDS _html .quarto presentation/qrcode.png presentation/qrcode.svg 2>/dev/null; chmod -R a+rX _html; exit \$rc")

if [[ -n "$(docker ps --quiet --filter "name=^${container}$")" ]]
then
  echo "Container is running, reusing it"
  docker exec -w /home/rstudio/project "$container" "${scripta[@]}"
else
  echo "Container is not running, starting it"
  docker run --rm -v "$WORKSPACE":/home/rstudio/project -w /home/rstudio/project $dockerrepo:$tag "${scripta[@]}"
fi
