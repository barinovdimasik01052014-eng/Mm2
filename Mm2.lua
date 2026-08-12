-- MM2 GG SCRIPT v1.4
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

pcall(function()
    if CoreGui:FindFirstChild("GG_Menu") then
        CoreGui:FindFirstChild("GG_Menu"):Destroy()
    end
end)

local lang = "RU"
local mainBG = Color3.fromRGB(25, 25, 35)
local neonColor = Color3.fromRGB(0, 255, 255)

local L = {
    RU = {
        esp = "ESP Игроки", aim = "Aimbot", farm = "Auto Farm",
        speed = "Speed Hack", noclip = "Noclip", jump = "Super Jump",
        smooth = "Плавность", speedVal = "Скорость", jumpVal = "Сила прыжка",
        langBtn = "🌐 RU", bgBtn = "🎨 Фон", neonBtn = "💫 Неон"
    },
    EN = {
        esp = "ESP Players", aim = "Aimbot", farm = "Auto Farm",
        speed = "Speed Hack", noclip = "Noclip", jump = "Super Jump",
        smooth = "Smoothness", speedVal = "Speed", jumpVal = "Jump Power",
        langBtn = "🌐 EN", bgBtn = "🎨 BG", neonBtn = "💫 Neon"
    }
}
local function T(key) return L[lang][key] or key end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GG_Menu"
ScreenGui.Parent = CoreGui
ScreenGui.ResetOnSpawn = false

local GGToggle = Instance.new("TextButton")
GGToggle.Size = UDim2.new(0, 55, 0, 55)
GGToggle.Position = UDim2.new(0, 15, 0.5, -27)
GGToggle.BackgroundColor3 = Color3.fromRGB(255, 45, 45)
GGToggle.Text = "GG"
GGToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
GGToggle.TextSize = 22
GGToggle.Font = Enum.Font.GothamBlack
GGToggle.BorderSizePixel = 0
GGToggle.Active = true
GGToggle.Draggable = true
GGToggle.Parent = ScreenGui
Instance.new("UICorner", GGToggle).CornerRadius = UDim.new(0, 27)
local iconStroke = Instance.new("UIStroke", GGToggle)
iconStroke.Thickness = 2.5
iconStroke.Color = neonColor

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 550, 0, 400)
MainFrame.Position = UDim2.new(0.5, -275, 0.5, -200)
MainFrame.BackgroundColor3 = mainBG
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Visible = false
MainFrame.Parent = ScreenGui
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 14)
local mainStroke = Instance.new("UIStroke", MainFrame)
mainStroke.Thickness = 2
mainStroke.Color = neonColor

local TitleBar = Instance.new("Frame", MainFrame)
TitleBar.Size = UDim2.new(1, 0, 0, 50)
TitleBar.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
TitleBar.BorderSizePixel = 0
Instance.new("UICorner", TitleBar).CornerRadius = UDim.new(0, 14)

local TitleText = Instance.new("TextLabel", TitleBar)
TitleText.Size = UDim2.new(1, -50, 1, 0)
TitleText.Position = UDim2.new(0, 15, 0, 0)
TitleText.BackgroundTransparency = 1
TitleText.Text = "MM2 GG SCRIPT v1.4"
TitleText.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleText.TextSize = 16
TitleText.Font = Enum.Font.GothamBold
TitleText.TextXAlignment = Enum.TextXAlignment.Left

local MinimizeBtn = Instance.new("TextButton", TitleBar)
MinimizeBtn.Size = UDim2.new(0, 32, 0, 32)
MinimizeBtn.Position = UDim2.new(1, -38, 0, 9)
MinimizeBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
MinimizeBtn.Text = "━"
MinimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeBtn.TextSize = 18
MinimizeBtn.Font = Enum.Font.GothamBold
MinimizeBtn.BorderSizePixel = 0
Instance.new("UICorner", MinimizeBtn).CornerRadius = UDim.new(0, 8)

local TabFrame = Instance.new("Frame", MainFrame)
TabFrame.Size = UDim2.new(0, 135, 1, -50)
TabFrame.Position = UDim2.new(0, 0, 0, 50)
TabFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
TabFrame.BorderSizePixel = 0

local tabs = {}
local function createTab(name, pos)
    local tab = Instance.new("TextButton", TabFrame)
    tab.Size = UDim2.new(1, -10, 0, 42)
    tab.Position = UDim2.new(0, 5, 0, pos)
    tab.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
    tab.Text = name
    tab.TextColor3 = Color3.fromRGB(160, 160, 180)
    tab.TextSize = 11
    tab.Font = Enum.Font.GothamBold
    tab.BorderSizePixel = 0
    table.insert(tabs, tab)
    return tab
