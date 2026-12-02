# Docker image for this project: built from Dockerfile-quarto (./build-docker.sh),
# with the project's renv.lock restored inside the image.
repo=presentation-sciencepo-2026
space=larsvilhuber
dockerrepo=$(echo $space/$repo | tr [A-Z] [a-z])
case $USER in
  codespace)
  WORKSPACE=/workspaces
  ;;
  *)
  WORKSPACE=$PWD
  ;;
esac
tag=2026-12-01
# Container name, derived from the repository directory so projects do not clash
container=rstudio-$(basename "$(git rev-parse --show-toplevel 2>/dev/null || pwd)")
