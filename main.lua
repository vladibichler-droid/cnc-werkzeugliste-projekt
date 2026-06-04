-- CNC-Werkzeugliste Projekt
-- Version 9: Abschlussversion
-- Sprache: Lua

local running = true
local fileName = "tools.txt"
local startMessage = ""

local tools = {}

local function createDefaultTools()
    tools = {
        {
            number = "T01",
            name = "Schaftfraeser",
            diameter = "10 mm",
            length = "60 mm",
            usage = "Schruppen"
        },
        {
            number = "T02",
            name = "Bohrer",
            diameter = "6 mm",
            length = "80 mm",
            usage = "Bohren"
        },
        {
            number = "T03",
            name = "Senker",
            diameter = "12 mm",
            length = "50 mm",
            usage = "Senken"
        }
    }
end

local function splitLine(line)
    local parts = {}

    for part in string.gmatch(line, "([^|]+)") do
        table.insert(parts, part)
    end

    return parts
end

local function loadTools()
    local file = io.open(fileName, "r")

    if file == nil then
        createDefaultTools()
        startMessage = "Keine Speicherdatei gefunden. Beispiel-Werkzeuge wurden erstellt."
        return
    end

    tools = {}

    for line in file:lines() do
        local parts = splitLine(line)

        if #parts == 5 then
            local tool = {
                number = parts[1],
                name = parts[2],
                diameter = parts[3],
                length = parts[4],
                usage = parts[5]
            }

            table.insert(tools, tool)
        end
    end

    file:close()

    if #tools == 0 then
        createDefaultTools()
        startMessage = "Speicherdatei war leer. Beispiel-Werkzeuge wurden erstellt."
    else
        startMessage = "Werkzeugliste wurde geladen. Anzahl Werkzeuge: " .. #tools
    end
end

local function saveTools()
    local file = io.open(fileName, "w")

    if file == nil then
        print("Fehler: Werkzeugliste konnte nicht gespeichert werden.")
        return
    end

    for _, tool in ipairs(tools) do
        file:write(tool.number .. "|" .. tool.name .. "|" .. tool.diameter .. "|" .. tool.length .. "|" .. tool.usage .. "\n")
    end

    file:close()
end

local function containsText(text, searchText)
    local lowerText = string.lower(text)
    local lowerSearchText = string.lower(searchText)

    return string.find(lowerText, lowerSearchText, 1, true) ~= nil
end

local function showTitle()
    print("======================================")
    print("        CNC-WERKZEUGLISTE")
    print("======================================")
    print("Lua Abschlussversion")
    print()
end

local function showStartMessage()
    if startMessage ~= "" then
        print(startMessage)
        print()
        startMessage = ""
    end
end

local function showMenu()
    print("Menue:")
    print("1) Werkzeugliste anzeigen")
    print("2) Neues Werkzeug hinzufuegen")
    print("3) Werkzeug suchen")
    print("4) Nach Einsatzbereich filtern")
    print("5) Werkzeug loeschen")
    print("6) Werkzeugliste speichern")
    print("7) Programminfo anzeigen")
    print("8) Programm beenden")
    print()
    io.write("Bitte Auswahl eingeben: ")
end

local function printTool(index, tool)
    print(index .. ") " .. tool.number .. " | " .. tool.name .. " | Durchmesser: " .. tool.diameter .. " | Laenge: " .. tool.length .. " | Einsatz: " .. tool.usage)
end

