
#!/bin/bash

# Function to count regular files in the current directory
count_files() {
    local total
    total=$(find . -maxdepth 1 -type f | wc -l)
    echo "$total"
}

# Get the actual number of files
actual_count=$(count_files)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

# Keep asking until the correct answer is entered
while true
do
    read -r -p "Enter your guess: " guess

    # Check whether the input is a valid number
    if ! [[ "$guess" =~ ^[0-9]+$ ]]
    then
        echo "Please enter a valid whole number."
    elif [ "$guess" -lt "$actual_count" ]
    then
        echo "Your guess is too low. Try again!"
    elif [ "$guess" -gt "$actual_count" ]
    then
        echo "Your guess is too high. Try again!"
    else
        echo "Congratulations! Your guess is correct!"
        echo "There are $actual_count files in this directory."
        break
    fi
done

echo "Thank you for playing!"