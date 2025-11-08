local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer

local zoneGap, titleHeight, bottomHeight = 10, 40, 20
local tabPanelWidth = 120

-- Shared variables
shared.PlayerName = player.Name

-- Color System
local Colors = {
    DarkGray = Color3.fromRGB(35, 35, 35),
    MediumGray = Color3.fromRGB(50, 50, 50),
    LightGray = Color3.fromRGB(60, 60, 60),
    Red = Color3.fromRGB(255, 0, 0),
    Green = Color3.fromRGB(0, 255, 0),
    Blue = Color3.fromRGB(0, 100, 255),
    Yellow = Color3.fromRGB(255, 255, 0),
    Purple = Color3.fromRGB(128, 0, 128),
    Orange = Color3.fromRGB(255, 165, 0),
    Pink = Color3.fromRGB(255, 105, 180),
    Cyan = Color3.fromRGB(0, 255, 255),
}

local colorNames = {"DarkGray", "MediumGray", "LightGray", "Red", "Green", "Blue", "Yellow", "Purple", "Orange", "Pink", "Cyan"}

local currentSettings = {
    color1 = "DarkGray",
    color2 = "Blue",
    gradientEnabled = false,
    gradientRotation = 90
}

-- Function to brighten color
local function brightenColor(color, amount)
    amount = amount or 0.2
    local h, s, v = color:ToHSV()
    v = math.clamp(v + amount, 0, 1)
    return Color3.fromHSV(h, s, v)
end

local gui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
gui.ResetOnSpawn = false
gui.Name = "Pilgrammed Script by Georgiy/8"

local mainFrame = Instance.new("Frame", gui)
mainFrame.Size = UDim2.new(0, 500, 0, 400)
mainFrame.Position = UDim2.new(0.5, -250, 0.5, -200)
mainFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
mainFrame.BorderSizePixel = 0
Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 6)

-- Title Bar (Zone A)
local titleBar = Instance.new("Frame", mainFrame)
titleBar.Size = UDim2.new(1, -2 * zoneGap, 0, titleHeight)
titleBar.Position = UDim2.new(0, zoneGap, 0, zoneGap)
titleBar.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
titleBar.BorderSizePixel = 0
titleBar.Active = true
Instance.new("UICorner", titleBar).CornerRadius = UDim.new(0, 6)

local titleLabel = Instance.new("TextLabel", titleBar)
titleLabel.Size = UDim2.new(1, -140, 1, 0)
titleLabel.Position = UDim2.new(0, 10, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "Pilgrammed Script by Georgiy/8"
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextSize = 18
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.TextXAlignment = Enum.TextXAlignment.Left

-- Tab Panel (Zone B)
local tabPanel = Instance.new("ScrollingFrame", mainFrame)
tabPanel.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
tabPanel.BorderSizePixel = 0
tabPanel.CanvasSize = UDim2.new(0, 0, 0, 0)
tabPanel.ScrollBarThickness = 6
tabPanel.AutomaticCanvasSize = Enum.AutomaticSize.Y
tabPanel.ScrollingDirection = Enum.ScrollingDirection.Y
Instance.new("UICorner", tabPanel).CornerRadius = UDim.new(0, 6)

local padding = Instance.new("UIPadding", tabPanel)
padding.PaddingLeft = UDim.new(0, 6)
padding.PaddingRight = UDim.new(0, 6)
padding.PaddingTop = UDim.new(0, 6)
padding.PaddingBottom = UDim.new(0, 6)

local layout = Instance.new("UIListLayout", tabPanel)
layout.Padding = UDim.new(0, 6)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.VerticalAlignment = Enum.VerticalAlignment.Top

-- Content Zone (Zone D)
local contentZone = Instance.new("ScrollingFrame", mainFrame)
contentZone.Name = "ContentZone"
contentZone.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
contentZone.BorderSizePixel = 0
contentZone.CanvasSize = UDim2.new(0, 0, 0, 0)
contentZone.ScrollBarThickness = 6
contentZone.AutomaticCanvasSize = Enum.AutomaticSize.Y
contentZone.ScrollingDirection = Enum.ScrollingDirection.Y
Instance.new("UICorner", contentZone).CornerRadius = UDim.new(0, 6)

local contentLayout = Instance.new("UIListLayout", contentZone)
contentLayout.Padding = UDim.new(0, 10)
contentLayout.SortOrder = Enum.SortOrder.LayoutOrder

local contentConstraint = Instance.new("UISizeConstraint", contentZone)
contentConstraint.MaxSize = Vector2.new(2000, 2000)

-- Bottom Bar (Zone C)
local bottomBar = Instance.new("Frame", mainFrame)
bottomBar.Size = UDim2.new(1, -2 * zoneGap, 0, bottomHeight)
bottomBar.Position = UDim2.new(0, zoneGap, 1, -(bottomHeight + zoneGap))
bottomBar.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
bottomBar.BorderSizePixel = 0
Instance.new("UICorner", bottomBar).CornerRadius = UDim.new(0, 6)

-- Color application system
local guiElements = {}
local tabButtons = {}

local function applyColors()
    if currentSettings.gradientEnabled then
        for _, elem in ipairs(guiElements) do
            local gradient = elem:FindFirstChildOfClass("UIGradient")
            if not gradient then
                gradient = Instance.new("UIGradient")
                gradient.Parent = elem
            end
            
            local brighterColor1 = brightenColor(Colors[currentSettings.color1], 0.15)
            local brighterColor2 = brightenColor(Colors[currentSettings.color2], 0.15)
            
            local colorSequence = ColorSequence.new({
                ColorSequenceKeypoint.new(0, brighterColor1),
                ColorSequenceKeypoint.new(1, brighterColor2)
            })
            
            gradient.Color = colorSequence
            gradient.Rotation = currentSettings.gradientRotation
        end
        
        for _, btn in ipairs(tabButtons) do
            local gradient = btn:FindFirstChildOfClass("UIGradient")
            if not gradient then
                gradient = Instance.new("UIGradient")
                gradient.Parent = btn
            end
            
            local brighterColor1 = brightenColor(Colors[currentSettings.color1], 0.25)
            local brighterColor2 = brightenColor(Colors[currentSettings.color2], 0.25)
            
            local colorSequence = ColorSequence.new({
                ColorSequenceKeypoint.new(0, brighterColor1),
                ColorSequenceKeypoint.new(1, brighterColor2)
            })
            
            gradient.Color = colorSequence
            gradient.Rotation = currentSettings.gradientRotation
        end
    else
        for _, elem in ipairs(guiElements) do
            local gradient = elem:FindFirstChildOfClass("UIGradient")
            if gradient then
                gradient:Destroy()
            end
            elem.BackgroundColor3 = brightenColor(Colors[currentSettings.color1], 0.15)
        end
        
        for _, btn in ipairs(tabButtons) do
            local gradient = btn:FindFirstChildOfClass("UIGradient")
            if gradient then
                gradient:Destroy()
            end
            btn.BackgroundColor3 = brightenColor(Colors[currentSettings.color1], 0.25)
        end
    end
end

-- Register elements for coloring
table.insert(guiElements, mainFrame)
table.insert(guiElements, titleBar)
table.insert(guiElements, tabPanel)
table.insert(guiElements, contentZone)
table.insert(guiElements, bottomBar)

-- Layout update function
local function updateLayout()
    RunService.Heartbeat:Wait()

    local mainW, mainH = mainFrame.AbsoluteSize.X, mainFrame.AbsoluteSize.Y
    local tabW = tabPanelWidth
    local leftOffset = tabW + zoneGap * 2

    local contentWidth = math.max(0, mainW - leftOffset - zoneGap)
    local contentHeight = math.max(0, mainH - (titleHeight + bottomHeight + zoneGap * 4))

    tabPanel.Size = UDim2.new(0, tabW, 0, contentHeight)
    tabPanel.Position = UDim2.new(0, zoneGap, 0, titleHeight + zoneGap * 2)

    titleBar.Size = UDim2.new(1, -2 * zoneGap, 0, titleHeight)
    titleBar.Position = UDim2.new(0, zoneGap, 0, zoneGap)
    titleLabel.Size = UDim2.new(1, -140, 1, 0)
    titleLabel.Position = UDim2.new(0, 10, 0, 0)

    bottomBar.Size = UDim2.new(0, mainW - 2 * zoneGap, 0, bottomHeight)
    bottomBar.Position = UDim2.new(0, zoneGap, 0, mainH - (bottomHeight + zoneGap))

    contentZone.Position = UDim2.new(0, leftOffset, 0, titleHeight + zoneGap * 2)
    contentZone.Size = UDim2.new(0, contentWidth, 0, contentHeight)

    contentZone.CanvasSize = UDim2.new(0, 0, 0, contentLayout.AbsoluteContentSize.Y + 20)
    tabPanel.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 12)
