#!/usr/bin/env bash
# File: guessinggame.sh

function get_file_count {
    ls -1 | wc -l
}

correct=$(get_file_count)
guess=-1

echo "Bienvenue dans le jeu de devinette !"
echo "Combien de fichiers se trouvent dans le répertoire actuel ?"

while [[ $guess -ne $correct ]]
do
    read -p "Entrez votre estimation : " guess

    if [[ ! $guess =~ ^[0-9]+$ ]]
    then
        echo "Veuillez entrer un nombre valide."
    elif [[ $guess -lt $correct ]]
    then
        echo "C'est trop bas ! Essayez encore."
    elif [[ $guess -gt $correct ]]
    then
        echo "C'est trop haut ! Essayez encore."
    else
        echo "Félicitations ! Vous avez trouvé le bon nombre de fichiers ($correct)."
    fi
done
