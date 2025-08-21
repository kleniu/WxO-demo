#!/bin/bash# first let's source .env
source ./.env
echo "Your environmental variables:"
echo "WXO_API_KEY=$WXO_API_KEY"
echo "WXO_INST_URL=$WXO_INST_URL"

orchestrate env activate --api-key "$WXO_API_KEY" rk-test-environment

orchestrate channels webchat embed --agent-name='mynew_agent' 