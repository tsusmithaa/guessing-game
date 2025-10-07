#!/usr/bin/env bash
# File: guessinggame.sh

function ask_guess {
  echo "How many files are in the current directory?"
  read guess
}

num_files=$(ls -1 | wc -l)
guess=-1

while [[ $guess -ne $num_files ]]
do
  ask_guess
  if [[ $guess -lt $num_files ]]
  then
    echo "Your guess is too low. Try again!"
  elif [[ $guess -gt $num_files ]]
  then
    echo "Your guess is too high. Try again!"
  else
    echo "Congratulations! You guessed correctly — there are $num_files files."
  fi
done