end

mainFrame:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateLayout)
tabPanel:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateLayout)

-- Dragging
local dragging, dragStart, startPos
titleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
end)

-- Resizing
local resizeHandle = Instance.new("Frame", bottomBar)
resizeHandle.Size = UDim2.new(0, 20, 0, 20)
resizeHandle.Position = UDim2.new(1, -20, 0, 0)
resizeHandle.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
resizeHandle.BorderSizePixel = 0
Instance.new("UICorner", resizeHandle).CornerRadius = UDim.new(0, 4)

local resizing = false
resizeHandle.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then resizing = true end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then resizing = false end
end)
UserInputService.InputChanged:Connect(function(input)
    if resizing and input.UserInputType == Enum.UserInputType.MouseMovement then
        local mouse = UserInputService:GetMouseLocation()
        local inset = GuiService:GetGuiInset()
        local newWidth = math.clamp(mouse.X - mainFrame.AbsolutePosition.X, 300, 1000)
        local newHeight = math.clamp(mouse.Y - mainFrame.AbsolutePosition.Y - inset.Y, 200, 800)
        mainFrame.Size = UDim2.new(0, newWidth, 0, newHeight)
    end
end)

-- Restore GUI
local restoreGui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
restoreGui.ResetOnSpawn = false
restoreGui.Name = "RestoreButtonGui"
restoreGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
restoreGui.DisplayOrder = 1000
restoreGui.Enabled = false

local restoreButton = Instance.new("TextButton", restoreGui)
restoreButton.Size = UDim2.new(0, 100, 0, 40)
restoreButton.Position = UDim2.new(0, 20, 1, -60)
restoreButton.BackgroundColor3 = Color3.fromRGB(255, 200, 40)
restoreButton.Text = "Открыть GUI"
restoreButton.Font = Enum.Font.GothamBold
restoreButton.TextSize = 16
restoreButton.TextColor3 = Color3.fromRGB(0, 0, 0)
restoreButton.BorderSizePixel = 0
Instance.new("UICorner", restoreButton).CornerRadius = UDim.new(0, 6)

restoreButton.MouseButton1Click:Connect(function()
    mainFrame.Visible = true
    restoreGui.Enabled = false
end)

-- Window control buttons
local isMaximized = false
local prevSize = mainFrame.Size
local prevPos = mainFrame.Position

local function createTitleButton(txt, offset, callback)
    local btn = Instance.new("TextButton", titleBar)
    btn.Size = UDim2.new(0, 30, 0, 30)
    btn.Position = UDim2.new(1, -offset, 0, 5)
    btn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    btn.Text = txt
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 18
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.BorderSizePixel = 0
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)
    btn.MouseButton1Click:Connect(callback)
