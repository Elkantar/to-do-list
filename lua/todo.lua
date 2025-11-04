#!/usr/bin/env lua
local luasql = require "luasql.mysql"
local env = luasql.mysql()
local conn = env:connect("todo_app", "todo_user", "", "localhost", 3306)

-- Fonctions pour gérer les tâches
local function add_task(title, description)
    description = description or ""
    local sql = string.format("INSERT INTO tasks (title, description) VALUES ('%s', '%s')",
                              title:gsub("'", "''"), description:gsub("'", "''"))
    conn:execute(sql)
    print("Tâche ajoutée : " .. title)
end

local function list_tasks()
    local cur = conn:execute("SELECT id, title, description, done, created_at FROM tasks")
    local row = cur:fetch({}, "a")
    while row do
        local status = tonumber(row.done) == 1 and "✔️" or "❌"
        print(string.format("%s - %s - %s - %s - %s",
              row.id, row.title, row.description, status, row.created_at))
        row = cur:fetch({}, "a")
    end
    cur:close()
end

local function mark_done(task_id)
    conn:execute(string.format("UPDATE tasks SET done = TRUE WHERE id = %d", task_id))
    print("Tâche " .. task_id .. " marquée comme faite.")
end

local function delete_task(task_id)
    conn:execute(string.format("DELETE FROM tasks WHERE id = %d", task_id))
    print("Tâche " .. task_id .. " supprimée.")
end

local function show_help()
    print([[
Usage :
    lua todo.lua -add "Titre" "Description"   : Ajouter une tâche
    lua todo.lua -list                        : Lister toutes les tâches
    lua todo.lua -done ID                      : Marquer une tâche comme faite
    lua todo.lua -delete ID                    : Supprimer une tâche
    lua todo.lua -help                         : Afficher ce message
]])
end

-- Gestion des arguments CLI
local args = {...}
if #args < 1 then
    show_help()
else
    local flag = args[1]:lower()
    if flag == "-add" then
        if #args < 2 then
            print("Erreur : il manque le titre de la tâche.")
            show_help()
        else
            add_task(args[2], args[3])
        end
    elseif flag == "-list" then
        list_tasks()
    elseif flag == "-done" then
        if #args < 2 then
            print("Erreur : il manque l'ID de la tâche.")
            show_help()
        else
            mark_done(tonumber(args[2]))
        end
    elseif flag == "-delete" then
        if #args < 2 then
            print("Erreur : il manque l'ID de la tâche.")
            show_help()
        else
            delete_task(tonumber(args[2]))
        end
    elseif flag == "-help" then
        show_help()
    else
        print("Flag inconnu : " .. flag)
        show_help()
    end
end

-- Fermer la connexion
conn:close()
env:close()