end

local MainTab = createTab("MAIN", 3)
local ESPTab = createTab("ESP", 49)
local AimTab = createTab("AIM", 95)
local FarmTab = createTab("FARM", 141)
local MoveTab = createTab("MOVE", 187)
local MiscTab = createTab("MISC", 233)

local ContentFrame = Instance.new("Frame", MainFrame)
ContentFrame.Size = UDim2.new(1, -145, 1, -60)
ContentFrame.Position = UDim2.new(0, 140, 0, 55)
ContentFrame.BackgroundTransparency = 1

local function createContent()
    local sf = Instance.new("ScrollingFrame", ContentFrame)
    sf.Size = UDim2.new(1, 0, 1, 0)
    sf.BackgroundTransparency = 1
    sf.ScrollBarThickness = 3
    sf.CanvasSize = UDim2.new(0, 0, 0, 400)
    sf.Visible = false
    return sf
end

local MainContent = createContent()
local ESPContent = createContent()
local AimContent = createContent()
local FarmContent = createContent()
local MoveContent = createContent()
local MiscContent = createContent()

local SelectFrame = Instance.new("Frame", MainFrame)
SelectFrame.Size = UDim2.new(1, 0, 1, -50)
SelectFrame.Position = UDim2.new(0, 0, 0, 50)
SelectFrame.BackgroundColor3 = mainBG
SelectFrame.BorderSizePixel = 0
SelectFrame.Visible = false

local SelectTitle = Instance.new("TextLabel", SelectFrame)
SelectTitle.Size = UDim2.new(1, -20, 0, 45)
SelectTitle.Position = UDim2.new(0, 15, 0, 10)
SelectTitle.BackgroundTransparency = 1
SelectTitle.Text = ""
SelectTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
SelectTitle.TextSize = 20
SelectTitle.Font = Enum.Font.GothamBold

local SelectScroll = Instance.new("ScrollingFrame", SelectFrame)
SelectScroll.Size = UDim2.new(1, -30, 1, -130)
SelectScroll.Position = UDim2.new(0, 15, 0, 70)
SelectScroll.BackgroundTransparency = 1
SelectScroll.ScrollBarThickness = 3
SelectScroll.CanvasSize = UDim2.new(0, 0, 0, 500)

local BackBtn = Instance.new("TextButton", SelectFrame)
BackBtn.Size = UDim2.new(0, 200, 0, 38)
BackBtn.Position = UDim2.new(0.5, -100, 1, -50)
BackBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
BackBtn.Text = "← Назад"
BackBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
BackBtn.TextSize = 14
BackBtn.Font = Enum.Font.Gotham
BackBtn.BorderSizePixel = 0
Instance.new("UICorner", BackBtn).CornerRadius = UDim.new(0, 10)

MainContent.Visible = true

local function switchTab(tab, content)
    for _, t in ipairs(tabs) do t.BackgroundColor3 = Color3.fromRGB(20, 20, 28) end
    tab.BackgroundColor3 = Color3.fromRGB(255, 45, 45)
    MainContent.Visible = false; ESPContent.Visible = false; AimContent.Visible = false
    FarmContent.Visible = false; MoveContent.Visible = false; MiscContent.Visible = false
    SelectFrame.Visible = false
    content.Visible = true
end

MainTab.MouseButton1Click:Connect(function() switchTab(MainTab, MainContent) end)
ESPTab.MouseButton1Click:Connect(function() switchTab(ESPTab, ESPContent) end)
AimTab.MouseButton1Click:Connect(function() switchTab(AimTab, AimContent) end)
FarmTab.MouseButton1Click:Connect(function() switchTab(FarmTab, FarmContent) end)
MoveTab.MouseButton1Click:Connect(function() switchTab(MoveTab, MoveContent) end)
MiscTab.MouseButton1Click:Connect(function() switchTab(MiscTab, MiscContent) end)

BackBtn.MouseButton1Click:Connect(function()
    SelectFrame.Visible = false
    MiscContent.Visible = true
end)

