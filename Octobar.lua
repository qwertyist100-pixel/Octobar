-- [[ TSUM Premium UI v6 | ANIMATED TOGGLE SWITCHES ]]
-- Author: By Fantom

local CoreGui = game:GetService("CoreGui")
local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

if CoreGui:FindFirstChild("RyzenTsumPremium") then CoreGui.RyzenTsumPremium:Destroy() end

local KeySystem = {}
for i = 1, 50 do KeySystem["Fantom_Key_" .. i] = true end

local ScreenGui = Instance.new("ScreenGui", CoreGui)
ScreenGui.Name = "RyzenTsumPremium"
ScreenGui.ResetOnSpawn = false

-- ==========================================
-- ОКНО АВТОРИЗАЦИИ
-- ==========================================
local KeyFrame = Instance.new("Frame", ScreenGui)
KeyFrame.Name = "KeyFrame"
KeyFrame.Size = UDim2.new(0, 320, 0, 190)
KeyFrame.Position = UDim2.new(0.5, -160, 0.5, -95)
KeyFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
local keyStroke = Instance.new("UIStroke", KeyFrame)
keyStroke.Color = Color3.fromRGB(255, 200, 0)
keyStroke.Thickness = 2
Instance.new("UICorner", KeyFrame).CornerRadius = UDim.new(0, 10)

local KeyTitle = Instance.new("TextLabel", KeyFrame)
KeyTitle.Size = UDim2.new(1, 0, 0, 45)
KeyTitle.Text = "ВВЕДИТЕ КЛЮЧ АКТИВАЦИИ"
KeyTitle.Font = Enum.Font.GothamBold
KeyTitle.TextColor3 = Color3.fromRGB(255, 200, 0)
KeyTitle.TextSize = 13
KeyTitle.BackgroundTransparency = 1

local KeyInput = Instance.new("TextBox", KeyFrame)
KeyInput.Size = UDim2.new(0.85, 0, 0, 38)
KeyInput.Position = UDim2.new(0.075, 0, 0.3, 0)
KeyInput.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
KeyInput.Text = ""
KeyInput.PlaceholderText = "Вставьте ключ..."
KeyInput.TextColor3 = Color3.fromRGB(255, 255, 255)
Instance.new("UICorner", KeyInput)

local SubmitBtn = Instance.new("TextButton", KeyFrame)
SubmitBtn.Size = UDim2.new(0.6, 0, 0, 35)
SubmitBtn.Position = UDim2.new(0.2, 0, 0.65, 0)
SubmitBtn.Text = "ПОДТВЕРДИТЬ"
SubmitBtn.BackgroundColor3 = Color3.fromRGB(255, 200, 0)
SubmitBtn.TextColor3 = Color3.fromRGB(15, 15, 15)
SubmitBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", SubmitBtn)

-- ==========================================
-- ГЛАВНОЕ МЕНЮ (С САЙДБАРОМ СЛЕВА)
-- ==========================================
local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 340, 0, 260)
MainFrame.Position = UDim2.new(0.05, 0, 0.2, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.BackgroundTransparency = 0.15
MainFrame.Visible = false
MainFrame.Active = true
MainFrame.Draggable = true

local Stroke = Instance.new("UIStroke", MainFrame)
Stroke.Color = Color3.fromRGB(255, 200, 0)
Stroke.Thickness = 2.5
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)

local MoneyBackground = Instance.new("TextLabel", MainFrame)
MoneyBackground.Size = UDim2.new(1, 0, 1, 0)
MoneyBackground.Text = "💸   💸\n   💸   \n💸   💸"
MoneyBackground.Font = Enum.Font.GothamBold
MoneyBackground.TextSize = 24
MoneyBackground.TextColor3 = Color3.fromRGB(255, 255, 255)
MoneyBackground.TextTransparency = 0.94
MoneyBackground.BackgroundTransparency = 1