end

createTitleButton("_", 100, function()
    mainFrame.Visible = false
    restoreGui.Enabled = true
end)

createTitleButton("□", 65, function()
    if not isMaximized then
        prevSize = mainFrame.Size
        prevPos = mainFrame.Position
        mainFrame.Size = UDim2.new(1, -40, 1, -40)
        mainFrame.Position = UDim2.new(0, 20, 0, 20)
        isMaximized = true
    else
        mainFrame.Size = prevSize
        mainFrame.Position = prevPos
        isMaximized = false
    end
end)

createTitleButton("X", 30, function()
    gui:Destroy()
    restoreGui:Destroy()
end)

-- Clear content zone helper
local function clearContentZone()
    for _, child in ipairs(contentZone:GetChildren()) do
        if child ~= contentLayout and child ~= contentConstraint then
            if child:IsA("GuiObject") then
                child.Visible = false
            end
        end
    end
end

-- Tab system
local tabOrder = 0
local tabs = {}
local settingsTab = nil
local settingsOrder = 9999

-- Функция создания новой вкладки (position: 1-10, Settings всегда последняя)
function newTab(name, icon, position)
    -- Если это Settings, сохраняем особый порядок
    local currentOrder
    if name == "Settings" then
        currentOrder = settingsOrder
    else
        -- Если указана позиция (1-10), используем её, иначе авто-инкремент
        if position and position >= 1 and position <= 10 then
            currentOrder = position
        else
            tabOrder = tabOrder + 1
            currentOrder = tabOrder
        end
    end
    
    local tabData = {
        name = name,
        icon = icon,
        order = currentOrder,
        container = nil,
        button = nil
    }
    
    -- Создаём кнопку вкладки
    local btn = Instance.new("TextButton", tabPanel)
    btn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    btn.Text = icon .. " " .. name
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 16
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.BorderSizePixel = 0
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)
    btn.Size = UDim2.new(1, 0, 0, 28)
    btn.LayoutOrder = currentOrder
    
    tabData.button = btn
    table.insert(tabButtons, btn)
    
    -- Создаём контейнер для контента
    local container = Instance.new("Frame", contentZone)
    container.Size = UDim2.new(1, 0, 0, 0)
    container.BackgroundTransparency = 1
    container.LayoutOrder = 1
    container.Visible = false
    container.AutomaticSize = Enum.AutomaticSize.Y
    
    local containerLayout = Instance.new("UIListLayout", container)
    containerLayout.Padding = UDim.new(0, 10)
    containerLayout.SortOrder = Enum.SortOrder.LayoutOrder
    
    tabData.container = container
    
    -- Если это Settings, сохраняем ссылку
    if name == "Settings" then
        settingsTab = tabData
    end
    
    -- Обработчик клика
    btn.MouseButton1Click:Connect(function()
        clearContentZone()
        container.Visible = true
        contentZone.CanvasSize = UDim2.new(0, 0, 0, contentLayout.AbsoluteContentSize.Y + 20)
    end)
    
    table.insert(tabs, tabData)
    
    -- Возвращаем контейнер для добавления контента
    return container
end

