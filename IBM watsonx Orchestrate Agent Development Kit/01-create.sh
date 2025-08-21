#!/bin/bash

# first let's source .env
source ./.env
echo "Your environmental variables:"
echo "WXO_API_KEY=$WXO_API_KEY"
echo "WXO_INST_URL=$WXO_INST_URL"
echo "WXA_AGENT_URL=$WXA_AGENT_URL"

orchestrate env activate --api-key "$WXO_API_KEY" ${WXO_LOC_ENV}

function cr_kb() {
    echo "Let's create new Knowledge Base"
    orchestrate knowledge-bases import -f knowledge/mynew_example_knowledgebase.yaml
}

function ls_kb() {
    echo "It's status:"
    orchestrate knowledge-bases status -n mynew_example_knowledgebase
    orchestrate knowledge-bases list
}

function cr_ex_ag() {
    echo "Let's devine and import external agent from watsonx.ai."
    orchestrate agents create \
        --name mynew_search_web \
        --title "my new search web agent" \
        --description "searches web and provides weather information about particular location." \
        --api ${WXA_AGENT_URL} \
        --auth-config '{"token": "'$WXA_API_KEY'"}' \
        --auth-scheme 'API_KEY' \
        --kind external \
        --tags "wx.ai" \
        --chat-params '{"stream": true}' \
        --config '{"hidden": false, "enable_cot": false}' \
        --nickname "search web" \
        --provider "wx.ai" \
        --output "agents/external/mynew_external_agent.yaml"
    # in the output file you will find the API_KEY, let's get rid of it before github commit
    cat agents/external/mynew_external_agent.yaml | sed "s/${WXA_API_KEY}/<YOUR_API_KEY>/g" > tmp.removeme
    mv tmp.removeme agents/external/mynew_external_agent.yaml
}

function ls_ag() {
    echo "Let's see all agents:"
    orchestrate agents list
}

function cr_ag() {
    echo "Let's import native agents"
    orchestrate agents import -f agents/native/mynew_native_main_agent.yaml
}


#cr_kb
#ls_kb
#cr_ex_ag
#ls_ag
cr_ag
ls_ag