local ToggleButton = Instance.new("TextButton", ScreenGui)
ToggleButton.Size = UDim2.new(0, 110, 0, 35)
ToggleButton.Position = UDim2.new(0.02, 0, 0.05, 0)
ToggleButton.Text = "[ Скрыть Меню ]"
ToggleButton.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
ToggleButton.TextColor3 = Color3.fromRGB(255, 200, 0)
ToggleButton.Font = Enum.Font.GothamBold
ToggleButton.TextSize = 10
ToggleButton.Visible = false
local tglStroke = Instance.new("UIStroke", ToggleButton)
tglStroke.Color = Color3.fromRGB(255, 200, 0)
tglStroke.Thickness = 1
Instance.new("UICorner", ToggleButton)

ToggleButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
    ToggleButton.Text = MainFrame.Visible and "[ Скрыть Меню ]" or "[ Открыть Меню ]"
end)

-- ==========================================
-- ЛЕВАЯ НАВИГАЦИЯ (САЙДБАР)
-- ==========================================
local Sidebar = Instance.new("Frame", MainFrame)
Sidebar.Size = UDim2.new(0, 105, 1, -20)
Sidebar.Position = UDim2.new(0, 8, 0, 10)
Sidebar.BackgroundTransparency = 1

local SideList = Instance.new("UIListLayout", Sidebar)
SideList.Padding = UDim.new(0, 10)

local EspTabBtn = Instance.new("TextButton", Sidebar)
EspTabBtn.Size = UDim2.new(1, 0, 0, 42)
EspTabBtn.Text = "ESP"
EspTabBtn.Font = Enum.Font.GothamBold
EspTabBtn.TextSize = 12
EspTabBtn.TextColor3 = Color3.fromRGB(255, 200, 0)
EspTabBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Instance.new("UICorner", EspTabBtn)

local FarmTabBtn = Instance.new("TextButton", Sidebar)
FarmTabBtn.Size = UDim2.new(1, 0, 0, 42)
FarmTabBtn.Text = "Auto Farm"
FarmTabBtn.Font = Enum.Font.GothamBold
FarmTabBtn.TextSize = 12
FarmTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
FarmTabBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Instance.new("UICorner", FarmTabBtn)

local Line = Instance.new("Frame", MainFrame)
Line.Size = UDim2.new(0, 2, 1, -20)
Line.Position = UDim2.new(0, 120, 0, 10)
Line.BackgroundColor3 = Color3.fromRGB(45, 45, 45)

-- ==========================================
-- КОНТЕНТ СТРАНИЦ
-- ==========================================
local Container = Instance.new("Frame", MainFrame)
Container.Size = UDim2.new(1, -130, 1, -16)
Container.Position = UDim2.new(0, 125, 0, 8)
Container.BackgroundTransparency = 1

local EspPage = Instance.new("ScrollingFrame", Container)
EspPage.Size = UDim2.new(1, 0, 1, 0)
EspPage.BackgroundTransparency = 1
EspPage.ScrollBarThickness = 2
EspPage.CanvasSize = UDim2.new(0, 0, 1.1, 0)
local EspList = Instance.new("UIListLayout", EspPage)
EspList.Padding = UDim.new(0, 6)

local FarmPage = Instance.new("ScrollingFrame", Container)
FarmPage.Size = UDim2.new(1, 0, 1, 0)
FarmPage.BackgroundTransparency = 1
FarmPage.Visible = false
FarmPage.ScrollBarThickness = 2
FarmPage.CanvasSize = UDim2.new(0, 0, 1.1, 0)
local FarmList = Instance.new("UIListLayout", FarmPage)
FarmList.Padding = UDim.new(0, 6)

EspTabBtn.MouseButton1Click:Connect(function()
    EspPage.Visible = true
    FarmPage.Visible = false
    EspTabBtn.TextColor3 = Color3.fromRGB(255, 200, 0)
    EspTabBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    FarmTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    FarmTabBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
end)

FarmTabBtn.MouseButton1Click:Connect(function()
    EspPage.Visible = false
    FarmPage.Visible = true
    FarmTabBtn.TextColor3 = Color3.fromRGB(255, 200, 0)
    FarmTabBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    EspTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    EspTabBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
end)