-- Settings tab content creator
local function createSettingsContent(container)
    local padding = Instance.new("UIPadding", container)
    padding.PaddingLeft = UDim.new(0, 10)
    padding.PaddingRight = UDim.new(0, 10)
    padding.PaddingTop = UDim.new(0, 10)
    
    local titleLabel = Instance.new("TextLabel", container)
    titleLabel.Size = UDim2.new(1, -20, 0, 30)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = "🎨 Color Settings"
    titleLabel.Font = Enum.Font.GothamBold
    titleLabel.TextSize = 20
    titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.LayoutOrder = 1
    
    local color1Frame = Instance.new("Frame", container)
    color1Frame.Size = UDim2.new(1, -20, 0, 200)
    color1Frame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    color1Frame.BorderSizePixel = 0
    color1Frame.LayoutOrder = 2
    Instance.new("UICorner", color1Frame).CornerRadius = UDim.new(0, 6)
    
    local color1Title = Instance.new("TextLabel", color1Frame)
    color1Title.Size = UDim2.new(1, -20, 0, 25)
    color1Title.Position = UDim2.new(0, 10, 0, 10)
    color1Title.BackgroundTransparency = 1
    color1Title.Text = "Primary Color"
    color1Title.Font = Enum.Font.GothamBold
    color1Title.TextSize = 16
    color1Title.TextColor3 = Color3.fromRGB(255, 255, 255)
    color1Title.TextXAlignment = Enum.TextXAlignment.Left
    
    local color1Grid = Instance.new("Frame", color1Frame)
    color1Grid.Size = UDim2.new(1, -20, 0, 155)
    color1Grid.Position = UDim2.new(0, 10, 0, 40)
    color1Grid.BackgroundTransparency = 1
    
    local gridLayout1 = Instance.new("UIGridLayout", color1Grid)
    gridLayout1.CellSize = UDim2.new(0, 45, 0, 45)
    gridLayout1.CellPadding = UDim2.new(0, 5, 0, 5)
    
    local color2Frame = Instance.new("Frame", container)
    color2Frame.Size = UDim2.new(1, -20, 0, 200)
    color2Frame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    color2Frame.BorderSizePixel = 0
    color2Frame.LayoutOrder = 3
    Instance.new("UICorner", color2Frame).CornerRadius = UDim.new(0, 6)
    
    local color2Title = Instance.new("TextLabel", color2Frame)
    color2Title.Size = UDim2.new(1, -20, 0, 25)
    color2Title.Position = UDim2.new(0, 10, 0, 10)
    color2Title.BackgroundTransparency = 1
    color2Title.Text = "Secondary Color (Gradient)"
    color2Title.Font = Enum.Font.GothamBold
    color2Title.TextSize = 16
    color2Title.TextColor3 = Color3.fromRGB(255, 255, 255)
    color2Title.TextXAlignment = Enum.TextXAlignment.Left
    
    local color2Grid = Instance.new("Frame", color2Frame)
    color2Grid.Size = UDim2.new(1, -20, 0, 155)
    color2Grid.Position = UDim2.new(0, 10, 0, 40)
    color2Grid.BackgroundTransparency = 1
    
    local gridLayout2 = Instance.new("UIGridLayout", color2Grid)
    gridLayout2.CellSize = UDim2.new(0, 45, 0, 45)
    gridLayout2.CellPadding = UDim2.new(0, 5, 0, 5)
    
    local gradientButton = Instance.new("TextButton", container)
    gradientButton.Size = UDim2.new(1, -20, 0, 50)
    gradientButton.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
    gradientButton.Text = "🎨 Gradient Mode: OFF"
    gradientButton.Font = Enum.Font.GothamBold
    gradientButton.TextSize = 18
    gradientButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    gradientButton.BorderSizePixel = 0
    gradientButton.LayoutOrder = 4
    Instance.new("UICorner", gradientButton).CornerRadius = UDim.new(0, 6)
    
    local selectedButtons1 = {}
    local selectedButtons2 = {}
    
    for i, colorName in ipairs(colorNames) do
        local btn1 = Instance.new("TextButton", color1Grid)
        btn1.BackgroundColor3 = Colors[colorName]
        btn1.Text = ""
        btn1.BorderSizePixel = 2
        btn1.BorderColor3 = Color3.fromRGB(255, 255, 255)
        btn1.BorderMode = Enum.BorderMode.Inset
        Instance.new("UICorner", btn1).CornerRadius = UDim.new(0, 6)
        
        if colorName == currentSettings.color1 then
            btn1.BorderSizePixel = 4
        end
        
        selectedButtons1[colorName] = btn1
        
        btn1.MouseButton1Click:Connect(function()
            for name, button in pairs(selectedButtons1) do
                button.BorderSizePixel = 2
            end
            btn1.BorderSizePixel = 4
            currentSettings.color1 = colorName
            applyColors()
        end)
        
        local btn2 = Instance.new("TextButton", color2Grid)
        btn2.BackgroundColor3 = Colors[colorName]
        btn2.Text = ""
        btn2.BorderSizePixel = 2
        btn2.BorderColor3 = Color3.fromRGB(255, 255, 255)
        btn2.BorderMode = Enum.BorderMode.Inset
        Instance.new("UICorner", btn2).CornerRadius = UDim.new(0, 6)
        
        if colorName == currentSettings.color2 then
            btn2.BorderSizePixel = 4
        end
        
        selectedButtons2[colorName] = btn2
        
        btn2.MouseButton1Click:Connect(function()
            for name, button in pairs(selectedButtons2) do
                button.BorderSizePixel = 2
            end
            btn2.BorderSizePixel = 4
            currentSettings.color2 = colorName
            if currentSettings.gradientEnabled then
                applyColors()
            end
        end)
    end
    
    gradientButton.MouseButton1Click:Connect(function()
        currentSettings.gradientEnabled = not currentSettings.gradientEnabled
        if currentSettings.gradientEnabled then
            gradientButton.Text = "🎨 Gradient Mode: ON"
            gradientButton.BackgroundColor3 = Color3.fromRGB(100, 255, 100)
        else
            gradientButton.Text = "🎨 Gradient Mode: OFF"
            gradientButton.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
        end
        applyColors()
    end)
end

-- Функция для обновления порядка Settings вкладки (больше не нужна)
-- local function updateSettingsOrder()
--     if settingsTab and settingsTab.button then
--         settingsTab.button.LayoutOrder = 9999
--     end
-- end

-- ============================================
-- ДОБАВЛЕНИЕ ВКЛАДОК
-- ============================================

-- Settings вкладка (автоматически будет последней)
local settingsContainer = newTab("Settings", "⚙️")
createSettingsContent(settingsContainer)

-- ДОБАВЛЯЙ НОВЫЕ ВКЛАДКИ НИЖЕ (Settings всё равно будет внизу):
-- newTab(название, иконка, позиция_от_1_до_10)

-- Пример:
-- local mainTab = newTab("Main", "🌐", 1)      -- Позиция 1 (первый)
-- local label = Instance.new("TextLabel", mainTab)
-- label.Text = "Main content"
-- label.Size = UDim2.new(1, -20, 0, 50)
-- label.BackgroundTransparency = 1
-- label.TextColor3 = Color3.new(1,1,1)
-- label.LayoutOrder = 1

-- local fishingTab = newTab("Fishing", "🎣", 3)  -- Позиция 3
-- local movementTab = newTab("Movement", "🏃", 2) -- Позиция 2

-- Initialize
wait()
updateLayout()
contentZone.CanvasSize = UDim2.new(0, 0, 0, contentLayout.AbsoluteContentSize.Y + 20)
tabPanel.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 12)

-- Show Settings by default
if settingsTab then
    settingsTab.container.Visible = true
    contentZone.CanvasSize = UDim2.new(0, 0, 0, contentLayout.AbsoluteContentSize.Y + 20)
end

-- Auto Follow Player Tab Module
-- Додай цей код в кінець твого основного скрипта (перед Initialize секцією)

-- ============================================
-- AUTO FOLLOW TAB
-- ============================================

local followTab = newTab("Follow", "👥", 1)

-- Padding для вкладки
local followPadding = Instance.new("UIPadding", followTab)
followPadding.PaddingLeft = UDim.new(0, 10)
followPadding.PaddingRight = UDim.new(0, 10)
followPadding.PaddingTop = UDim.new(0, 10)

