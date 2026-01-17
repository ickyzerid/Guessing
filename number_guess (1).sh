#!/bin/bash
# Number Guessing Game
# FreeCodeCamp project

# Connect to the number_guess database
PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

# Generate a random number between 1 and 1000
SECRET=$(( RANDOM % 1000 + 1 ))
ATTEMPTS=0

# Prompt user for username
echo "Enter your username:"
read USERNAME

# Check if the user exists in the database
USER_DATA=$($PSQL "SELECT user_id, games_played, best_game FROM users WHERE username='$USERNAME';")

if [[ -z $USER_DATA ]]; then
  echo "Welcome, $USERNAME! It looks like this is your first time here."
  # INSERT tanpa menampilkan pesan PostgreSQL
  $PSQL "INSERT INTO users(username, games_played, best_game) VALUES('$USERNAME', 0, NULL);" > /dev/null
else
  IFS='|' read USER_ID GAMES_PLAYED BEST_GAME <<< "$USER_DATA"
  echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi


# Start the guessing game
echo "Guess the secret number between 1 and 1000:"

while true
do
  read GUESS
  ((ATTEMPTS++))

  # Validate input is an integer
  if ! [[ $GUESS =~ ^[0-9]+$ ]]
  then
    echo "That is not an integer, guess again:"
    continue
  fi

  # Compare guess to secret number
  if (( GUESS < SECRET )); then
    echo "It's higher than that, guess again:"
  elif (( GUESS > SECRET )); then
    echo "It's lower than that, guess again:"
  else
  # Correct guess
  echo "You guessed it in $ATTEMPTS tries. The secret number was $SECRET. Nice job!"

  # Update stats
  if [[ -z $USER_DATA ]]; then
    $PSQL "UPDATE users SET games_played=1, best_game=$ATTEMPTS WHERE username='$USERNAME';" > /dev/null
  else
    $PSQL "UPDATE users SET games_played=games_played+1 WHERE username='$USERNAME';" > /dev/null
    if [[ -z $BEST_GAME || $ATTEMPTS -lt $BEST_GAME ]]; then
      $PSQL "UPDATE users SET best_game=$ATTEMPTS WHERE username='$USERNAME';" > /dev/null
    fi
  fi

  break
fi
done