local ESP_States = {Common = false, Uncommon = false, Rare = false, Epic = false, Legendary = false}
local FARM_States = {Common = false, Uncommon = false, Rare = false, Epic = false, Legendary = false}

-- ==========================================
-- СКРИПТ С КРАСИВЫМИ ПОЛЗУНКАМИ ИЗ images (3).png
-- ==========================================
local function createRarityButtons(parent, targetTable, prefix)
    local raritiesOrder = {"Common", "Uncommon", "Rare", "Epic", "Legendary"}
    local ruNames = {Common = "Обычное", Uncommon = "Необычное", Rare = "Редкое", Epic = "Эпическое", Legendary = "Легендарное"}
    
    for _, rat in pairs(raritiesOrder) do
        local btn = Instance.new("TextButton", parent)
        btn.Size = UDim2.new(0.96, 0, 0, 38)
        btn.Text = "   " .. ruNames[rat]
        btn.TextXAlignment = Enum.TextXAlignment.Left
        btn.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
        btn.TextColor3 = Color3.fromRGB(240, 240, 240)
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 11
        Instance.new("UICorner", btn)
        
        -- Основа свитча-капсулы (Задний план из images (3).png)
        local ToggleBg = Instance.new("Frame", btn)
        ToggleBg.Size = UDim2.new(0, 38, 0, 20)
        ToggleBg.Position = UDim2.new(1, -48, 0.5, -10)
        ToggleBg.BackgroundColor3 = Color3.fromRGB(60, 60, 60) -- Выключенный серый цвет
        Instance.new("UICorner", ToggleBg).CornerRadius = UDim.new(1, 0) -- Капсула
        
        -- Круглый ползунок-бегунок внутри капсулы
        local Knob = Instance.new("Frame", ToggleBg)
        Knob.Size = UDim2.new(0, 14, 0, 14)
        Knob.Position = UDim2.new(0, 3, 0, 3) -- Стартовая позиция слева
        Knob.BackgroundColor3 = Color3.fromRGB(240, 240, 240)
        Instance.new("UICorner", Knob).CornerRadius = UDim.new(1, 0) -- Идеальный круг
        
        btn.MouseButton1Click:Connect(function()
            targetTable[rat] = not targetTable[rat]
            
            -- Конечные точки анимации ползунка
            local targetPos = targetTable[rat] and UDim2.new(1, -17, 0, 3) or UDim2.new(0, 3, 0, 3)
            local targetColor = targetTable[rat] and Color3.fromRGB(255, 200, 0) or Color3.fromRGB(60, 60, 60)
            
            -- Запуск плавного перекатывания
            TweenService:Create(Knob, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Position = targetPos}):Play()
            TweenService:Create(ToggleBg, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundColor3 = targetColor}):Play()
            
            if prefix == "ESP" and not targetTable[rat] then
                for _, v in pairs(CoreGui:GetChildren()) do
                    if v.Name:sub(1, 4) == "ESP_" and v:GetAttribute("Rarity") == rat then v:Destroy() end
                end
            end
        end)
    end
end

createRarityButtons(EspPage, ESP_States, "ESP")
createRarityButtons(FarmPage, FARM_States, "Фарм")

SubmitBtn.MouseButton1Click:Connect(function()
    if KeySystem[KeyInput.Text] then
        KeyFrame:Destroy()
        MainFrame.Visible = true
        ToggleButton.Visible = true
    else
        KeyInput.Text = ""
        KeyInput.PlaceholderText = "НЕВЕРНЫЙ КЛЮЧ!"
    end
end)

-- ==========================================
-- ИСПРАВЛЕННАЯ СИСТЕМА ФАРМА И РУССКИХ ТЕКСТОВ
-- ==========================================
local function getRarityFromRussianText(text)
    local t = string.lower(text)
    if t:find("легенд") or t:find("legendary") or t:find("мифич") then return "Legendary" end
    if t:find("эпик") or t:find("epic") then return "Epic" end
    if t:find("редк") or t:find("rare") then return "Rare" end
    if t:find("необыч") or t:find("uncommon") then return "Uncommon" end
    return "Common"