-- MAIN
local LogoMain = Instance.new("Frame", MainContent)
LogoMain.Size = UDim2.new(0, 80, 0, 80)
LogoMain.Position = UDim2.new(0.5, -40, 0, 20)
LogoMain.BackgroundColor3 = Color3.fromRGB(255, 45, 45)
LogoMain.BorderSizePixel = 0
Instance.new("UICorner", LogoMain).CornerRadius = UDim.new(0, 40)
local lt = Instance.new("TextLabel", LogoMain)
lt.Size = UDim2.new(1, 0, 1, 0); lt.BackgroundTransparency = 1
lt.Text = "GG"; lt.TextColor3 = Color3.fromRGB(255, 255, 255)
lt.TextSize = 36; lt.Font = Enum.Font.GothamBlack

for _, v in ipairs({
    {text = "MM2 GG SCRIPT", y = 115, s = 22, c = Color3.fromRGB(255, 255, 255), f = Enum.Font.GothamBlack},
    {text = "v1.4", y = 148, s = 16, c = neonColor, f = Enum.Font.GothamBold},
    {text = "Created by GG", y = 175, s = 13, c = Color3.fromRGB(180, 180, 200), f = Enum.Font.Gotham},
    {text = "TikTok: GG", y = 198, s = 13, c = Color3.fromRGB(255, 50, 50), f = Enum.Font.GothamBold}
}) do
    local lbl = Instance.new("TextLabel", MainContent)
    lbl.Size = UDim2.new(1, 0, 0, 20); lbl.Position = UDim2.new(0, 0, 0, v.y)
    lbl.BackgroundTransparency = 1; lbl.Text = v.text
    lbl.TextColor3 = v.c; lbl.TextSize = v.s; lbl.Font = v.f
end

-- Цвета
local bgColors = {
    {name = "Тёмный", c = Color3.fromRGB(25, 25, 35)},
    {name = "Красный", c = Color3.fromRGB(50, 15, 15)},
    {name = "Синий", c = Color3.fromRGB(15, 15, 50)},
    {name = "Зелёный", c = Color3.fromRGB(15, 45, 15)},
    {name = "Фиолет", c = Color3.fromRGB(40, 15, 45)},
    {name = "Оранж", c = Color3.fromRGB(50, 30, 10)},
    {name = "Розовый", c = Color3.fromRGB(50, 15, 35)},
    {name = "Белый", c = Color3.fromRGB(60, 60, 70)}
}
local neonColors = {
    {name = "Циан", c = Color3.fromRGB(0, 255, 255)},
    {name = "Красный", c = Color3.fromRGB(255, 0, 60)},
    {name = "Синий", c = Color3.fromRGB(0, 120, 255)},
    {name = "Зелёный", c = Color3.fromRGB(0, 255, 50)},
    {name = "Фиолет", c = Color3.fromRGB(180, 0, 255)},
    {name = "Розовый", c = Color3.fromRGB(255, 0, 180)},
    {name = "Оранж", c = Color3.fromRGB(255, 140, 0)},
    {name = "Белый", c = Color3.fromRGB(255, 255, 255)}
}

local function showColorSelector(title, colors, callback)
    SelectFrame.Visible = true
    SelectTitle.Text = title
    for _, v in ipairs(SelectScroll:GetChildren()) do v:Destroy() end
    for i, color in ipairs(colors) do
        local btn = Instance.new("TextButton", SelectScroll)
        btn.Size = UDim2.new(1, -10, 0, 45)
        btn.Position = UDim2.new(0, 5, 0, (i-1)*50)
        btn.BackgroundColor3 = color.c
        btn.Text = color.name
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        btn.TextSize = 14; btn.Font = Enum.Font.GothamBold
        btn.BorderSizePixel = 0
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)
        btn.MouseButton1Click:Connect(function()
            callback(color.c)
            SelectFrame.Visible = false
            MiscContent.Visible = true
        end)
    end
    SelectScroll.CanvasSize = UDim2.new(0, 0, 0, #colors * 50 + 10)
    MiscContent.Visible = false
end

-- UI
local allLabels = {}
local function createToggle(key, parent, y, callback)
    local frame = Instance.new("Frame", parent)
    frame.Size = UDim2.new(1, -5, 0, 44)
    frame.Position = UDim2.new(0, 2, 0, y)
    frame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    frame.BorderSizePixel = 0
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)
    
    local label = Instance.new("TextLabel", frame)
    label.Size = UDim2.new(0, 200, 1, 0); label.Position = UDim2.new(0, 12, 0, 0)
    label.BackgroundTransparency = 1; label.Text = T(key)
    label.TextColor3 = Color3.fromRGB(240, 240, 255); label.TextSize = 13
    label.Font = Enum.Font.Gotham; label.TextXAlignment = Enum.TextXAlignment.Left
    table.insert(allLabels, {label = label, key = key})
    
    local btn = Instance.new("TextButton", frame)
    btn.Size = UDim2.new(0, 50, 0, 28); btn.Position = UDim2.new(1, -58, 0.5, -14)
    btn.BackgroundColor3 = Color3.fromRGB(45, 45, 55); btn.Text = ""
    btn.BorderSizePixel = 0
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 14)
    
    local dot = Instance.new("Frame", btn)
    dot.Size = UDim2.new(0, 22, 0, 22); dot.Position = UDim2.new(0, 3, 0.5, -11)
    dot.BackgroundColor3 = Color3.fromRGB(200, 200, 220); dot.BorderSizePixel = 0
    Instance.new("UICorner", dot).CornerRadius = UDim.new(0, 11)
    
    local enabled = false
    
    btn.MouseButton1Click:Connect(function()
        enabled = not enabled
        if enabled then
            btn.BackgroundColor3 = Color3.fromRGB(255, 45, 45)
            dot.Position = UDim2.new(1, -25, 0.5, -11)
        else
            btn.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
            dot.Position = UDim2.new(0, 3, 0.5, -11)
        end
        callback(enabled)
    end)
