# Bash-PDF-Search
A utility for searching through PDFs using a bash script and the PDF grep command, simplifies the usage for when you are searching through the same folder frequently

> [!WARNING]
> only works on operating systems using the apt package manager! please adjust the script for your package manager if it does not match!

## How to install 
download the search.sh file and put it in the directory with all your PDF's (or a parent directory) and run this command to make the script executable 
```bash
  sudo chmod +x search.sh
```

run the command in your terminal using 
```bash
  ./script.sh
```
or
```bash
  ./script.sh [dir]
```
or
```bash
  ./script.sh [dir] [ID]
```

this will run the installer script and create a bash function called "search" or "searchID" where ID is the name of the ID you entered as an optional variable, the command can be run as follows 

```bash
  search "search criteria"
```
or
```bash
  searchID "search criteria"
```


## What does the script do?
updates apt 
installs pdfgrep using apt (if not already installed)

creates a .search-config file in your home directory and links it to your bashrc so you can access the bash function and variables 


