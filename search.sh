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


c_path=$(pwd)
echo $c_path
echo ""

echo "export search_path=\"$c_path\"" > ~/.search_config
echo "search(){ pdfgrep -i -r \"\$1\" \"\$search_path\"; }" >> ~/.search_config

if grep -q '^search(){ pdfgrep -i -r' ~/.search_config; then
    echo "Success!"
fi
source ~/.bashrc