end

local function createSlider(key, min, max, default, parent, y, callback)
    local frame = Instance.new("Frame", parent)
    frame.Size = UDim2.new(1, -5, 0, 80)
    frame.Position = UDim2.new(0, 2, 0, y)
    frame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    frame.BorderSizePixel = 0
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)
    
    local nameLabel = Instance.new("TextLabel", frame)
    nameLabel.Size = UDim2.new(0, 250, 0, 22); nameLabel.Position = UDim2.new(0, 12, 0, 8)
    nameLabel.BackgroundTransparency = 1; nameLabel.Text = T(key) .. ": " .. default
    nameLabel.TextColor3 = Color3.fromRGB(240, 240, 255); nameLabel.TextSize = 13
    nameLabel.Font = Enum.Font.GothamBold; nameLabel.TextXAlignment = Enum.TextXAlignment.Left
    table.insert(allLabels, {label = nameLabel, key = key})
    
    local inputBox = Instance.new("TextBox", frame)
    inputBox.Size = UDim2.new(0, 60, 0, 26); inputBox.Position = UDim2.new(1, -68, 0, 6)
    inputBox.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    inputBox.TextColor3 = Color3.fromRGB(255, 255, 255); inputBox.Text = tostring(default)
    inputBox.Font = Enum.Font.Gotham; inputBox.TextSize = 13; inputBox.BorderSizePixel = 0
    Instance.new("UICorner", inputBox).CornerRadius = UDim.new(0, 8)
    
    local sliderFrame = Instance.new("Frame", frame)
    sliderFrame.Size = UDim2.new(1, -75, 0, 22); sliderFrame.Position = UDim2.new(0, 12, 0, 42)
    sliderFrame.BackgroundColor3 = Color3.fromRGB(45, 45, 55); sliderFrame.BorderSizePixel = 0
    Instance.new("UICorner", sliderFrame).CornerRadius = UDim.new(0, 11)
    
    local fill = Instance.new("Frame", sliderFrame)
    fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(255, 45, 45); fill.BorderSizePixel = 0
    Instance.new("UICorner", fill).CornerRadius = UDim.new(0, 11)
    
    local dragging = false
    
    local function update()
        local mp = UserInputService:GetMouseLocation()
        local sp = sliderFrame.AbsolutePosition
        local ss = sliderFrame.AbsoluteSize
        local p = math.clamp((mp.X - sp.X) / ss.X, 0, 1)
        local v = math.floor(min + (max - min) * p)
        fill.Size = UDim2.new(p, 0, 1, 0)
        nameLabel.Text = T(key) .. ": " .. v
        inputBox.Text = tostring(v)
        callback(v)
    end
    
    sliderFrame.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = true update() end
    end)
    UserInputService.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
    end)
    UserInputService.InputChanged:Connect(function(i)
        if dragging and i.UserInputType == Enum.UserInputType.MouseMovement then update() end
    end)
    inputBox.FocusLost:Connect(function()
        local v = math.clamp(tonumber(inputBox.Text) or default, min, max)
        fill.Size = UDim2.new((v - min) / (max - min), 0, 1, 0)
        nameLabel.Text = T(key) .. ": " .. math.floor(v)
        inputBox.Text = tostring(math.floor(v))
        callback(v)
    end)
