# Sourcing the files
[[ -f ~/.bash_colors ]]    && source ~/.bash_colors
[[ -f ~/.bash_functions ]] && source ~/.bash_functions
[[ -f ~/.bash_aliases ]]   && source ~/.bash_aliases

# On start
ASCII_FILE=$(crf ~/Documents/ascii_art/)
output=$(neofetch --source "$ASCII_FILE")
echo "$output"

#exports
export PS1="┌─[${LIME_82}alex${NC}@${LIME_82}debian${NC}]─[${BLUE_27}\w${NC}]\n└─› "
