
--========================================
--          SPAMZX HUB
--          Version 1.0
--========================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "SPAMZX_HUB"
gui.ResetOnSpawn = false

local success = pcall(function()
    gui.Parent = game:GetService("CoreGui")
end)

if not success then
    gui.Parent = player:WaitForChild("PlayerGui")
end

local purple = Color3.fromRGB(155, 65, 255)
local dark = Color3.fromRGB(13, 10, 20)
local panel = Color3.fromRGB(27, 20, 39)
local white = Color3.fromRGB(245, 240, 255)
local muted = Color3.fromRGB(175, 155, 200)

local translations = {
    ["Português"] = {
        "Veículos", "Movimentação", "Teleportes",
        "Personagem", "Rádio", "Troll",
        "Paleta de Cores", "Copiar Avatar",
        "Selecione uma aba"
    },
    ["English"] = {
        "Vehicles", "Movement", "Teleports",
        "Character", "Radio", "Pranks",
        "Color Palette", "Copy Avatar",
        "Select a tab"
    },
    ["Español"] = {
        "Vehículos", "Movimiento", "Teletransportes",
        "Personaje", "Radio", "Bromas",
        "Paleta de Colores", "Copiar Avatar",
        "Selecciona una pestaña"
    },
    ["中文"] = {
        "车辆", "移动", "传送", "角色",
        "电台", "恶作剧", "调色板",
        "复制头像", "选择一个选项卡"
    }
}

local language = "Português"
local currentPage = nil

-- Janela principal
local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(570, 390)
main.Position = UDim2.new(0.5, -285, 0.5, -195)
main.BackgroundColor3 = dark
main.BorderSizePixel = 0
main.Parent = gui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 14)
mainCorner.Parent = main

local outline = Instance.new("UIStroke")
outline.Color = purple
outline.Thickness = 2
outline.Parent = main

-- Cabeçalho
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 55)
header.BackgroundColor3 = panel
header.BorderSizePixel = 0
header.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(0.55, 0, 1, 0)
title.Position = UDim2.fromOffset(15, 0)
title.BackgroundTransparency = 1
title.Text = "♛ SPAMZX HUB"
title.TextColor3 = white
title.Font = Enum.Font.GothamBlack
title.TextSize = 23
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

-- Idioma
local languageButton = Instance.new("TextButton")
languageButton.Size = UDim2.fromOffset(125, 32)
languageButton.Position = UDim2.new(1, -170, 0, 11)
languageButton.BackgroundColor3 = dark
languageButton.Text = "🌐 Português"
languageButton.TextColor3 = white
languageButton.TextSize = 12
languageButton.Font = Enum.Font.GothamBold
languageButton.Parent = header

local languages = {
    "Português", "English", "Español", "中文"
}

local languageIndex = 1

-- Fechar
local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(30, 30)
close.Position = UDim2.new(1, -38, 0, 12)
close.BackgroundColor3 = Color3.fromRGB(90, 25, 110)
close.Text = "X"
close.TextColor3 = white
close.Font = Enum.Font.GothamBold
close.Parent = header

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

-- Minimizar
local minimize = Instance.new("TextButton")
minimize.Size = UDim2.fromOffset(30, 30)
minimize.Position = UDim2.new(1, -205, 0, 12)
minimize.BackgroundColor3 = dark
minimize.Text = "-"
minimize.TextColor3 = white
minimize.Font = Enum.Font.GothamBold
minimize.Parent = header

-- Barra lateral
local sidebar = Instance.new("Frame")
sidebar.Size = UDim2.new(0, 165, 1, -65)
sidebar.Position = UDim2.fromOffset(10, 60)
sidebar.BackgroundColor3 = panel
sidebar.Parent = main

local sideCorner = Instance.new("UICorner")
sideCorner.CornerRadius = UDim.new(0, 10)
sideCorner.Parent = sidebar

local sideLayout = Instance.new("UIListLayout")
sideLayout.Padding = UDim.new(0, 6)
sideLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
sideLayout.SortOrder = Enum.SortOrder.LayoutOrder
sideLayout.Parent = sidebar

local sidePadding = Instance.new("UIPadding")
sidePadding.PaddingTop = UDim.new(0, 10)
sidePadding.Parent = sidebar

-- Área de conteúdo
local content = Instance.new("Frame")
content.Size = UDim2.new(1, -190, 1, -75)
content.Position = UDim2.fromOffset(180, 65)
content.BackgroundColor3 = panel
content.Parent = main

local contentCorner = Instance.new("UICorner")
contentCorner.CornerRadius = UDim.new(0, 10)
contentCorner.Parent = content

local pageTitle = Instance.new("TextLabel")
pageTitle.Size = UDim2.new(1, -20, 0, 45)
pageTitle.Position = UDim2.fromOffset(10, 5)
pageTitle.BackgroundTransparency = 1
pageTitle.TextColor3 = white
pageTitle.TextSize = 20
pageTitle.Font = Enum.Font.GothamBold
pageTitle.Text = "Selecione uma aba"
pageTitle.TextXAlignment = Enum.TextXAlignment.Left
pageTitle.Parent = content

local description = Instance.new("TextLabel")
description.Size = UDim2.new(1, -25, 0, 70)
description.Position = UDim2.fromOffset(12, 55)
description.BackgroundTransparency = 1
description.TextColor3 = muted
description.TextSize = 13
description.Font = Enum.Font.Gotham
description.TextWrapped = true
description.Text = "Bem-vindo ao SPAMZX HUB!"
description.Parent = content

local function changePage(index)
    local names = translations[language]
    currentPage = index
    pageTitle.Text = names[index]
    description.Text = "Aba " .. index .. " - " .. names[index]
end

local buttons = {}

local function refreshLanguage()
    for i, button in ipairs(buttons) do
        button.Text = "  " .. i .. ". " ..
            translations[language][i]
    end

    languageButton.Text = "🌐 " .. language

    if currentPage then
        pageTitle.Text = translations[language][currentPage]
        description.Text = translations[language][currentPage]
    else
        pageTitle.Text = translations[language][9]
    end
end

for i = 1, 8 do
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -12, 0, 36)
    button.BackgroundColor3 = dark
    button.TextColor3 = white
    button.TextSize = 12
    button.Font = Enum.Font.GothamBold
    button.TextXAlignment = Enum.TextXAlignment.Left
    button.LayoutOrder = i
    button.Parent = sidebar

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 7)
    corner.Parent = button

    buttons[i] = button

    button.MouseButton1Click:Connect(function()
        for _, b in ipairs(buttons) do
            b.BackgroundColor3 = dark
        end

        button.BackgroundColor3 = purple
        changePage(i)
    end)
end

languageButton.MouseButton1Click:Connect(function()
    languageIndex = languageIndex % #languages + 1
    language = languages[languageIndex]
    refreshLanguage()
end)

-- Minimizar / restaurar
local minimized = false

minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    sidebar.Visible = not minimized
    content.Visible = not minimized
    main.Size = minimized and
        UDim2.fromOffset(570, 55) or
        UDim2.fromOffset(570, 390)

    minimize.Text = minimized and "+" or "-"
end)

-- Arrastar pelo cabeçalho
local dragging = false
local dragStart, startPosition

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

refreshLanguage()

print("SPAMZX HUB carregado!")