-- Title
local followTitle = Instance.new("TextLabel", followTab)
followTitle.Size = UDim2.new(1, -20, 0, 30)
followTitle.BackgroundTransparency = 1
followTitle.Text = "👥 Auto Follow Player"
followTitle.Font = Enum.Font.GothamBold
followTitle.TextSize = 20
followTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
followTitle.TextXAlignment = Enum.TextXAlignment.Left
followTitle.LayoutOrder = 1

-- Input Frame для введення імені гравця
local inputFrame = Instance.new("Frame", followTab)
inputFrame.Size = UDim2.new(1, -20, 0, 80)
inputFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
inputFrame.BorderSizePixel = 0
inputFrame.LayoutOrder = 2
Instance.new("UICorner", inputFrame).CornerRadius = UDim.new(0, 6)

local inputLabel = Instance.new("TextLabel", inputFrame)
inputLabel.Size = UDim2.new(1, -20, 0, 25)
inputLabel.Position = UDim2.new(0, 10, 0, 5)
inputLabel.BackgroundTransparency = 1
inputLabel.Text = "Enter Player Name:"
inputLabel.Font = Enum.Font.Gotham
inputLabel.TextSize = 14
inputLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
inputLabel.TextXAlignment = Enum.TextXAlignment.Left

local playerInput = Instance.new("TextBox", inputFrame)
playerInput.Size = UDim2.new(1, -20, 0, 35)
playerInput.Position = UDim2.new(0, 10, 0, 35)
playerInput.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
playerInput.PlaceholderText = "Player username..."
playerInput.Text = ""
playerInput.Font = Enum.Font.Gotham
playerInput.TextSize = 16
playerInput.TextColor3 = Color3.fromRGB(255, 255, 255)
playerInput.BorderSizePixel = 0
playerInput.ClearTextOnFocus = false
Instance.new("UICorner", playerInput).CornerRadius = UDim.new(0, 6)

local inputPadding = Instance.new("UIPadding", playerInput)
inputPadding.PaddingLeft = UDim.new(0, 10)

-- Follow Mode Frame
local modeFrame = Instance.new("Frame", followTab)
modeFrame.Size = UDim2.new(1, -20, 0, 100)
modeFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
modeFrame.BorderSizePixel = 0
modeFrame.LayoutOrder = 3
Instance.new("UICorner", modeFrame).CornerRadius = UDim.new(0, 6)

local modeLabel = Instance.new("TextLabel", modeFrame)
modeLabel.Size = UDim2.new(1, -20, 0, 25)
modeLabel.Position = UDim2.new(0, 10, 0, 5)
modeLabel.BackgroundTransparency = 1
modeLabel.Text = "Follow Mode:"
modeLabel.Font = Enum.Font.GothamBold
modeLabel.TextSize = 14
modeLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
modeLabel.TextXAlignment = Enum.TextXAlignment.Left

local chaseButton = Instance.new("TextButton", modeFrame)
chaseButton.Size = UDim2.new(0.48, 0, 0, 50)
chaseButton.Position = UDim2.new(0, 10, 0, 35)
chaseButton.BackgroundColor3 = Color3.fromRGB(80, 255, 120)
chaseButton.Text = "🏃 Chase\n(Follow Behind)"
chaseButton.Font = Enum.Font.GothamBold
chaseButton.TextSize = 14
chaseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
chaseButton.BorderSizePixel = 2
chaseButton.BorderColor3 = Color3.fromRGB(100, 255, 150)
chaseButton.BorderMode = Enum.BorderMode.Inset
Instance.new("UICorner", chaseButton).CornerRadius = UDim.new(0, 6)

local leadButton = Instance.new("TextButton", modeFrame)
leadButton.Size = UDim2.new(0.48, 0, 0, 50)
leadButton.Position = UDim2.new(0.52, 0, 0, 35)
leadButton.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
leadButton.Text = "⚡ Lead\n(Go Ahead)"
leadButton.Font = Enum.Font.GothamBold
leadButton.TextSize = 14
leadButton.TextColor3 = Color3.fromRGB(255, 255, 255)
leadButton.BorderSizePixel = 0
Instance.new("UICorner", leadButton).CornerRadius = UDim.new(0, 6)

-- Settings Frame
local settingsFrame = Instance.new("Frame", followTab)
settingsFrame.Size = UDim2.new(1, -20, 0, 180)
settingsFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
settingsFrame.BorderSizePixel = 0
settingsFrame.LayoutOrder = 4
Instance.new("UICorner", settingsFrame).CornerRadius = UDim.new(0, 6)

local settingsPadding = Instance.new("UIPadding", settingsFrame)
settingsPadding.PaddingLeft = UDim.new(0, 10)
settingsPadding.PaddingRight = UDim.new(0, 10)
settingsPadding.PaddingTop = UDim.new(0, 10)
settingsPadding.PaddingBottom = UDim.new(0, 10)

local settingsLayout = Instance.new("UIListLayout", settingsFrame)
settingsLayout.Padding = UDim.new(0, 8)
settingsLayout.SortOrder = Enum.SortOrder.LayoutOrder

-- Distance Slider
local distanceFrame = Instance.new("Frame", settingsFrame)
distanceFrame.Size = UDim2.new(1, 0, 0, 50)
distanceFrame.BackgroundTransparency = 1
distanceFrame.LayoutOrder = 1

local distanceLabel = Instance.new("TextLabel", distanceFrame)
distanceLabel.Size = UDim2.new(0.7, 0, 0, 20)
distanceLabel.BackgroundTransparency = 1
distanceLabel.Text = "Follow Distance:"
distanceLabel.Font = Enum.Font.Gotham
distanceLabel.TextSize = 14
distanceLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
distanceLabel.TextXAlignment = Enum.TextXAlignment.Left