end

local function createButton(key, parent, y, callback)
    local btn = Instance.new("TextButton", parent)
    btn.Size = UDim2.new(1, -10, 0, 42); btn.Position = UDim2.new(0, 5, 0, y)
    btn.BackgroundColor3 = Color3.fromRGB(40, 40, 50); btn.Text = T(key)
    btn.TextColor3 = Color3.fromRGB(255, 255, 255); btn.TextSize = 14
    btn.Font = Enum.Font.GothamBold; btn.BorderSizePixel = 0
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)
    Instance.new("UIStroke", btn).Thickness = 1.5
    btn.UIStroke.Color = neonColor
    btn.MouseButton1Click:Connect(callback)
    table.insert(allLabels, {label = btn, key = key})
    return btn
end

function refreshLang()
    for _, d in ipairs(allLabels) do
        d.label.Text = T(d.key)
        if d.label:IsA("TextLabel") and d.label.Text:find(":") then
            local p = d.label.Text:split(": ")
            d.label.Text = T(d.key) .. ": " .. (p[2] or "")
        end
    end
end

-- СИСТЕМЫ
local esp, highlights = false, {}
local aimbot, aimSmooth = false, 8
local farm = false
local speedOn, speedVal = false, 50
local noclipOn, noclipConn = false, nil
local jumpOn, jumpVal = false, 150

-- ИСПРАВЛЕННАЯ ФУНКЦИЯ ОПРЕДЕЛЕНИЯ РОЛИ
local function getRole(plr)
    if not plr then return "Innocent" end
    
    -- Проверяем Character на оружие
    if plr.Character then
        for _, v in ipairs(plr.Character:GetChildren()) do
            if v:IsA("Tool") then
                local name = v.Name:lower()
                -- Проверяем разные названия ножей
                if name:find("knife") or name:find("murder") or name:find("kill") then
                    return "Murderer"
                end
                -- Проверяем разные названия пистолетов
                if name:find("gun") or name:find("sheriff") or name:find("pistol") or name:find("revolver") then
                    return "Sheriff"
                end
            end
        end
    end
    
    -- Проверяем Backpack
    local bp = plr:FindFirstChild("Backpack")
    if bp then
        for _, v in ipairs(bp:GetChildren()) do
            if v:IsA("Tool") then
                local name = v.Name:lower()
                if name:find("knife") or name:find("murder") or name:find("kill") then
                    return "Murderer"
                end
                if name:find("gun") or name:find("sheriff") or name:find("pistol") or name:find("revolver") then
                    return "Sheriff"
                end
            end
        end
    end
    
    return "Innocent"
end

local function addESP(p)
    if p == LocalPlayer then return end
    local function c()
        local ch = p.Character; if not ch then return end
        if highlights[p] then highlights[p]:Destroy() end
        local h = Instance.new("Highlight")
        h.FillTransparency = 0.3; h.OutlineTransparency = 0.8
        h.Adornee = ch; h.Parent = ch; highlights[p] = h
        local r = getRole(p)
        if r == "Murderer" then
            h.FillColor = Color3.fromRGB(255, 0, 0)
            h.OutlineColor = Color3.fromRGB(200, 0, 0)
        elseif r == "Sheriff" then
            h.FillColor = Color3.fromRGB(0, 100, 255)
            h.OutlineColor = Color3.fromRGB(0, 50, 200)
        else
            h.FillColor = Color3.fromRGB(0, 255, 0)
            h.OutlineColor = Color3.fromRGB(0, 200, 0)
        end
    end
    if p.Character then c() end
    p.CharacterAdded:Connect(function() if esp then task.wait(0.3) c() end end)
end

local function removeESP(p)
    if highlights[p] then highlights[p]:Destroy() highlights[p] = nil end
end

local function getClosest()
    local cl, sh = nil, 200
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("Head") then
            local pos = Camera:WorldToViewportPoint(p.Character.Head.Position)
            local d = (Vector2.new(pos.X, pos.Y) - Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)).Magnitude
            if d < sh then sh = d; cl = p end
        end
    end
    return cl
end

local function getCoin()
    if not LocalPlayer.Character or not LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then return nil end
    local r = LocalPlayer.Character.HumanoidRootPart.Position
    local n, sh = nil, 50
    for _, o in ipairs(Workspace:GetDescendants()) do
        if o:IsA("BasePart") and o.Name:lower():find("coin") and o.Parent then
            local d = (o.Position - r).Magnitude
            if d < sh then sh = d; n = o end
        end
    end
    return n
