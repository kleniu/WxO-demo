#!/bin/bash

# first let's source .env
source ./.env
echo "Your environmental variables:"
echo "WXO_API_KEY=$WXO_API_KEY"
echo "WXO_INST_URL=$WXO_INST_URL"
echo "WXO_LOC_ENV=$WXO_LOC_ENV"

function cr_loc_env() {
    orchestrate env add --name ${WXO_LOC_ENV} --url ${WXO_INST_URL} --type ibm_iam
} 

function activate_local_env() {
    orchestrate env activate --api-key ${WXO_API_KEY} ${WXO_LOC_ENV}
    orchestrate env list
}

activate_local_env
