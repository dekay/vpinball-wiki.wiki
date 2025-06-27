#!/bin/bash

PAT=""

download_artifact()
{
    local REPO="$1"
    local TOKEN="$2"
    local BRANCH="$3"
    local WORKFLOW_NAME="$4"
    local SUFFIX="$5"

    local RUN_ID=$(curl -s -H "Authorization: token $TOKEN" \
                   -H "Accept: application/vnd.github.v3+json" \
                   "https://api.github.com/repos/$REPO/actions/runs?branch=$BRANCH" | \
                   jq --arg workflow "$WORKFLOW_NAME" \
                   '.workflow_runs[] | select(.conclusion=="success" and .name==$workflow) | .id' | head -n 1)

    if [[ -z "$RUN_ID" ]]; then
        echo "No matching run found for branch $BRANCH and workflow name $WORKFLOW_NAME."
        exit
    fi

    local ARTIFACT_DATA=$(curl -s -H "Authorization: token $TOKEN" \
                          -H "Accept: application/vnd.github.v3+json" \
                          "https://api.github.com/repos/$REPO/actions/runs/$RUN_ID/artifacts" | \
                          jq --arg suffix "$SUFFIX" \
			  '.artifacts[] | select(.name | contains("GL")) | select(.name | endswith($suffix))') 
                          #'.artifacts[] | select(.name | endswith($suffix))')

    local ARTIFACT_URL=$(echo "$ARTIFACT_DATA" | jq -r '.archive_download_url')

    ARTIFACT_NAME=$(echo "$ARTIFACT_DATA" | jq -r '.name')

    cd /userdata/system/configs/vpinball

    rm -rf "${ARTIFACT_NAME}"
    mkdir "${ARTIFACT_NAME}"
    cd "${ARTIFACT_NAME}"

    echo "Downloading ${ARTIFACT_NAME}..."
    curl -L -o "${ARTIFACT_NAME}.zip" -H "Authorization: token $TOKEN" "$ARTIFACT_URL"

    echo "Uncompressing ${ARTIFACT_NAME}..."
    unzip "${ARTIFACT_NAME}.zip"
    tar xzvf "${ARTIFACT_NAME}.tar.gz"

    rm "${ARTIFACT_NAME}.zip"
    rm "${ARTIFACT_NAME}.tar.gz"
}

#
# Download 
#

download_artifact "vpinball/vpinball" "$PAT" "master" "vpinball" "linux-x64-Release"
#download_artifact "jsm174/vpinball" "$PAT" "dof-start" "vpinball" "linux-x64-Release"

#
# Install symlink
#

rm -rf /usr/bin/vpinball
ln -s "/userdata/system/configs/vpinball/${ARTIFACT_NAME}" /usr/bin/vpinball

#
# Save overlay
#

batocera-save-overlay 200
