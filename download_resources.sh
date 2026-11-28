#!/bin/bash

# Downloads line-separated resources from a .txt input file into 
# an existing server at ./src. 
# The flags "--mods" and "--datapacks" are mutually exclusive.
#
# THIS IS NOT NEEDED IF YOU RUN copy_resources.sh

if [ "$1" == "--mods" ]; then
  if [ ! -f "./mods.txt" ]; then
    echo "Error: The ./mods.txt file does not exist."
    exit 1
  fi
  cd ./src/mods/

  # wget for each url
  while IFS= read -r url; do
    wget "$url"
  done < "../../mods.txt"
fi

if [ "$1" == "--datapacks" ]; then
  if [ ! -f "./datapacks.txt" ]; then
    echo "Error: The ./datapacks.txt file does not exist."
    exit 1
  fi
  cd ./src/world/datapacks/

  # wget for each url
  while IFS= read -r url; do
    wget "$url"
  done < "../../datapacks.txt"
fi

