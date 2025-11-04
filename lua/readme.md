Projet Todo List en Lua avec MySQL
==================================

Description
-----------
Ce projet est une simple application Todo List utilisant Lua et MySQL. 
Il permet de :
- Ajouter des tâches
- Lister les tâches
- Marquer une tâche comme faite
- Supprimer une tâche

Le script est utilisable en ligne de commande avec différents flags.

Prérequis
---------
- Lua 5.x installé
- LuaRocks installé (gestionnaire de modules Lua)
- MySQL installé et fonctionnel
- Module LuaSQL MySQL

Pour installer LuaSQL MySQL :
    sudo apt install lua5.3 luarocks
    luarocks install luasql-mysql

Configuration MySQL
------------------
1. Connectez-vous à MySQL en local :
    sudo mysql

2. Créez la base de données et l’utilisateur :
    CREATE DATABASE todo_app;
    CREATE USER 'todo_user'@'localhost' IDENTIFIED WITH mysql_native_password BY '';
    GRANT ALL PRIVILEGES ON todo_app.* TO 'todo_user'@'localhost';
    FLUSH PRIVILEGES;

3. Créez la table des tâches :
    USE todo_app;

    CREATE TABLE tasks (
        id INT AUTO_INCREMENT PRIMARY KEY,
        title VARCHAR(255) NOT NULL,
        description TEXT,
        done BOOLEAN DEFAULT FALSE,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    );

Utilisation
-----------
Exécuter le script avec les flags disponibles :

- Ajouter une tâche :
    lua todo.lua -add "Titre de la tâche" "Description optionnelle"

- Lister toutes les tâches :
    lua todo.lua -list

- Marquer une tâche comme faite :
    lua todo.lua -done ID

- Supprimer une tâche :
    lua todo.lua -delete ID

- Afficher l’aide :
    lua todo.lua -help

Exemple d’utilisation
--------------------
lua todo.lua -add "Apprendre Lua" "Projet MySQL"
lua todo.lua -list
lua todo.lua -done 1
lua todo.lua -delete 2
lua todo.lua -help

Notes
-----
- Le mot de passe de l’utilisateur MySQL est vide car c’est une utilisation locale privée.
- Le script utilise LuaSQL pour la connexion MySQL.
- Fermez toujours la connexion à MySQL à la fin pour éviter les problèmes de verrouillage.