local distanceValue = Instance.new("TextLabel", distanceFrame)
distanceValue.Size = UDim2.new(0.3, 0, 0, 20)
distanceValue.Position = UDim2.new(0.7, 0, 0, 0)
distanceValue.BackgroundTransparency = 1
distanceValue.Text = "8"
distanceValue.Font = Enum.Font.GothamBold
distanceValue.TextSize = 14
distanceValue.TextColor3 = Color3.fromRGB(100, 200, 255)
distanceValue.TextXAlignment = Enum.TextXAlignment.Right

local distanceSliderBack = Instance.new("Frame", distanceFrame)
distanceSliderBack.Size = UDim2.new(1, 0, 0, 8)
distanceSliderBack.Position = UDim2.new(0, 0, 1, -12)
distanceSliderBack.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
distanceSliderBack.BorderSizePixel = 0
Instance.new("UICorner", distanceSliderBack).CornerRadius = UDim.new(0, 4)

local distanceSliderFill = Instance.new("Frame", distanceSliderBack)
distanceSliderFill.Size = UDim2.new(0.35, 0, 1, 0)
distanceSliderFill.BackgroundColor3 = Color3.fromRGB(100, 200, 255)
distanceSliderFill.BorderSizePixel = 0
Instance.new("UICorner", distanceSliderFill).CornerRadius = UDim.new(0, 4)

local distanceSliderButton = Instance.new("TextButton", distanceSliderBack)
distanceSliderButton.Size = UDim2.new(0, 16, 0, 16)
distanceSliderButton.Position = UDim2.new(0.35, -8, 0.5, -8)
distanceSliderButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
distanceSliderButton.Text = ""
distanceSliderButton.BorderSizePixel = 0
Instance.new("UICorner", distanceSliderButton).CornerRadius = UDim.new(1, 0)

-- Speed Slider
local speedFrame = Instance.new("Frame", settingsFrame)
speedFrame.Size = UDim2.new(1, 0, 0, 50)
speedFrame.BackgroundTransparency = 1
speedFrame.LayoutOrder = 2

local speedLabel = Instance.new("TextLabel", speedFrame)
speedLabel.Size = UDim2.new(0.7, 0, 0, 20)
speedLabel.BackgroundTransparency = 1
speedLabel.Text = "Follow Speed:"
speedLabel.Font = Enum.Font.Gotham
speedLabel.TextSize = 14
speedLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
speedLabel.TextXAlignment = Enum.TextXAlignment.Left

local speedValue = Instance.new("TextLabel", speedFrame)
speedValue.Size = UDim2.new(0.3, 0, 0, 20)
speedValue.Position = UDim2.new(0.7, 0, 0, 0)
speedValue.BackgroundTransparency = 1
speedValue.Text = "16"
speedValue.Font = Enum.Font.GothamBold
speedValue.TextSize = 14
speedValue.TextColor3 = Color3.fromRGB(100, 200, 255)
speedValue.TextXAlignment = Enum.TextXAlignment.Right

local speedSliderBack = Instance.new("Frame", speedFrame)
speedSliderBack.Size = UDim2.new(1, 0, 0, 8)
speedSliderBack.Position = UDim2.new(0, 0, 1, -12)
speedSliderBack.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
speedSliderBack.BorderSizePixel = 0
Instance.new("UICorner", speedSliderBack).CornerRadius = UDim.new(0, 4)

local speedSliderFill = Instance.new("Frame", speedSliderBack)
speedSliderFill.Size = UDim2.new(0.5, 0, 1, 0)
speedSliderFill.BackgroundColor3 = Color3.fromRGB(100, 200, 255)
speedSliderFill.BorderSizePixel = 0
Instance.new("UICorner", speedSliderFill).CornerRadius = UDim.new(0, 4)

local speedSliderButton = Instance.new("TextButton", speedSliderBack)
speedSliderButton.Size = UDim2.new(0, 16, 0, 16)
speedSliderButton.Position = UDim2.new(0.5, -8, 0.5, -8)
speedSliderButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
speedSliderButton.Text = ""
speedSliderButton.BorderSizePixel = 0
Instance.new("UICorner", speedSliderButton).CornerRadius = UDim.new(1, 0)

-- Teleport Toggle
local teleportToggle = Instance.new("Frame", settingsFrame)
teleportToggle.Size = UDim2.new(1, 0, 0, 35)
teleportToggle.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
teleportToggle.BorderSizePixel = 0
teleportToggle.LayoutOrder = 3
Instance.new("UICorner", teleportToggle).CornerRadius = UDim.new(0, 6)

local teleportLabel = Instance.new("TextLabel", teleportToggle)
teleportLabel.Size = UDim2.new(1, -60, 1, 0)
teleportLabel.Position = UDim2.new(0, 10, 0, 0)
teleportLabel.BackgroundTransparency = 1
teleportLabel.Text = "Teleport if too far"
teleportLabel.Font = Enum.Font.Gotham
teleportLabel.TextSize = 14
teleportLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
teleportLabel.TextXAlignment = Enum.TextXAlignment.Left

local teleportButton = Instance.new("TextButton", teleportToggle)
teleportButton.Size = UDim2.new(0, 40, 0, 24)
teleportButton.Position = UDim2.new(1, -50, 0.5, -12)
teleportButton.BackgroundColor3 = Color3.fromRGB(80, 255, 120)
teleportButton.Text = ""
teleportButton.BorderSizePixel = 0
Instance.new("UICorner", teleportButton).CornerRadius = UDim.new(1, 0)

local teleportIndicator = Instance.new("Frame", teleportButton)
teleportIndicator.Size = UDim2.new(0, 18, 0, 18)
teleportIndicator.Position = UDim2.new(1, -21, 0.5, -9)
teleportIndicator.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
teleportIndicator.BorderSizePixel = 0
Instance.new("UICorner", teleportIndicator).CornerRadius = UDim.new(1, 0)