end

-- UI
createToggle("esp", ESPContent, 5, function(s)
    esp = s
    if s then for _, p in ipairs(Players:GetPlayers()) do if p ~= LocalPlayer then addESP(p) end end
    else for _, p in ipairs(Players:GetPlayers()) do removeESP(p) end end
end)

createToggle("aim", AimContent, 5, function(s) aimbot = s end)
createSlider("smooth", 1, 30, 8, AimContent, 55, function(v) aimSmooth = v end)

createToggle("farm", FarmContent, 5, function(s) farm = s end)

createToggle("speed", MoveContent, 5, function(s)
    speedOn = s
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.WalkSpeed = s and speedVal or 16
    end
end)
createSlider("speedVal", 20, 200, 50, MoveContent, 55, function(v)
    speedVal = v
    if speedOn and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.WalkSpeed = v
    end
end)

createToggle("noclip", MoveContent, 145, function(s)
    noclipOn = s
    if s then
        noclipConn = RunService.Stepped:Connect(function()
            if LocalPlayer.Character then
                for _, v in ipairs(LocalPlayer.Character:GetDescendants()) do
                    if v:IsA("BasePart") then v.CanCollide = false end
                end
            end
        end)
    else
        if noclipConn then noclipConn:Disconnect() noclipConn = nil end
    end
end)

createToggle("jump", MoveContent, 195, function(s)
    jumpOn = s
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.JumpPower = s and jumpVal or 50
    end
end)
createSlider("jumpVal", 70, 500, 150, MoveContent, 245, function(v)
    jumpVal = v
    if jumpOn and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.JumpPower = v
    end
end)

-- MISC
createButton("bgBtn", MiscContent, 5, function()
    showColorSelector("Цвет фона", bgColors, function(c) mainBG = c; MainFrame.BackgroundColor3 = c end)
end)
createButton("neonBtn", MiscContent, 55, function()
    showColorSelector("Цвет неона", neonColors, function(c)
        neonColor = c; mainStroke.Color = c; iconStroke.Color = c
    end)
end)
createButton("langBtn", MiscContent, 105, function()
    lang = lang == "RU" and "EN" or "RU"; refreshLang()
end)

-- ЦИКЛ
RunService.RenderStepped:Connect(function()
    if esp then
        for p, h in pairs(highlights) do
            if h and h.Parent then
                local r = getRole(p)
                if r == "Murderer" then
                    h.FillColor = Color3.fromRGB(255, 0, 0)
                    h.OutlineColor = Color3.fromRGB(200, 0, 0)
                elseif r == "Sheriff" then
                    h.FillColor = Color3.fromRGB(0, 100, 255)
                    h.OutlineColor = Color3.fromRGB(0, 50, 200)
                else
                    h.FillColor = Color3.fromRGB(0, 255, 0)
                    h.OutlineColor = Color3.fromRGB(0, 200, 0)
                end
            end
        end
    end
    if aimbot then
        local t = getClosest()
        if t and t.Character and t.Character:FindFirstChild("Head") then
            local tp = t.Character.Head.Position
            local cp = Camera.CFrame.Position
            Camera.CFrame = Camera.CFrame:Lerp(CFrame.new(cp, cp + (tp - cp).Unit), aimSmooth/100)
        end
    end
    if farm and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local coin = getCoin()
        if coin then LocalPlayer.Character.HumanoidRootPart.CFrame = coin.CFrame + Vector3.new(0, 3, 0) end
    end
end)

Players.PlayerAdded:Connect(function(p) if esp then addESP(p) end end)
Players.PlayerRemoving:Connect(function(p) removeESP(p) end)

LocalPlayer.CharacterAdded:Connect(function(char)
    task.wait(0.5)
    if speedOn and char:FindFirstChild("Humanoid") then char.Humanoid.WalkSpeed = speedVal end
    if jumpOn and char:FindFirstChild("Humanoid") then char.Humanoid.JumpPower = jumpVal end
    if noclipOn then for _, v in ipairs(char:GetDescendants()) do if v:IsA("BasePart") then v.CanCollide = false end end end
end)

GGToggle.MouseButton1Click:Connect(function() MainFrame.Visible = true; GGToggle.Visible = false end)
MinimizeBtn.MouseButton1Click:Connect(function() MainFrame.Visible = false; GGToggle.Visible = true end)

print("GG Script v1.4 Ready!")
