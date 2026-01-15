#!/bin/bash

# Function to print text slowly, character by character
slow_echo() {
  text="$1"
  delay="$2" # Delay in seconds (e.g., 0.1 for a tenth of a second)

  # Iterate through each character of the string
  for ((i = 0; i < ${#text}; i++)); do
    # Print a single character without a newline (using printf or echo -n)
    printf "%s" "${text:$i:1}"
    # Flush the output buffer (optional, but ensures immediate display)
    # This might not be necessary in all terminals but helps
    # Note: 'fflush(stdout)' is a C function; direct bash equivalent is complex.
    # The sleep command itself might handle sufficient delay.

    # Introduce a delay
    sleep "$delay"
  done
  # Print a final newline after the entire string is done
  printf "\n"
}

#Need to add a checker to make sure that only numbers are entered and that those numbers are 0-5
clear
sleep 1
echo "Welcome to Persona Obeisance"
sleep 1
slow_echo "Give yourself an honest grade, ranging from 0 to 5 on each Stat" 0.1
sleep 1
slow_echo "Your Lucidity:" 0.1
read lucStat
slow_echo 'Your Charm:' 0.1
read chaStat
slow_echo 'Your Courage:' 0.1
read couStat
slow_echo 'Your Sociability:' 0.1
read socStat
slow_echo 'Your Diligence:' 0.1
read dilStat

#This is where I'm going to store each stat's x and y values for the 200x200 pentagon so I can invoke it with image-magick
lucLvlx=(100 100 100 100 100 100)
lucLvly=(106 89 70 44 24 3)

chaLvlx=(100 87 67 46 26 10)
chaLvly=(106 102 96 89 82 77)

couLvlx=(100 91 79 65 54 44)
couLvly=(106 122 139 162 179 194)

socLvlx=(100 109 121 135 145 156)
socLvly=(106 122 140 161 179 194)

dilLvlx=(100 116 135 155 171 190)
dilLvly=(106 102 95 89 84 77)

#This is the hard part where I need to use the image-magick commands to draw a pentagon by turning read stats into the character level x and y's
magick ~/code/co/pentagon-template.png -stroke cyan -strokewidth 1 -draw "line ${lucLvlx[$lucStat]},${lucLvly[$lucStat]} ${chaLvlx[$chaStat]},${chaLvly[$chaStat]}" ~/code/co/output.png
magick ~/code/co/output.png -stroke cyan -strokewidth 1 -draw "line ${chaLvlx[$chaStat]},${chaLvly[$chaStat]} ${couLvlx[$couStat]},${couLvly[$couStat]}" ~/code/co/output.png
magick ~/code/co/output.png -stroke cyan -strokewidth 1 -draw "line ${couLvlx[$couStat]},${couLvly[$couStat]} ${socLvlx[$socStat]},${socLvly[$socStat]}" ~/code/co/output.png
magick ~/code/co/output.png -stroke cyan -strokewidth 1 -draw "line ${socLvlx[$socStat]},${socLvly[$socStat]} ${dilLvlx[$dilStat]},${dilLvly[$dilStat]}" ~/code/co/output.png
magick ~/code/co/output.png -stroke cyan -strokewidth 1 -draw "line ${dilLvlx[$dilStat]},${dilLvly[$dilStat]} ${lucLvlx[$lucStat]},${lucLvly[$lucStat]}" ~/code/co/output.png

#Here we go
kitten icat ~/code/co/output.png
slow_echo "Your stats are $lucStat, $chaStat, $couStat, $socStat, $dilStat" 0.1
slow_echo "Would you like to give a name to this new Archetype?" 0.1
echo "[y]es or [n]o?"
read sig

yes="y"
no="n"

if [[ "$sig" == "$yes" ]]; then
  echo "What would you like to name it?"
  read newArch

  #For each new Archetype it will create a folder to hold its information
  mkdir -p ~/code/co/archetypes/"$newArch"
  cp ~/code/co/output.png ~/code/co/archetypes/"$newArch"/"$newArch"_stats.png
  date >~/code/co/archetypes/"$newArch"/date.txt
  echo "$lucStat $chaStat $couStat $socStat $dilStat" >~/code/co/archetypes/"$newArch"/stats.txt
  touch ~/code/co/archetypes/"$newArch"/morning-report.txt
  touch ~/code/co/archetypes/"$newArch"/reliefs.txt
  touch ~/code/co/archetypes/"$newArch"/points-of-interest.txt
  cd ~/code/co/archetypes/"$newArch"
  nvim morning-report.txt
  # bash menu.bash
else
  slow_echo "Very Well" 0.1
  sleep 1
  clear && fastfetch --logo ~/Documents/aigis.txt

  cd ~/code/co/archetypes/"$newArch"
fi