-- Control Buttons
local buttonFrame = Instance.new("Frame", followTab)
buttonFrame.Size = UDim2.new(1, -20, 0, 100)
buttonFrame.BackgroundTransparency = 1
buttonFrame.LayoutOrder = 5

local buttonLayout = Instance.new("UIListLayout", buttonFrame)
buttonLayout.Padding = UDim.new(0, 10)
buttonLayout.SortOrder = Enum.SortOrder.LayoutOrder

local startButton = Instance.new("TextButton", buttonFrame)
startButton.Size = UDim2.new(1, 0, 0, 40)
startButton.BackgroundColor3 = Color3.fromRGB(80, 255, 120)
startButton.Text = "▶ Start Following"
startButton.Font = Enum.Font.GothamBold
startButton.TextSize = 18
startButton.TextColor3 = Color3.fromRGB(255, 255, 255)
startButton.BorderSizePixel = 0
startButton.LayoutOrder = 1
Instance.new("UICorner", startButton).CornerRadius = UDim.new(0, 6)

local stopButton = Instance.new("TextButton", buttonFrame)
stopButton.Size = UDim2.new(1, 0, 0, 40)
stopButton.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
stopButton.Text = "⏹ Stop Following"
stopButton.Font = Enum.Font.GothamBold
stopButton.TextSize = 18
stopButton.TextColor3 = Color3.fromRGB(255, 255, 255)
stopButton.BorderSizePixel = 0
stopButton.LayoutOrder = 2
Instance.new("UICorner", stopButton).CornerRadius = UDim.new(0, 6)

-- Status Frame
local statusFrame = Instance.new("Frame", followTab)
statusFrame.Size = UDim2.new(1, -20, 0, 80)
statusFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
statusFrame.BorderSizePixel = 0
statusFrame.LayoutOrder = 6
Instance.new("UICorner", statusFrame).CornerRadius = UDim.new(0, 6)

local statusLabel = Instance.new("TextLabel", statusFrame)
statusLabel.Size = UDim2.new(1, -20, 0, 25)
statusLabel.Position = UDim2.new(0, 10, 0, 10)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "Status:"
statusLabel.Font = Enum.Font.GothamBold
statusLabel.TextSize = 14
statusLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
statusLabel.TextXAlignment = Enum.TextXAlignment.Left

local statusText = Instance.new("TextLabel", statusFrame)
statusText.Size = UDim2.new(1, -20, 1, -40)
statusText.Position = UDim2.new(0, 10, 0, 35)
statusText.BackgroundTransparency = 1
statusText.Text = "⚪ Waiting to start..."
statusText.Font = Enum.Font.Gotham
statusText.TextSize = 13
statusText.TextColor3 = Color3.fromRGB(200, 200, 200)
statusText.TextXAlignment = Enum.TextXAlignment.Left
statusText.TextYAlignment = Enum.TextYAlignment.Top
statusText.TextWrapped = true

-- ============================================
-- FOLLOW LOGIC
-- ============================================

local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local player = Players.LocalPlayer

local followActive = false
local followConnection
local targetPlayer = nil
local followDistance = 8
local followSpeed = 16
local teleportEnabled = true
local followMode = "chase" -- "chase" або "lead"

-- Mode Selection Logic
chaseButton.MouseButton1Click:Connect(function()
    followMode = "chase"
    chaseButton.BackgroundColor3 = Color3.fromRGB(80, 255, 120)
    chaseButton.BorderSizePixel = 2
    chaseButton.BorderColor3 = Color3.fromRGB(100, 255, 150)
    leadButton.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    leadButton.BorderSizePixel = 0
end)

leadButton.MouseButton1Click:Connect(function()
    followMode = "lead"
    leadButton.BackgroundColor3 = Color3.fromRGB(255, 200, 80)
    leadButton.BorderSizePixel = 2
    leadButton.BorderColor3 = Color3.fromRGB(255, 220, 120)
    chaseButton.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    chaseButton.BorderSizePixel = 0
end)

-- Distance Slider Logic
local distanceDragging = false
distanceSliderButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        distanceDragging = true
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        distanceDragging = false
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if distanceDragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local relativePos = (input.Position.X - distanceSliderBack.AbsolutePosition.X) / distanceSliderBack.AbsoluteSize.X
        relativePos = math.clamp(relativePos, 0, 1)
        
        followDistance = math.floor(relativePos * 29) + 1 -- 1 to 30 studs
        distanceValue.Text = tostring(followDistance)
        distanceSliderFill.Size = UDim2.new(relativePos, 0, 1, 0)
        distanceSliderButton.Position = UDim2.new(relativePos, -8, 0.5, -8)
    end
end)

-- Speed Slider Logic
local speedDragging = false
speedSliderButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        speedDragging = true
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        speedDragging = false
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if speedDragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local relativePos = (input.Position.X - speedSliderBack.AbsolutePosition.X) / speedSliderBack.AbsoluteSize.X
        relativePos = math.clamp(relativePos, 0, 1)
        
        followSpeed = math.floor(relativePos * 48) + 2 -- 2 to 50
        speedValue.Text = tostring(followSpeed)
        speedSliderFill.Size = UDim2.new(relativePos, 0, 1, 0)
        speedSliderButton.Position = UDim2.new(relativePos, -8, 0.5, -8)
    end
end)

-- Teleport Toggle Logic
teleportButton.MouseButton1Click:Connect(function()
    teleportEnabled = not teleportEnabled
    if teleportEnabled then
        teleportButton.BackgroundColor3 = Color3.fromRGB(80, 255, 120)
        teleportIndicator.Position = UDim2.new(1, -21, 0.5, -9)
    else
        teleportButton.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
        teleportIndicator.Position = UDim2.new(0, 3, 0.5, -9)
    end
end)

