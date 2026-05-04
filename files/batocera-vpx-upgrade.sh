#!/bin/bash

PAT="PUT YOU OWN github_pat HERE"
NEW_FOLDER_NAME=""
NEW_ARTIFACT_NAME=""

download_artifact()
{
    local REPO="$1"
    local TOKEN="$2"
    local BRANCH="$3"
    local WORKFLOW_NAME="$4"
    local KEY="$5"
	local VERSION="$6"
	
	local URL="https://api.github.com/repos/$REPO/actions/runs?branch=$BRANCH"
	echo "REPO :$REPO"
	echo "URL :$URL"

    local RUN_IDS=$(curl -s -H "Authorization: token $TOKEN" \
                      -H "Accept: application/vnd.github.v3+json" \
                      "https://api.github.com/repos/$REPO/actions/runs?branch=$BRANCH" | \
                      jq --arg workflow "$WORKFLOW_NAME" -r '
                        .workflow_runs[]
                        | select(.name==$workflow)
                        | .id
                      ')

    if [[ -z "$RUN_IDS" ]]; then
        echo "No successful runs for branch $BRANCH and workflow $WORKFLOW_NAME."
        exit 1
    fi

    local FOUND_ARTIFACT=""
    local FOUND_RUN_ID=""

    for RUN_ID in $RUN_IDS; do
        # CORRECTION ICI : Ajout de --arg v "$VERSION"
        ARTIFACT_DATA=$(curl -s -H "Authorization: token $TOKEN" \
                          -H "Accept: application/vnd.github.v3+json" \
                          "https://api.github.com/repos/$REPO/actions/runs/$RUN_ID/artifacts" | \
                          jq --arg key "$KEY" --arg v "$VERSION" '
                            [ .artifacts[] | select(.name | contains($key) and contains($v)) ] | .[0]
                          ')

        if [[ -n "$ARTIFACT_DATA" && "$ARTIFACT_DATA" != "null" ]]; then
            FOUND_ARTIFACT="$ARTIFACT_DATA"
            FOUND_RUN_ID="$RUN_ID"
            break
        fi
    done

    if [[ -z "$FOUND_ARTIFACT" || "$FOUND_ARTIFACT" == "null" ]]; then
        echo "No artifact matching \"$KEY\" and \"$VERSION\" found."
        exit 1
    fi

    ARTIFACT_NAME=$(echo "$FOUND_ARTIFACT" | jq -r '.name')
    local ARTIFACT_URL=$(echo "$FOUND_ARTIFACT" | jq -r '.archive_download_url')

    echo "Downloading ${ARTIFACT_NAME} from run $FOUND_RUN_ID..."
    curl -L -o "archive.tar.gz" -H "Authorization: token $TOKEN" "$ARTIFACT_URL"
    NEW_ARTIFACT_NAME="${ARTIFACT_NAME%.tar.gz}"
	
    echo "Uncompressing ${ARTIFACT_NAME}..."
	mkdir -p "${NEW_ARTIFACT_NAME}"
	tar xzf "archive.tar.gz" -C "${NEW_ARTIFACT_NAME}"
	
    echo "Rename plugin legacy"
    mv "./${NEW_ARTIFACT_NAME}/plugins/b2slegacy" "./${NEW_ARTIFACT_NAME}/plugins/_b2slegacy"
	
	# Install symlink
	echo "Install symlink"
	rm -rf /usr/bin/vpinball
	ln -s "/userdata/system/configs/vpinball/$NEW_ARTIFACT_NAME" /usr/bin/vpinball
	
	#
	# copy binary file with VPinballX_GL because /usr/lib/python3.12/site-packages/configgen/generators/vpinball/vpinballGenerator.py
	# launch by default the bin file named VPinballX_GL
	
	cp /usr/bin/vpinball/VPinballX_BGFX /usr/bin/vpinball/VPinballX_GL
	
	
	echo "Saving new link to lastest vpx build"
	batocera-save-overlay 200
	
}

#
# Download
#
cd /userdata/system/configs/vpinball
download_artifact "vpinball/vpinball" "$PAT" "master" "vpinball" "linux-x64-Release" "BGFX"
echo "done"

