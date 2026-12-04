#!/bin/bash
set -e

# use ./builder.sh ghrepo-link dockerhub-link
if [ "$#" -ne 2 ]; then
  echo "Usage: ./builder.sh <github-repo> <docker-image>"
  exit 1
fi
git clone "https://github.com/$1" cloned-repo
cd cloned-repo
docker build -t $2 .
docker push $2