-- Function to find player by partial name
local function findPlayerByPartialName(partialName)
    partialName = partialName:lower()
    
    -- Try exact match first
    for _, p in pairs(Players:GetPlayers()) do
        if p.Name:lower() == partialName or p.DisplayName:lower() == partialName then
            return p
        end
    end
    
    -- Try partial match
    for _, p in pairs(Players:GetPlayers()) do
        if p.Name:lower():find(partialName, 1, true) or p.DisplayName:lower():find(partialName, 1, true) then
            return p
        end
    end
    
    return nil
end

-- Start Follow
startButton.MouseButton1Click:Connect(function()
    if followActive then
        statusText.Text = "⚠️ Already following!"
        statusText.TextColor3 = Color3.fromRGB(255, 165, 0)
        return
    end
    
    local targetName = playerInput.Text
    if targetName == "" then
        statusText.Text = "❌ Enter a player name!"
        statusText.TextColor3 = Color3.fromRGB(255, 80, 80)
        return
    end
    
    targetPlayer = findPlayerByPartialName(targetName)
    if not targetPlayer then
        statusText.Text = "❌ Player not found: " .. targetName
        statusText.TextColor3 = Color3.fromRGB(255, 80, 80)
        return
    end
    
    if targetPlayer == player then
        statusText.Text = "❌ Cannot follow yourself!"
        statusText.TextColor3 = Color3.fromRGB(255, 80, 80)
        targetPlayer = nil
        return
    end
    
    followActive = true
    local modeText = followMode == "chase" and "Chasing" or "Leading"
    statusText.Text = "🟢 " .. modeText .. ": " .. targetName
    statusText.TextColor3 = Color3.fromRGB(80, 255, 120)
    
    followConnection = RunService.Heartbeat:Connect(function()
        if not followActive or not targetPlayer or not targetPlayer.Parent then
            if followActive then
                followActive = false
                statusText.Text = "⚠️ Target player left!"
                statusText.TextColor3 = Color3.fromRGB(255, 165, 0)
            end
            return
        end
        
        local char = player.Character
        local targetChar = targetPlayer.Character
        
        if char and targetChar and char:FindFirstChild("HumanoidRootPart") and targetChar:FindFirstChild("HumanoidRootPart") then
            local hrp = char.HumanoidRootPart
            local targetHrp = targetChar.HumanoidRootPart
            local humanoid = char:FindFirstChildOfClass("Humanoid")
            local targetHumanoid = targetChar:FindFirstChildOfClass("Humanoid")
            
            if not humanoid then return end
            
            local targetPosition
            
            if followMode == "chase" then
                -- Chase Mode: Follow behind target
                targetPosition = targetHrp.Position
                local distance = (hrp.Position - targetPosition).Magnitude
                
                if distance > followDistance then
                    if teleportEnabled and distance > 100 then
                        -- Teleport behind target at set distance
                        local lookDir = targetHrp.CFrame.LookVector
                        hrp.CFrame = CFrame.new(targetHrp.Position - (lookDir * followDistance), targetHrp.Position)
                    else
                        -- Walk to target
                        humanoid.WalkSpeed = followSpeed
                        humanoid:MoveTo(targetPosition)
                    end
                    
                    statusText.Text = string.format("🟢 Chasing: %s\nDistance: %.1f studs", targetName, distance)
                else
                    humanoid:MoveTo(hrp.Position)
                    statusText.Text = string.format("🟢 Chasing: %s\n✓ In range (%.1f studs)", targetName, distance)
                end
                
            else
                -- Lead Mode: Stay in front of target's HumanoidRootPart
                local lookDirection = targetHrp.CFrame.LookVector
                
                -- Calculate position directly in front of target at set distance
                targetPosition = targetHrp.Position + (lookDirection * followDistance)
                
                local actualDist = (hrp.Position - targetHrp.Position).Magnitude
                local distToTargetPos = (hrp.Position - targetPosition).Magnitude
                
                if distToTargetPos > 3 then
                    if teleportEnabled and actualDist > 100 then
                        -- Teleport in front at set distance
                        hrp.CFrame = CFrame.new(targetPosition, targetHrp.Position)
                    else
                        -- Walk to position in front
                        humanoid.WalkSpeed = followSpeed
                        humanoid:MoveTo(targetPosition)
                    end
                    
                    statusText.Text = string.format("🟢 Leading: %s\nMoving ahead (%.1f studs)", targetName, actualDist)
                else
                    -- At target position, move slowly to maintain
                    local fineAdjust = targetHrp.Position + (lookDirection * followDistance)
                    if (hrp.Position - fineAdjust).Magnitude > 1 then
                        humanoid.WalkSpeed = followSpeed * 0.3
                        humanoid:MoveTo(fineAdjust)
                    else
                        humanoid:MoveTo(hrp.Position)
                    end
                    
                    statusText.Text = string.format("🟢 Leading: %s\n✓ In front (%.1f studs)", targetName, actualDist)
                end
            end
        end
    end)
end)

-- Stop Follow
stopButton.MouseButton1Click:Connect(function()
    if not followActive then
        statusText.Text = "⚠️ Not following anyone!"
        statusText.TextColor3 = Color3.fromRGB(255, 165, 0)
        return
    end
    
    followActive = false
    if followConnection then
        followConnection:Disconnect()
    end
    
    local char = player.Character
    if char then
        local humanoid = char:FindFirstChildOfClass("Humanoid")
        if humanoid then
            humanoid:MoveTo(char.HumanoidRootPart.Position)
        end
    end
    
    statusText.Text = "⏹ Stopped following"
    statusText.TextColor3 = Color3.fromRGB(200, 200, 200)
    targetPlayer = nil
end)
