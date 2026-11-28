#!/bin/bash

# Copies resources from ./resources/xx/ into an existing server at ./src.
# The flags "--mods" and "--datapacks" are mutually exclusive.
#
# THIS IS NOT NEEDED IF YOU RUN download_resources.sh

if [ "$1" == "--mods" ]; then
  if [ ! -d "./resources/mods" ]; then
    echo "Error: The ./resources/mods folder does not exist."
    exit 1
  fi
  cp -r ./resources/mods/* ./src/mods/
fi

if [ "$1" == "--datapacks" ]; then
  if [ ! -d "./resources/datapacks" ]; then
    echo "Error: The ./resources/datapacks folder does not exist."
    exit 1
  fi
  cp -r ./resources/datapacks/* ./src/world/datapacks/
fi