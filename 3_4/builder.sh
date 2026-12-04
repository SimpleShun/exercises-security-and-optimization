#!/bin/sh
set -e

help(){
	echo "./builder.sh <github-repo> <dockerhub-repo>"
	exit 1
}

if [[ "$#" -ne 2 ]];then
	help
fi

GITHUB_REPO=$1
DOCKER_REPO=$2
TMP_DIR=$(mktemp -d)

git clone "https://github.com/$GITHUB_REPO" "$TMP_DIR"
cd "$TMP_DIR"
docker build -t $DOCKER_REPO
docker login --username=$DOCKER_USER --password=$DOCKER_PWD
docker push $DOCKER_REPO
