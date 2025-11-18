# Add these to your ~/.zshrc
AOC="~/advent-of-code"
AOC_COOKIE="" # get this from the cookies tab in network tools on the AOC website

# Python Solution Aliases
alias paos="cd $AOC; python3 solution.py < in.txt"
alias paot="cd $AOC; echo -ne '\\e[0;34m'; python3 solution.py < test.txt; echo -ne '\\e[0m'"
alias paoc="aot; echo; aos"

# C++ Solution Aliases
# paos: Compiles C++ code, then runs the executable with 'in.txt' as input.
# The '&&' ensures the next command only runs if the previous one succeeded.
alias aos="cd \"$AOC\" && g++ -std=c++17 -Wall -Wextra solution.cpp -o solution && ./solution < in.txt"

# paot: Compiles C++ code, then runs the executable with 'test.txt' input, colored blue.
# -std=c++17: specifies the C++ standard to use.
# -o solution: names the output executable file 'solution'.
alias aot="cd \"$AOC\" && g++ -std=c++17 -Wall -Wextra solution.cpp -o solution && echo -ne '\\e[0;34m' && ./solution < test.txt; echo -ne '\\e[0m'"

# paoc: Runs the test, prints a newline, then runs the official input.
alias aoc="paot; echo; paos"

# BONUS: A simple compile-only alias, useful for checking for errors quickly.
alias aocp="cd \"$AOC\" && g++ -std=c++17 -Wall -Wextra solution.cpp -o solution"

# Funtion to download input data from Advent of Code website.
function aoc-load () {
    if [ $1 ]
    then
        curl --cookie "session=$AOC_COOKIE" https://adventofcode.com/$1/day/$2/input > in.txt
    else
        curl --cookie "session=$AOC_COOKIE" "$(echo `date +https://adventofcode.com/%Y/day/%d/input` | sed 's/\/0/\//g')" > in.txt
    fi
}