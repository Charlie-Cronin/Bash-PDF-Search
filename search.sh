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

echo ""
echo "Linking search config file"

source ~/.search_config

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
echo ""

echo "adding current directory as search path"


if [[ $# -gt 0 ]]; then
    c_path=$1
else
    c_path=$(pwd)
fi


echo $c_path
echo ""

# might need to fix the appending system to make it a bit more dynamic? might want to remove specified lines in the future if the first argument is rm, add a way to remove entries, if an entry (including default) already exists, ask if you want to overwrite it, etc

if [[ $# -gt 1 ]]; then
    echo "export search_path$2=\"$c_path\"" >> ~/.search_config
    echo "search$2(){ pdfgrep -i -r \"\$1\" \"\$search_path$2\"; }" >> ~/.search_config

else
    echo "export search_path=\"$c_path\"" > ~/.search_config
    echo "search(){ pdfgrep -i -r \"\$1\" \"\$search_path\"; }" >> ~/.search_config
fi


if grep -q '^search' ~/.search_config; then
    echo "Success!"
fi
source ~/.bashrc
source ~/.search_config
