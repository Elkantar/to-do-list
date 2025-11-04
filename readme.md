To-Do List Projects - Python & Lua with MySQL

Description
-----------
Ce dépôt contient deux implémentations d'une application To-Do List utilisant MySQL pour gérer les tâches : 
- Python
- Lua

Les deux projets fonctionnent de la même manière : ajouter, lister, marquer comme faite, supprimer des tâches.

Structure du dépôt
-----------------
```
/to-do-list
├── lua
│   ├── readme.md
│   └── todo.lua
├── python
│   ├── readme.md
│   └── todo.py
└── readme.md
```
Prérequis
----------
- MySQL 8.x installé et fonctionnel
- Utilisateur MySQL 'todo_user' configuré pour localhost
- Python 3.x + mysql-connector-python pour le projet Python
- Lua 5.x + LuaRocks + LuaSQL MySQL pour le projet Lua

Configuration MySQL
------------------
1. Connectez-vous à MySQL :
   sudo mysql

2. Créez la base et l’utilisateur :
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

Installation et utilisation

Python
------
1. Installer le connecteur MySQL :
   pip install mysql-connector-python

2. Lancer le script :
   python todo.py

3. Fonctions disponibles :
   - add_task(title, description="")
   - list_tasks()
   - mark_done(task_id)
   - delete_task(task_id)
   - show_help()

Exemple :
   python3 todo.py -add "Apprendre Python" "Projet MySQL"
   python3 todo.py -list
   python3 todo.py -done 1
   python3 todo.py -delete 2
   python3 todo.py -help

Lua
---
1. Installer LuaSQL MySQL :
   sudo apt install lua5.3 luarocks
   luarocks install luasql-mysql

2. Lancer le script avec les flags disponibles :
   - Ajouter une tâche :
       lua todo.lua -add "Titre" "Description"
   - Lister toutes les tâches :
       lua todo.lua -list
   - Marquer comme faite :
       lua todo.lua -done ID
   - Supprimer une tâche :
       lua todo.lua -delete ID
   - Afficher l’aide :
       lua todo.lua -help

Exemple :
   lua todo.lua -add "Apprendre Lua" "Projet MySQL"
   lua todo.lua -list
   lua todo.lua -done 1
   lua todo.lua -delete 2
   lua todo.lua -help

Notes
-----
- Les mots de passe MySQL sont vides pour un usage local.
- La connexion est limitée à localhost pour la sécurité.
- Fermer la connexion MySQL à la fin des scripts pour éviter les problèmes de verrouillage.

Auteur
------
Elkantar
