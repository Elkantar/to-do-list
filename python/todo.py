#!/usr/bin/env python3
import mysql.connector
import sys

# Connexion à MySQL
conn = mysql.connector.connect(
    host="localhost",
    user="todo_user",
    password="",   # vide
    database="todo_app"
)

cursor = conn.cursor()

# Fonctions pour gérer les tâches
def add_task(title, description=""):
    sql = "INSERT INTO tasks (title, description) VALUES (%s, %s)"
    cursor.execute(sql, (title, description))
    conn.commit()
    print(f"Tâche ajoutée : {title}")

def list_tasks():
    cursor.execute("SELECT id, title, description, done, created_at FROM tasks")
    tasks = cursor.fetchall()
    for t in tasks:
        status = "✔️" if t[3] else "❌"
        print(f"{t[0]} - {t[1]} - {t[2]} - {status} - {t[4]}")

def mark_done(task_id):
    cursor.execute("UPDATE tasks SET done = TRUE WHERE id = %s", (task_id,))
    conn.commit()
    print(f"Tâche {task_id} marquée comme faite.")

def delete_task(task_id):
    cursor.execute("DELETE FROM tasks WHERE id = %s", (task_id,))
    conn.commit()
    print(f"Tâche {task_id} supprimée.")

def show_help():
    print("""
Usage :
    python3 todo.py -add "Titre" "Description"     : Ajouter une tâche
    python3 todo.py -list                          : Lister toutes les tâches
    python3 todo.py -done ID                        : Marquer une tâche comme faite
    python3 todo.py -delete ID                      : Supprimer une tâche
    python3 todo.py -help                           : Afficher ce message
""")

# Gestion des arguments
if __name__ == "__main__":
    if len(sys.argv) < 2:
        show_help()
    else:
        flag = sys.argv[1].lower()

        if flag == "-add":
            if len(sys.argv) < 3:
                print("Erreur : il manque le titre de la tâche.")
                show_help()
            else:
                title = sys.argv[2]
                description = sys.argv[3] if len(sys.argv) > 3 else ""
                add_task(title, description)

        elif flag == "-list":
            list_tasks()

        elif flag == "-done":
            if len(sys.argv) < 3:
                print("Erreur : il manque l'ID de la tâche.")
                show_help()
            else:
                mark_done(int(sys.argv[2]))

        elif flag == "-delete":
            if len(sys.argv) < 3:
                print("Erreur : il manque l'ID de la tâche.")
                show_help()
            else:
                delete_task(int(sys.argv[2]))

        elif flag == "-help":
            show_help()
        else:
            print("Flag inconnu :", flag)
            show_help()

# Fermer la connexion
cursor.close()
conn.close()