local function showToolList()
    print("Werkzeugliste:")
    print("--------------------------------------")

    if #tools == 0 then
        print("Noch keine Werkzeuge vorhanden.")
    else
        for index, tool in ipairs(tools) do
            printTool(index, tool)
        end
    end

    print("--------------------------------------")
    print("Anzahl Werkzeuge: " .. #tools)
    print()
end

local function addTool()
    print("Neues Werkzeug hinzufuegen")
    print("--------------------------------------")

    io.write("Werkzeugnummer eingeben, z. B. T04: ")
    local number = io.read()

    io.write("Werkzeugname eingeben, z. B. Planfraeser: ")
    local name = io.read()

    io.write("Durchmesser eingeben, z. B. 50 mm: ")
    local diameter = io.read()

    io.write("Laenge eingeben, z. B. 70 mm: ")
    local length = io.read()

    io.write("Einsatzbereich eingeben, z. B. Planfraesen: ")
    local usage = io.read()

    local newTool = {
        number = number,
        name = name,
        diameter = diameter,
        length = length,
        usage = usage
    }

    table.insert(tools, newTool)
    saveTools()

    print()
    print("Werkzeug wurde hinzugefuegt und gespeichert:")
    printTool(#tools, newTool)
    print()
end

local function toolMatchesSearch(tool, searchText)
    return containsText(tool.number, searchText)
        or containsText(tool.name, searchText)
        or containsText(tool.diameter, searchText)
        or containsText(tool.length, searchText)
        or containsText(tool.usage, searchText)
end

local function searchTool()
    print("Werkzeug suchen")
    print("--------------------------------------")
    io.write("Suchbegriff eingeben: ")

    local searchText = io.read()
    local foundCount = 0

    print()
    print("Suchergebnisse:")
    print("--------------------------------------")

    for index, tool in ipairs(tools) do
        if toolMatchesSearch(tool, searchText) then
            printTool(index, tool)
            foundCount = foundCount + 1
        end
    end

    if foundCount == 0 then
        print("Keine passenden Werkzeuge gefunden.")
    end

    print("--------------------------------------")
    print("Treffer: " .. foundCount)
    print()
end

local function filterByUsage()
    print("Nach Einsatzbereich filtern")
    print("--------------------------------------")
    io.write("Einsatzbereich eingeben, z. B. Bohren: ")

    local usageText = io.read()
    local foundCount = 0

    print()
    print("Gefilterte Werkzeuge:")
    print("--------------------------------------")

    for index, tool in ipairs(tools) do
        if containsText(tool.usage, usageText) then
            printTool(index, tool)
            foundCount = foundCount + 1
        end
    end

    if foundCount == 0 then
        print("Keine Werkzeuge fuer diesen Einsatzbereich gefunden.")
    end

    print("--------------------------------------")
    print("Treffer: " .. foundCount)
    print()
end

local function deleteTool()
    if #tools == 0 then
        print("Es gibt keine Werkzeuge zum Loeschen.")
        print()
        return
    end

    print("Werkzeug loeschen")
    print("--------------------------------------")
    showToolList()

    io.write("Nummer des Werkzeugs eingeben, das geloescht werden soll: ")
    local input = io.read()
    local toolIndex = tonumber(input)

    if toolIndex == nil or toolIndex < 1 or toolIndex > #tools then
        print()
        print("Ungueltige Nummer. Es wurde nichts geloescht.")
        print()
        return
    end

    local selectedTool = tools[toolIndex]

    print()
    print("Ausgewaehltes Werkzeug:")
    printTool(toolIndex, selectedTool)
    print()
    io.write("Dieses Werkzeug wirklich loeschen? j/n: ")

    local confirmation = io.read()

    if confirmation == "j" or confirmation == "J" then
        table.remove(tools, toolIndex)
        saveTools()

        print()
        print("Werkzeug wurde geloescht und die Liste wurde gespeichert.")
        print()
    else
        print()
        print("Loeschen wurde abgebrochen.")
        print()
    end
end

local function showProgramInfo()
    print("Programminfo")
    print("--------------------------------------")
    print("Projekt: CNC-Werkzeugliste Projekt")
    print("Version: 9 Abschlussversion")
    print("Sprache: Lua")
    print("Speicherdatei: " .. fileName)
    print("Funktionen:")
    print("- Werkzeuge anzeigen")
    print("- Werkzeuge hinzufuegen")
    print("- Werkzeuge suchen")
    print("- Nach Einsatzbereich filtern")
    print("- Werkzeuge loeschen")
    print("- Werkzeugliste speichern und laden")
    print("--------------------------------------")
    print()
end

local function handleChoice(choice)
    if choice == "1" then
        print()
        showToolList()
    elseif choice == "2" then
        print()
        addTool()
    elseif choice == "3" then
        print()
        searchTool()
    elseif choice == "4" then
        print()
        filterByUsage()
    elseif choice == "5" then
        print()
        deleteTool()
    elseif choice == "6" then
        print()
        saveTools()
        print("Werkzeugliste wurde gespeichert.")
        print()
    elseif choice == "7" then
        print()
        showProgramInfo()
    elseif choice == "8" then
        print()
        saveTools()
        print("Werkzeugliste wurde gespeichert.")
        print("Programm wird beendet. Bis spaeter, Vladi!")
        running = false
    else
        print()
        print("Ungueltige Auswahl. Bitte gib 1, 2, 3, 4, 5, 6, 7 oder 8 ein.")
        print()
    end
end

loadTools()

while running do
    showTitle()
    showStartMessage()
    showMenu()

    local choice = io.read()
    print()

    handleChoice(choice)

    if running then
        print("Druecke Enter, um zum Menue zurueckzukehren.")
        io.read()
        print()
    end
end