end

local function createClothingESP(part, infoText, rarity)
    local espName = "ESP_" .. part:GetFullName()
    local old = CoreGui:FindFirstChild(espName)
    if old then 
        old.BillboardGui.TextLabel.Text = infoText
        return 
    end
    
    local bboard = Instance.new("BillboardGui", CoreGui)
    bboard.Name = espName
    bboard.Adornee = part
    bboard.AlwaysOnTop = true
    bboard.Size = UDim2.new(0, 180, 0, 35)
    bboard.StudsOffset = Vector3.new(0, 3, 0)
    bboard:SetAttribute("Rarity", rarity)
    
    local label = Instance.new("TextLabel", bboard)
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = infoText
    label.Font = Enum.Font.GothamBold
    label.TextSize = 11
    label.TextStrokeTransparency = 0.2
    
    if rarity == "Legendary" then label.TextColor3 = Color3.fromRGB(255, 165, 0)
    elseif rarity == "Epic" then label.TextColor3 = Color3.fromRGB(160, 32, 240)
    elseif rarity == "Rare" then label.TextColor3 = Color3.fromRGB(0, 191, 255)
    elseif rarity == "Uncommon" then label.TextColor3 = Color3.fromRGB(50, 205, 50)
    else label.TextColor3 = Color3.fromRGB(240, 240, 240) end
end

task.spawn(function()
    while task.wait(0.2) do
        if MainFrame.Visible then
            local localPlayer = Players.LocalPlayer
            local character = localPlayer and localPlayer.Character
            local hrp = character and character:FindFirstChild("HumanoidRootPart")
            
            for _, obj in pairs(Workspace:GetDescendants()) do
                if obj.Name == "Mannequin" and obj:IsA("Model") then
                    local pSlot = obj.Parent
                    
                    local displayName = ""
                    for _, child in pairs(pSlot:GetDescendants()) do
                        if child:IsA("TextLabel") and child.Text ~= "" and not child.Text:find("Slot") then
                            displayName = child.Text
                            break
                        end
                    end
                    
                    if displayName == "" then
                        displayName = pSlot.Name:find("Slot") and "Одежда Магазина" or pSlot.Name
                    end
                    
                    local cleanName = displayName:gsub("%d+ R%$", ""):gsub("\n", " ")
                    local detectedRarity = getRarityFromRussianText(cleanName)
                    local targetPart = obj:FindFirstChild("Torso") or obj:FindFirstChild("Head") or obj:FindFirstChildWhichIsA("BasePart")
                    
                    if targetPart then
                        if ESP_States[detectedRarity] == true then
                            createClothingESP(targetPart, cleanName, detectedRarity)
                        else
                            local espName = "ESP_" .. targetPart:GetFullName()
                            if CoreGui:FindFirstChild(espName) then CoreGui[espName]:Destroy() end
                        end
                        
                        if FARM_States[detectedRarity] == true and hrp then
                            hrp.CFrame = targetPart.CFrame * CFrame.new(0, 0, -2)
                            task.wait(0.2)
                            
                            local prompt = obj:FindFirstChildWhichIsA("ProximityPrompt", true) or (pSlot and pSlot:FindFirstChildWhichIsA("ProximityPrompt", true))
                            if prompt then 
                                fireproximityprompt(prompt) 
                                task.wait(0.3)
                                
                                local playerGui = localPlayer:FindFirstChildWhichIsA("PlayerGui")
                                if playerGui then
                                    for _, gui in pairs(playerGui:GetDescendants()) do
                                        if gui:IsA("TextButton") and (gui.Text:lower():find("купить") or gui.Text:lower():find("buy") or gui.Text:lower():find("да") or gui.Text:lower():find("ок")) then
                                            local connections = gui:GetConnections("MouseButton1Click")
                                            for _, conn in pairs(connections) do conn:Fire() end
                                        end
                                    end
                                end
                                task.wait(0.5)
                            end
                        end
                    end
                end
            end
        end
    end
end)
