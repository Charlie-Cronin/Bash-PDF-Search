#!/bin/bash
if [[ $(which pdfgrep) == '/usr/bin/pdfgrep' ]]; then
    echo "pdfgrep already installed"
else
    echo "updating apt"
    sudo apt-get update -y >/dev/null
    echo "installing pdfgrep"
    sudo apt-get install pdfgrep -y >/dev/null

    if [[ $(which pdfgrep) == '/usr/bin/pdfgrep' ]]; then
        echo "successfully installed"
    else
        echo "error occurred with installation"
        exit
    fi
fi


# once installed once, maybe set a flag in the actual .search_config file (the one with the sourcing loop) to make sure it will skip the install dialouge every subsequent time

echo ""
echo "Creating search config"

mkdir ~/.search_configs

# create a search config file that will source ~/.search_configs/*
# add this to the search config to source all the configs
# "for f in ~/.search_configs/*search_config; do [ -f \"$f\" ] && source \"$f\"; done"

touch ~/.search_config
echo 'for f in ~/.search_configs/*search_config; do [ -f "$f" ] && source "$f"; done' > ~/.search_config

if grep -q '^search' ~/.search_config; then
    echo "Found search_config"
    # this should hopefully make sure that all of the search variables are loaded before we continue
    source ~/.search_config
fi



# source the search file inside of the bashrc file, this ensures that the search config persists across reboots
echo ""
echo "Linking search config file"

if grep -q '^source ~/.search_config' ~/.bashrc; then
    echo "Link already exists! continue:"
else
    echo "source ~/.search_config" >> ~/.bashrc
    if grep -q '^source ~/.search_config' ~/.bashrc; then
        echo "successfully linked!"
    else
        echo "error occurred with linking"
        exit
    fi
fi


# select search path
if [[ $# -gt 0 ]]; then
    echo ""
    # maybe add a check to see if it is a valid path
    # this can be done by adding checks to see if it begins with the / or ~ character

    # add check to see if first argument is "help" or "h"
    # if so then run a help command and then exit
    echo "adding $1 as search path"
    c_path=$1
else
    echo ""
    echo "adding current directory as search path"
    c_path=$(pwd)
fi


echo $c_path
echo ""



# check to see if the file exists before creating, this bring up a yes or no prompt for the user of they want to replace the search prompt
# it will show something like

# warning! you are about to overwrite a search path!
# /path/to/path1 -> /path/to/path2
#
# overwrite?
# y/n

# the above can be done by using the already known to exist $search_path$2 variable that will point to the search path of the file of the same name we are replacing anyway
# then using the $c_path variable, a n response will exit and a y response will continue with the below code



if [[ $# -gt 1 ]]; then
    # to check if the file exists use this
    #if grep -q '^search' ~/.search_configs/$2_search_config; then
    # this will see if the file exists, if the file doesnt exist then we use the below statements as the else

    if grep -q '^search' ~/.search_configs/$2_search_config 2>/dev/null; then
        echo "warning! you are about to overwrite a search path!"

        source ~/.bashrc
        source ~/.search_config
        search_criteria="search_path$2"

        echo "${!search_criteria} -> $c_path"

        read -p "Overwrite? [y/n]" response
        if [[ $response != "y" && $response != "Y" ]]; then
            exit
        fi
    fi

    echo "export search_path$2=\"$c_path\"" > ~/.search_configs/$2_search_config
    echo "search$2(){ pdfgrep -i -r \"\$1\" \"\$search_path$2\"; }" >> ~/.search_configs/$2_search_config

    if grep -q '^search' ~/.search_configs/$2_search_config; then
        echo "Success!"
        echo "run the \"bash\" command to refresh your terminal, or open a new terminal instance"
        echo ""
        echo "to use the search command type \"search$2 <arg>\" where <arg> is the item you are searching for in your PDFs"
    fi
else
    # to check if the file exists use this
    #if grep -q '^search' ~/.search_configs/search_config; then
    # this will see if the file exists, if the file doesnt exist then we use the below statements as the else

    if grep -q '^search' ~/.search_configs/search_config 2>/dev/null; then
        echo "warning! default search path already exists!"

        source ~/.bashrc
        source ~/.search_config

        echo "$search_path -> $c_path"

        read -p "Overwrite? [y/n]" response
        if [[ $response != "y" && $response != "Y" ]]; then
            exit
        fi
    fi


    # the deafult search config doesnt have any leading underscore, meaning it cannot be overwritten accidentally
    echo "export search_path=\"$c_path\"" > ~/.search_configs/search_config
    echo "search(){ pdfgrep -i -r \"\$1\" \"\$search_path\"; }" >> ~/.search_configs/search_config

    if grep -q '^search' ~/.search_configs/search_config; then
        echo "Success!"
        echo "run the \"bash\" command to refresh your terminal, or open a new terminal instance"
        echo ""
        echo "to use the search command type \"search <arg>\" where <arg> is the item you are searching for in your PDFs"
    fi
fi
