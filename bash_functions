
cc() {
    local arg="$1"
    if [[ -z "$arg" ]]; then
        echo "Usage: cc <source_file.c>"
        return 1
    fi
    command gcc "$arg" -o "${arg%.c}"
}


csdl() {
	local arg="$1"
	if [[ -z "$arg" ]]; then 
		echo "Usage: csdl <source_file.c> (only for this session)"
		return 1;
	fi 
	command gcc SDL.c -o SDL -I"$HOME/SDL2/include" -L"$HOME/SDL2/lib" -lSDL2 -lm
}

finddir() {
    if [ -z "$1" ]; then
        echo "Usage: finddir <folder_name>"
        return 1
    fi
    find . -type d -name "$1" 2>/dev/null
}

findfile() {
    if [ -z "$1" ]; then
        echo "Usage: findfile <file_name>"
        return 1
    fi
    find . -type f -name "$1" 2>/dev/null
}

jce() {
    if [ -z "$1" ]; then
        echo "Please specify at least one file you don't want to compile."
        return 1
    fi

    exclude_pattern=$(printf "%s|" "$@")
    exclude_pattern=${exclude_pattern%|}

    javac $(ls *.java | grep -v -E "$exclude_pattern")
}

search_word_in_folder() {
    local word="$1"

	RED='\033[0;31m'
	NC='\033[0m' # No Color

    if [[ -z "$word" ]]; then
        echo "Usage: search_word_in_folder <word> "
        return 1
    fi
    escaped_word=$(printf '%s\n' "$word" | sed 's/[.[\*^$]/\\&/g')

    grep -rnw . -e "$word" | sed "s/$escaped_word/${RED}&${NC}/g"

}

crf() {
    #!/bin/bash

    file_path=""


    # Checks

    if [ "$#" -gt 1 ]; then
        echo "Usage ./choose_random_file <folderPath>"
        exit
    fi


    if [ ! -d $1 ]; then
        echo "Please indicate a directory"
        exit
    fi


    [[ $# = 0 ]] && file_path="*" || file_path="$1*"

    if [ -z "$( ls -A $file_path )" ]; then
        echo "The selected file is empty"
        exit
    fi


    # Logic

    files=()

    for file in $file_path
    do  
        if [ ! -d $file ]; then
            files+=($file)
        fi
    done

    random_file_index=$(($RANDOM % ${#files[@]}))
    echo ${files[random_file_index]}

}

