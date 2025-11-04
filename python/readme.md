# Todo App Python + MySQL (Local)

## Description
Application simple de gestion de tâches (todo) utilisant Python et MySQL.
Les tâches ont : titre, description, état fait ou non, date de création.

## Prérequis
- Python 3.x
- MySQL 8.x installé en local
- Connecteur Python MySQL : mysql-connector-python

## Installation

1. Créer la base et l’utilisateur MySQL :
   sudo mysql
   ---
   CREATE DATABASE IF NOT EXISTS todo_app;
   CREATE USER 'todo_user'@'localhost' IDENTIFIED WITH mysql_native_password BY '';
   GRANT ALL PRIVILEGES ON todo_app.* TO 'todo_user'@'localhost';
   FLUSH PRIVILEGES;
   EXIT;
   ---

2. Créer la table :
   USE todo_app;
   CREATE TABLE IF NOT EXISTS tasks (
       id INT AUTO_INCREMENT PRIMARY KEY,
       title VARCHAR(255) NOT NULL,
       description TEXT,
       done BOOLEAN NOT NULL DEFAULT FALSE,
       created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
   );

3. Installer le connecteur MySQL pour Python :
   pip install mysql-connector-python

## Utilisation
- Exécuter le script Python :
  python todo.py
- Les fonctions disponibles :
  - add_task(title, description="")
  - list_tasks()
  - mark_done(task_id)
  - delete_task(task_id)
  - show_help()
- exemple : 
```
    python3 todo.py -add "Apprendre Python" "Projet MySQL"
    python3 todo.py -list
    python3 todo.py -done 1
    python3 todo.py -delete 2
    python3 todo.py -help

```
## Notes
- L'utilisateur MySQL 'todo_user' est configuré pour ne pas demander de mot de passe pour un usage local.
- La connexion est limitée à localhost pour la sécurité.
