-- ============================================
-- 🌸 WJ PRO v2 - ПОЛНЫЙ СКРИПТ (НОВЫЙ ESP)
-- ============================================

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local TweenService = game:GetService("TweenService")
local TeleportService = game:GetService("TeleportService")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local ADMIN_KEY = "588792iop"
local activated = false
local PROJECT_NAME = "🌸 WJ PRO v2"

local KeysDB = {}
local Camera = Workspace.CurrentCamera

-- ============================================
-- 80 ГОТОВЫХ КЛЮЧЕЙ (ПО 20 НА ТАРИФ)
-- ============================================

local function addKey(key, tariff, seconds)
    local expires = -1
    if seconds > 0 then expires = os.time() + seconds end
    KeysDB[key] = {
        tariff = tariff,
        created = os.time(),
        expires = expires,
        used = false,
        used_by = nil
    }
end

-- ========== 1 ДЕНЬ (20 штук) ==========
addKey("7XK3-9M2P-4R6T-8V1B", "1 день", 86400)
addKey("2A5C-6N8D-3E9F-7G2H", "1 день", 86400)
addKey("9J4K-1L5M-8P2Q-3R6S", "1 день", 86400)
addKey("4T7U-2V8W-5X1Y-9Z3A", "1 день", 86400)
addKey("6B2C-8D4E-1F7G-3H5I", "1 день", 86400)
addKey("3J9K-7L1M-4N6O-2P8Q", "1 день", 86400)
addKey("5R3S-9T7U-1V4W-6X2Y", "1 день", 86400)
addKey("8Z4A-2B6C-5D9E-7F1G", "1 день", 86400)
addKey("1H3I-4J7K-8L2M-5N6O", "1 день", 86400)
addKey("2P5Q-6R9S-3T1U-7V4W", "1 день", 86400)
addKey("7X9Y-1Z3A-8B2C-4D6E", "1 день", 86400)
addKey("3F5G-7H9I-2J4K-6L8M", "1 день", 86400)
addKey("4N6O-8P2Q-5R7S-9T1U", "1 день", 86400)
addKey("6V8W-1X3Y-4Z2A-7B5C", "1 день", 86400)
addKey("9D1E-2F4G-8H6I-3J7K", "1 день", 86400)
addKey("5L7M-9N3O-1P5Q-2R6S", "1 день", 86400)
addKey("3T8U-6V1W-9X4Y-7Z2A", "1 день", 86400)
addKey("4B6C-8D2E-5F9G-1H3I", "1 день", 86400)
addKey("2J7K-6L1M-3N8O-5P4Q", "1 день", 86400)
addKey("8R2S-4T6U-7V3W-1X5Y", "1 день", 86400)

-- ========== 1 НЕДЕЛЯ (20 штук) ==========
addKey("9Z1A-3B5C-7D8E-2F4G", "1 неделя", 604800)
addKey("6H2I-8J3K-1L4M-5N7O", "1 неделя", 604800)
addKey("4P6Q-9R1S-2T3U-7V5W", "1 неделя", 604800)
addKey("3X8Y-5Z1A-6B2C-9D4E", "1 неделя", 604800)
addKey("1F7G-4H9I-2J3K-8L5M", "1 неделя", 604800)
addKey("7N2O-5P8Q-3R6S-1T4U", "1 неделя", 604800)
addKey("6V3W-9X1Y-4Z7A-8B2C", "1 неделя", 604800)
addKey("5D8E-2F6G-9H1I-3J4K", "1 неделя", 604800)
addKey("4L7M-1N3O-8P5Q-2R6S", "1 неделя", 604800)
addKey("3T9U-6V2W-7X4Y-5Z1A", "1 неделя", 604800)
addKey("2B4C-8D6E-3F1G-9H7I", "1 неделя", 604800)
addKey("1J5K-7L2M-4N8O-6P3Q", "1 неделя", 604800)
addKey("9R4S-2T6U-5V1W-8X3Y", "1 неделя", 604800)
addKey("7Z2A-4B8C-1D5E-6F9G", "1 неделя", 604800)
addKey("3H6I-9J1K-2L4M-7N5O", "1 неделя", 604800)
addKey("8P3Q-5R7S-1T2U-4V6W", "1 неделя", 604800)
addKey("4X9Y-6Z1A-7B3C-2D5E", "1 неделя", 604800)
addKey("5F8G-1H2I-9J6K-3L4M", "1 неделя", 604800)
addKey("2N7O-4P1Q-6R8S-5T3U", "1 неделя", 604800)
addKey("1V4W-3X6Y-8Z2A-7B9C", "1 неделя", 604800)

-- ========== 1 МЕСЯЦ (20 штук) ==========
addKey("6D2E-4F8G-1H5I-7J3K", "1 месяц", 2592000)
addKey("9L1M-3N6O-8P2Q-4R5S", "1 месяц", 2592000)
addKey("5T7U-1V3W-2X4Y-6Z8A", "1 месяц", 2592000)
addKey("8B2C-9D4E-7F1G-3H5I", "1 месяц", 2592000)
addKey("2J6K-5L7M-4N8O-1P3Q", "1 месяц", 2592000)
addKey("7R9S-8T2U-6V1W-4X3Y", "1 месяц", 2592000)
addKey("3Z5A-1B6C-4D7E-9F8G", "1 месяц", 2592000)
addKey("4H2I-7J1K-5L9M-6N3O", "1 месяц", 2592000)
addKey("1P8Q-3R4S-2T6U-9V7W", "1 месяц", 2592000)
addKey("5X1Y-8Z3A-6B2C-4D9E", "1 месяц", 2592000)
addKey("7F4G-2H6I-9J3K-1L5M", "1 месяц", 2592000)
addKey("6N8O-3P1Q-5R7S-8T2U", "1 месяц", 2592000)
addKey("2V4W-9X6Y-1Z3A-7B5C", "1 месяц", 2592000)
addKey("8D1E-5F7G-3H9I-4J2K", "1 месяц", 2592000)
addKey("9L6M-2N4O-7P5Q-1R3S", "1 месяц", 2592000)
addKey("3T8U-4V2W-5X9Y-6Z1A", "1 месяц", 2592000)
addKey("1B7C-8D3E-2F4G-5H6I", "1 месяц", 2592000)
addKey("4J5K-6L7M-8N1O-2P9Q", "1 месяц", 2592000)
addKey("7R3S-1T5U-9V6W-3X8Y", "1 месяц", 2592000)
addKey("5Z2A-6B7C-4D8E-9F1G", "1 месяц", 2592000)

-- ========== НАВСЕГДА (20 штук) ==========
addKey("2H3I-4J5K-6L7M-8N9O", "Навсегда", -1)
addKey("1P2Q-3R4S-5T6U-7V8W", "Навсегда", -1)
addKey("9X1Y-2Z3A-4B5C-6D7E", "Навсегда", -1)
addKey("8F1G-2H3I-4J5K-6L7M", "Навсегда", -1)
addKey("7N8O-9P1Q-2R3S-4T5U", "Навсегда", -1)
addKey("6V7W-8X1Y-2Z3A-4B5C", "Навсегда", -1)
addKey("5D6E-7F8G-9H1I-2J3K", "Навсегда", -1)
addKey("4L5M-6N7O-8P9Q-1R2S", "Навсегда", -1)
addKey("3T4U-5V6W-7X8Y-9Z1A", "Навсегда", -1)
addKey("2B3C-4D5E-6F7G-8H9I", "Навсегда", -1)
addKey("1J2K-3L4M-5N6O-7P8Q", "Навсегда", -1)
addKey("9R1S-2T3U-4V5W-6X7Y", "Навсегда", -1)
addKey("8Z2A-3B4C-5D6E-7F8G", "Навсегда", -1)
addKey("7H1I-2J3K-4L5M-6N7O", "Навсегда", -1)
addKey("6P8Q-9R1S-2T3U-4V5W", "Навсегда", -1)
addKey("5X6Y-7Z8A-9B1C-2D3E", "Навсегда", -1)
addKey("4F5G-6H7I-8J9K-1L2M", "Навсегда", -1)
addKey("3N4O-5P6Q-7R8S-9T1U", "Навсегда", -1)
addKey("2V3W-4X5Y-6Z7A-8B9C", "Навсегда", -1)
addKey("1D2E-3F4G-5H6I-7J8K", "Навсегда", -1)

-- ============================================
-- ПРОВЕРКА КЛЮЧА
-- ============================================

local function checkKey(key)
    key = key:upper()
    if key == "588792IOP" then return true, "admin" end
    local data = KeysDB[key]
    if not data then return false, "❌ Ключ не найден!" end
    if data.used then return false, "❌ Ключ уже использован!" end
    if data.expires ~= -1 and os.time() > data.expires then
        data.used = true
        return false, "❌ Срок ключа истёк!"
    end
    data.used = true
    data.used_by = LocalPlayer.Name
    return true, "key"
end

-- ============================================
-- УВЕДОМЛЕНИЯ
-- ============================================

local function showNotify(text, color)
    color = color or Color3.fromRGB(255, 200, 100)
    local gui = Instance.new("ScreenGui")
    gui.Parent = LocalPlayer.PlayerGui
    gui.ResetOnSpawn = false
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 320, 0, 45)
    frame.Position = UDim2.new(0.5, -160, 0.85, 0)
    frame.BackgroundColor3 = Color3.fromRGB(10, 10, 20)
    frame.BackgroundTransparency = 0.1
    frame.BorderSizePixel = 2
    frame.BorderColor3 = color
    frame.Parent = gui
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 12)
    corner.Parent = frame
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -20, 1, 0)
    label.Position = UDim2.new(0, 10, 0, 0)
    label.BackgroundTransparency = 1
    label.Font = Enum.Font.GothamBold
    label.TextSize = 16
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.Text = text
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame
    task.wait(2.5)
    gui:Destroy()
end

-- ============================================
-- ГЛАВНОЕ МЕНЮ
-- ============================================

local function createMainUI()
    if LocalPlayer.PlayerGui:FindFirstChild("MainUI") then
        LocalPlayer.PlayerGui.MainUI:Destroy()
    end
    
    local gui = Instance.new("ScreenGui")
    gui.Name = "MainUI"
    gui.Parent = LocalPlayer.PlayerGui
    gui.ResetOnSpawn = false
    
    local main = Instance.new("Frame")
    main.Size = UDim2.new(0, 380, 0, 450)
    main.Position = UDim2.new(0.5, -190, 0.05, 0)
    main.BackgroundColor3 = Color3.fromRGB(18, 12, 32)
    main.BackgroundTransparency = 0.05
    main.BorderSizePixel = 2
    main.BorderColor3 = Color3.fromRGB(255, 100, 200)
    main.Active = true
    main.Parent = gui
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 14)
    corner.Parent = main
    
    local drag = false
    local startPos, startMouse
    main.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            drag = true
            startPos = main.Position
            startMouse = input.Position
        end
    end)
    main.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            drag = false
        end
    end)
    main.InputChanged:Connect(function(input)
        if drag and input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = input.Position - startMouse
            main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    
    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 30)
    title.Text = PROJECT_NAME
    title.TextColor3 = Color3.fromRGB(255, 150, 200)
    title.BackgroundTransparency = 1
    title.Font = Enum.Font.GothamBold
    title.TextSize = 14
    title.Parent = main
    
    local adminBtn = Instance.new("TextButton")
    adminBtn.Size = UDim2.new(0, 28, 0, 28)
    adminBtn.Position = UDim2.new(0.92, 0, 0.01, 0)
    adminBtn.BackgroundColor3 = Color3.fromRGB(255, 200, 100)
    adminBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
    adminBtn.Text = "⚙"
    adminBtn.Font = Enum.Font.GothamBold
    adminBtn.TextSize = 16
    adminBtn.Parent = title
    local aCorner = Instance.new("UICorner")
    aCorner.CornerRadius = UDim.new(0, 6)
    aCorner.Parent = adminBtn
    adminBtn.Activated:Connect(function()
        if activated then
            showAdminPanel()
        else
            showNotify("❌ Активируй ключ!")
        end
    end)
    
    local minBtn = Instance.new("TextButton")
    minBtn.Size = UDim2.new(0, 22, 0, 22)
    minBtn.Position = UDim2.new(0.82, 0, 0.01, 0)
    minBtn.BackgroundColor3 = Color3.fromRGB(255, 80, 150)
    minBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    minBtn.Text = "−"
    minBtn.Font = Enum.Font.GothamBold
    minBtn.TextSize = 14
    minBtn.Parent = title
    local mCorner = Instance.new("UICorner")
    mCorner.CornerRadius = UDim.new(0, 6)
    mCorner.Parent = minBtn
    
    local minimized = false
    local content = Instance.new("Frame")
    content.Size = UDim2.new(1, 0, 1, -30)
    content.Position = UDim2.new(0, 0, 0, 30)
    content.BackgroundTransparency = 1
    content.Parent = main
    
    minBtn.MouseButton1Click:Connect(function()
        minimized = not minimized
        if minimized then
            main.Size = UDim2.new(0, 380, 0, 30)
            content.Visible = false
            minBtn.Text = "+"
        else
            main.Size = UDim2.new(0, 380, 0, 450)
            content.Visible = true
            minBtn.Text = "−"
        end
    end)
    
    -- ОСТАВЛЯЕМ НУЖНЫЕ ВКЛАДКИ
    local tabs = {"📦 ESP", "💎 Выгода", "✈️ FLY", "🧱 Прозрачные стены", "🚀 Спидхак", "⚙️ Настройки"}
    local tabBtns = {}
    local tabContents = {}
    
    for i = 1, 6 do
        local tab = Instance.new("TextButton")
        tab.Size = UDim2.new(0.16, 0, 0, 26)
        tab.Position = UDim2.new(0.16*(i-1), 0, 0.02, 0)
        tab.BackgroundColor3 = i == 6 and Color3.fromRGB(255, 80, 150) or Color3.fromRGB(30, 20, 50)
        tab.TextColor3 = Color3.fromRGB(255, 255, 255)
        tab.Text = tabs[i]
        tab.Font = Enum.Font.Gotham
        tab.TextSize = 8
        tab.Parent = content
        local tc = Instance.new("UICorner")
        tc.CornerRadius = UDim.new(0, 6)
        tc.Parent = tab
        tabBtns[i] = tab
        
        local tabContent = Instance.new("Frame")
        tabContent.Size = UDim2.new(0.95, 0, 0.86, 0)
        tabContent.Position = UDim2.new(0.025, 0, 0.10, 0)
        tabContent.BackgroundTransparency = 1
        tabContent.Visible = i == 6 -- СРАЗУ ОТКРЫТА ВКЛАДКА "НАСТРОЙКИ"
        tabContent.Parent = content
        tabContents[i] = tabContent
        
        tab.MouseButton1Click:Connect(function()
            for j = 1, 6 do
                tabContents[j].Visible = false
                tabBtns[j].BackgroundColor3 = Color3.fromRGB(30, 20, 50)
            end
            tabContents[i].Visible = true
            tab.BackgroundColor3 = Color3.fromRGB(255, 80, 150)
        end)
    end

    -- ===== 1: ESP (НОВЫЙ ЗАГРУЗЧИК) =====
    local espTab = tabContents[1]
    local espLabel = Instance.new("TextLabel")
    espLabel.Size = UDim2.new(0.9, 0, 0, 25)
    espLabel.Position = UDim2.new(0.05, 0, 0.02, 0)
    espLabel.Text = "📦 Настройки ESP"
    espLabel.TextColor3 = Color3.fromRGB(255, 200, 220)
    espLabel.BackgroundTransparency = 1
    espLabel.Font = Enum.Font.GothamBold
    espLabel.TextSize = 12
    espLabel.Parent = espTab

    -- Кнопка открытия меню ESP
    local openMenuBtn = Instance.new("TextButton")
    openMenuBtn.Size = UDim2.new(0.8, 0, 0, 40)
    openMenuBtn.Position = UDim2.new(0.1, 0, 0.20, 0)
    openMenuBtn.BackgroundColor3 = Color3.fromRGB(50, 120, 255)
    openMenuBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    openMenuBtn.Text = "⚡ Открыть ESP меню"
    openMenuBtn.Font = Enum.Font.GothamBold
    openMenuBtn.TextSize = 14
    openMenuBtn.Parent = espTab
    local oCorner = Instance.new("UICorner")
    oCorner.CornerRadius = UDim.new(0, 8)
    oCorner.Parent = openMenuBtn

    local menuOpened = false

    openMenuBtn.MouseButton1Click:Connect(function()
        if menuOpened then
            showNotify("✅ Меню ESP уже открыто!")
            return
        end

        showNotify("⏳ Загрузка ESP...")
        
        local success = pcall(function()
            loadstring(game:HttpGet("https://raw.githubusercontent.com/aleks377v-ctrl/tsum-chitik/refs/heads/main/tsum.lua"))()
        end)

        if success then
            menuOpened = true
            showNotify("✅ Новое ESP меню загружено!")
        else
            showNotify("❌ Ошибка загрузки ESP!")
        end
    end)

    local espStatus = Instance.new("TextLabel")
    espStatus.Size = UDim2.new(0.9, 0, 0, 22)
    espStatus.Position = UDim2.new(0.05, 0, 0.70, 0)
    espStatus.Text = "📊 Нажмите кнопку выше"
    espStatus.TextColor3 = Color3.fromRGB(220, 220, 230)
    espStatus.BackgroundTransparency = 1
    espStatus.Font = Enum.Font.Gotham
    espStatus.TextSize = 12
    espStatus.Parent = espTab
    
    -- ===== 2: ВЫГОДА =====
    local loadTab = tabContents[2]
    local loadLabel = Instance.new("TextLabel")
    loadLabel.Size = UDim2.new(0.9, 0, 0, 22)
    loadLabel.Position = UDim2.new(0.05, 0, 0.02, 0)
    loadLabel.Text = "💎 Сторонний скрипт"
    loadLabel.TextColor3 = Color3.fromRGB(255, 200, 220)
    loadLabel.BackgroundTransparency = 1
    loadLabel.Font = Enum.Font.GothamBold
    loadLabel.TextSize = 11
    loadLabel.Parent = loadTab
    
    local loadBtn = Instance.new("TextButton")
    loadBtn.Size = UDim2.new(0.8, 0, 0, 40)
    loadBtn.Position = UDim2.new(0.1, 0, 0.15, 0)
    loadBtn.BackgroundColor3 = Color3.fromRGB(200, 100, 50)
    loadBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    loadBtn.Text = "📦 Загрузить скрипт (TSUM ESP)"
    loadBtn.Font = Enum.Font.GothamBold
    loadBtn.TextSize = 12
    loadBtn.Parent = loadTab
    local lCorner = Instance.new("UICorner")
    lCorner.CornerRadius = UDim.new(0, 8)
    lCorner.Parent = loadBtn
    
    loadBtn.MouseButton1Click:Connect(function()
        if not activated then
            showNotify("❌ Активируй ключ!")
            return
        end
        showNotify("⏳ Загрузка скрипта...")
        pcall(function()
            loadstring(game:HttpGet("https://raw.githubusercontent.com/Bac0nHck/Scripts/refs/heads/main/TSUM_ESP.lua"))()
        end)
        showNotify("✅ Сторонний скрипт загружен!")
    end)
    
    -- ===== 3: FLY =====
    local flyTab = tabContents[3]
    local flyLabel = Instance.new("TextLabel")
    flyLabel.Size = UDim2.new(0.9, 0, 0, 25)
    flyLabel.Position = UDim2.new(0.05, 0, 0.02, 0)
    flyLabel.Text = "✈️ ПОЛЁТ И СТЕНЫ"
    flyLabel.TextColor3 = Color3.fromRGB(255, 200, 220)
    flyLabel.BackgroundTransparency = 1
    flyLabel.Font = Enum.Font.GothamBold
    flyLabel.TextSize = 12
    flyLabel.Parent = flyTab
    
    local flyToggle = Instance.new("TextButton")
    flyToggle.Size = UDim2.new(0.8, 0, 0, 35)
    flyToggle.Position = UDim2.new(0.1, 0, 0.15, 0)
    flyToggle.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
    flyToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
    flyToggle.Text = "✈️ ЛЕТАТЬ: ВЫКЛ"
    flyToggle.Font = Enum.Font.GothamBold
    flyToggle.TextSize = 13
    flyToggle.Parent = flyTab
    local fCorner = Instance.new("UICorner")
    fCorner.CornerRadius = UDim.new(0, 8)
    fCorner.Parent = flyToggle
    
    local flying = false
    local flyLoop = nil
    local flyBodyVel = nil
    
    flyToggle.MouseButton1Click:Connect(function()
        flying = not flying
        if flying then
            local char = LocalPlayer.Character
            if char then
                for _, v in pairs(char:GetDescendants()) do
                    if v:IsA("BasePart") then v.CanCollide = false end
                end
                local hum = char:FindFirstChild("Humanoid")
                local root = char:FindFirstChild("HumanoidRootPart")
                if hum and root then
                    hum.PlatformStand = true
                    flyBodyVel = Instance.new("BodyVelocity")
                    flyBodyVel.Parent = root
                    flyBodyVel.MaxForce = Vector3.new(10000, 10000, 10000)
                    
                    flyLoop = RunService.RenderStepped:Connect(function()
                        if not flying then return end
                        local char = LocalPlayer.Character
                        if not char then return end
                        local root = char:FindFirstChild("HumanoidRootPart")
                        local hum = char:FindFirstChild("Humanoid")
                        if not root or not hum then return end
                        
                        root.CFrame = CFrame.new(root.Position)
                        local moveDir = hum.MoveDirection * 30
                        local look = Camera.CFrame.LookVector
                        local up = Vector3.new(0, 0, 0)
                        if look.Y > 0.1 then up = Vector3.new(0, 25, 0) end
                        if look.Y < -0.1 then up = Vector3.new(0, -25, 0) end
                        flyBodyVel.Velocity = moveDir + up
                    end)
                end
            end
            flyToggle.Text = "✈️ ЛЕТАТЬ: ВКЛ"
            flyToggle.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
        else
            if flyLoop then flyLoop:Disconnect() end
            if flyBodyVel then flyBodyVel:Destroy() end
            
            local char = LocalPlayer.Character
            if char then
                local hum = char:FindFirstChild("Humanoid")
                if hum then hum.PlatformStand = false end
                for _, v in pairs(char:GetDescendants()) do
                    if v:IsA("BasePart") and v.Name ~= "HumanoidRootPart" then
                        v.CanCollide = true
                    end
                end
                local root = char:FindFirstChild("HumanoidRootPart")
                if root then root.CanCollide = true end
            end
            flyToggle.Text = "✈️ ЛЕТАТЬ: ВЫКЛ"
            flyToggle.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
        end
    end)
    
    local flyStatus = Instance.new("TextLabel")
    flyStatus.Size = UDim2.new(0.9, 0, 0, 22)
    flyStatus.Position = UDim2.new(0.05, 0, 0.45, 0)
    flyStatus.Text = "📊 Джойстик + Камера (вверх/вниз)"
    flyStatus.TextColor3 = Color3.fromRGB(220, 220, 230)
    flyStatus.BackgroundTransparency = 1
    flyStatus.Font = Enum.Font.Gotham
    flyStatus.TextSize = 12
    flyStatus.Parent = flyTab
    
    -- ===== 4: ПРОЗРАЧНЫЕ СТЕНЫ =====
    local wallTab = tabContents[4]
    local wallLabel = Instance.new("TextLabel")
    wallLabel.Size = UDim2.new(0.9, 0, 0, 25)
    wallLabel.Position = UDim2.new(0.05, 0, 0.02, 0)
    wallLabel.Text = "🧱 Прозрачные стены"
    wallLabel.TextColor3 = Color3.fromRGB(255, 200, 220)
    wallLabel.BackgroundTransparency = 1
    wallLabel.Font = Enum.Font.GothamBold
    wallLabel.TextSize = 12
    wallLabel.Parent = wallTab
    
    local wallToggle = Instance.new("TextButton")
    wallToggle.Size = UDim2.new(0.8, 0, 0, 35)
    wallToggle.Position = UDim2.new(0.1, 0, 0.15, 0)
    wallToggle.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
    wallToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
    wallToggle.Text = "🧱 Смотреть сквозь стены (ВЫКЛ)"
    wallToggle.Font = Enum.Font.GothamBold
    wallToggle.TextSize = 13
    wallToggle.Parent = wallTab
    local wCorner = Instance.new("UICorner")
    wCorner.CornerRadius = UDim.new(0, 8)
    wCorner.Parent = wallToggle
    
    local wallEnabled = false
    wallToggle.MouseButton1Click:Connect(function()
        wallEnabled = not wallEnabled
        for _, v in pairs(Workspace:GetDescendants()) do
            if v:IsA("BasePart") or v:IsA("MeshPart") then
                if v.Name ~= "Baseplate" and v.Name ~= "HumanoidRootPart" then
                    v.Transparency = wallEnabled and 0.85 or 0
                end
            end
        end
        if wallEnabled then
            wallToggle.Text = "🧱 Смотреть сквозь стены (ВКЛ)"
            wallToggle.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
        else
            wallToggle.Text = "🧱 Смотреть сквозь стены (ВЫКЛ)"
            wallToggle.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
        end
    end)
    
    -- ===== 5: СПИДХАК =====
    local speedTab = tabContents[5]
    local speedLabel = Instance.new("TextLabel")
    speedLabel.Size = UDim2.new(0.9, 0, 0, 25)
    speedLabel.Position = UDim2.new(0.05, 0, 0.02, 0)
    speedLabel.Text = "🚀 Спидхак"
    speedLabel.TextColor3 = Color3.fromRGB(255, 200, 220)
    speedLabel.BackgroundTransparency = 1
    speedLabel.Font = Enum.Font.GothamBold
    speedLabel.TextSize = 12
    speedLabel.Parent = speedTab
    
    local speedToggle = Instance.new("TextButton")
    speedToggle.Size = UDim2.new(0.8, 0, 0, 35)
    speedToggle.Position = UDim2.new(0.1, 0, 0.15, 0)
    speedToggle.BackgroundColor3 = Color3.fromRGB(0, 180, 80)
    speedToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
    speedToggle.Text = "🚀 Спидхак: ВЫКЛ"
    speedToggle.Font = Enum.Font.GothamBold
    speedToggle.TextSize = 13
    speedToggle.Parent = speedTab
    local sCorner = Instance.new("UICorner")
    sCorner.CornerRadius = UDim.new(0, 8)
    sCorner.Parent = speedToggle
    
    local speedEnabled = false
    local currentSpeed = 35
    speedToggle.MouseButton1Click:Connect(function()
        speedEnabled = not speedEnabled
        if speedEnabled then
            LocalPlayer.Character.Humanoid.WalkSpeed = currentSpeed
            speedToggle.Text = "🚀 Спидхак: ВКЛ"
            speedToggle.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
        else
            LocalPlayer.Character.Humanoid.WalkSpeed = 16
            speedToggle.Text = "🚀 Спидхак: ВЫКЛ"
            speedToggle.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
        end
    end)
    
    local speedSlider = Instance.new("TextLabel")
    speedSlider.Size = UDim2.new(0.9, 0, 0, 22)
    speedSlider.Position = UDim2.new(0.05, 0, 0.45, 0)
    speedSlider.Text = "⚡ Скорость: 35 (макс. 50)"
    speedSlider.TextColor3 = Color3.fromRGB(220, 220, 230)
    speedSlider.BackgroundTransparency = 1
    speedSlider.Font = Enum.Font.Gotham
    speedSlider.TextSize = 12
    speedSlider.Parent = speedTab
    
    local speedMinus = Instance.new("TextButton")
    speedMinus.Size = UDim2.new(0.3, 0, 0, 30)
    speedMinus.Position = UDim2.new(0.1, 0, 0.55, 0)
    speedMinus.BackgroundColor3 = Color3.fromRGB(200, 70, 70)
    speedMinus.TextColor3 = Color3.fromRGB(255, 255, 255)
    speedMinus.Text = "−"
    speedMinus.Font = Enum.Font.GothamBold
    speedMinus.TextSize = 18
    speedMinus.Parent = speedTab
    local mCorner = Instance.new("UICorner")
    mCorner.CornerRadius = UDim.new(0, 8)
    mCorner.Parent = speedMinus
    speedMinus.Activated:Connect(function()
        if currentSpeed > 16 then
            currentSpeed = currentSpeed - 1
            speedSlider.Text = "⚡ Скорость: " .. currentSpeed .. " (макс. 50)"
            if speedEnabled then LocalPlayer.Character.Humanoid.WalkSpeed = currentSpeed end
        end
    end)
    
    local speedPlus = Instance.new("TextButton")
    speedPlus.Size = UDim2.new(0.3, 0, 0, 30)
    speedPlus.Position = UDim2.new(0.6, 0, 0.55, 0)
    speedPlus.BackgroundColor3 = Color3.fromRGB(70, 200, 70)
    speedPlus.TextColor3 = Color3.fromRGB(255, 255, 255)
    speedPlus.Text = "+"
    speedPlus.Font = Enum.Font.GothamBold
    speedPlus.TextSize = 18
    speedPlus.Parent = speedTab
    local pCorner = Instance.new("UICorner")
    pCorner.CornerRadius = UDim.new(0, 8)
    pCorner.Parent = speedPlus
    speedPlus.Activated:Connect(function()
        if currentSpeed < 50 then
            currentSpeed = currentSpeed + 1
            speedSlider.Text = "⚡ Скорость: " .. currentSpeed .. " (макс. 50)"
            if speedEnabled then LocalPlayer.Character.Humanoid.WalkSpeed = currentSpeed end
        end
    end)
    
    local resetSpeedBtn = Instance.new("TextButton")
    resetSpeedBtn.Size = UDim2.new(0.5, 0, 0, 30)
    resetSpeedBtn.Position = UDim2.new(0.25, 0, 0.75, 0)
    resetSpeedBtn.BackgroundColor3 = Color3.fromRGB(200, 150, 50)
    resetSpeedBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    resetSpeedBtn.Text = "🔄 Сброс до 16"
    resetSpeedBtn.Font = Enum.Font.GothamBold
    resetSpeedBtn.TextSize = 12
    resetSpeedBtn.Parent = speedTab
    local rCorner = Instance.new("UICorner")
    rCorner.CornerRadius = UDim.new(0, 8)
    rCorner.Parent = resetSpeedBtn
    resetSpeedBtn.Activated:Connect(function()
        currentSpeed = 16
        speedSlider.Text = "⚡ Скорость: 16 (макс. 50)"
        if speedEnabled then LocalPlayer.Character.Humanoid.WalkSpeed = 16 end
    end)
    
    -- ===== 6: НАСТРОЙКИ =====
    local settingsTab = tabContents[6]
    
    local avatarBtn = Instance.new("ImageButton")
    avatarBtn.Size = UDim2.new(0, 80, 0, 80)
    avatarBtn.Position = UDim2.new(0.5, -40, 0.02, 0)
    avatarBtn.BackgroundColor3 = Color3.fromRGB(30, 20, 50)
    avatarBtn.Parent = settingsTab
    local avCorner = Instance.new("UICorner")
    avCorner.CornerRadius = UDim.new(0, 12)
    avCorner.Parent = avatarBtn
    
    task.spawn(function()
        local userId = LocalPlayer.UserId
        local content, isReady = Players:GetUserThumbnailAsync(userId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420)
        if isReady then
            avatarBtn.Image = content
        end
    end)
    
    local nameLabel = Instance.new("TextLabel")
    nameLabel.Size = UDim2.new(0.9, 0, 0, 22)
    nameLabel.Position = UDim2.new(0.05, 0, 0.30, 0)
    nameLabel.Text = "👤 Имя: " .. LocalPlayer.Name
    nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Font = Enum.Font.Gotham
    nameLabel.TextSize = 12
    nameLabel.TextXAlignment = Enum.TextXAlignment.Left
    nameLabel.Parent = settingsTab
    
    local balanceLabel = Instance.new("TextLabel")
    balanceLabel.Size = UDim2.new(0.9, 0, 0, 22)
    balanceLabel.Position = UDim2.new(0.05, 0, 0.45, 0)
    balanceLabel.Text = "💰 Баланс: Загрузка..."
    balanceLabel.TextColor3 = Color3.fromRGB(255, 215, 0)
    balanceLabel.BackgroundTransparency = 1
    balanceLabel.Font = Enum.Font.Gotham
    balanceLabel.TextSize = 12
    balanceLabel.TextXAlignment = Enum.TextXAlignment.Left
    balanceLabel.Parent = settingsTab
    
    task.spawn(function()
        local leaderstats = LocalPlayer:FindFirstChild("leaderstats")
        if leaderstats then
            local cash = leaderstats:FindFirstChild("Cash") or leaderstats:FindFirstChild("Money") or leaderstats:FindFirstChild("Coins")
            if cash then
                balanceLabel.Text = "💰 Баланс: " .. cash.Value .. " ₽"
            end
        end
    end)
    
    local resetBtn = Instance.new("TextButton")
    resetBtn.Size = UDim2.new(0.5, 0, 0, 30)
    resetBtn.Position = UDim2.new(0.25, 0, 0.75, 0)
    resetBtn.BackgroundColor3 = Color3.fromRGB(200, 70, 70)
    resetBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    resetBtn.Text = "🔄 Сброс настроек"
    resetBtn.Font = Enum.Font.GothamBold
    resetBtn.TextSize = 12
    resetBtn.Parent = settingsTab
    local rCorner = Instance.new("UICorner")
    rCorner.CornerRadius = UDim.new(0, 8)
    rCorner.Parent = resetBtn
    resetBtn.Activated:Connect(function()
        showNotify("🔄 Настройки сброшены!")
    end)
    
    -- Telegram
    local tgLabel = Instance.new("TextLabel")
    tgLabel.Size = UDim2.new(0.9, 0, 0, 22)
    tgLabel.Position = UDim2.new(0.05, 0, 0.75, 0)
    tgLabel.Text = "📱 Telegram: @scriptWJ_pro_v2"
    tgLabel.TextColor3 = Color3.fromRGB(100, 200, 255)
    tgLabel.BackgroundTransparency = 1
    tgLabel.Font = Enum.Font.Gotham
    tgLabel.TextSize = 12
    tgLabel.TextXAlignment = Enum.TextXAlignment.Left
    tgLabel.Parent = settingsTab
    
    local tgBtn = Instance.new("TextButton")
    tgBtn.Size = UDim2.new(0.6, 0, 0, 28)
    tgBtn.Position = UDim2.new(0.2, 0, 0.65, 0)
    tgBtn.BackgroundColor3 = Color3.fromRGB(30, 80, 200)
    tgBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    tgBtn.Text = "📱 Перейти в Telegram"
    tgBtn.Font = Enum.Font.GothamBold
    tgBtn.TextSize = 12
    tgBtn.Parent = settingsTab
    local tgCorner = Instance.new("UICorner")
    tgCorner.CornerRadius = UDim.new(0, 8)
    tgCorner.Parent = tgBtn
    tgBtn.MouseButton1Click:Connect(function()
        pcall(function()
            local openUrl = syn and syn.request or request or http_request
            if openUrl then
                openUrl({Url = "https://t.me/scriptWJ_pro_v2", Method = "GET"})
            else
                setclipboard("https://t.me/scriptWJ_pro_v2")
                showNotify("📱 Ссылка скопирована! Перейди в Telegram и вставь.")
            end
        end)
    end)
    
    task.spawn(function()
        while not activated do task.wait(1) end
        task.wait(2)
        startTourGuide()
    end)
end

-- ============================================
-- АДМИН-ПАНЕЛЬ
-- ============================================

local function showAdminPanel()
    local gui = Instance.new("ScreenGui")
    gui.Name = "AdminPanel"
    gui.Parent = LocalPlayer.PlayerGui
    gui.ResetOnSpawn = false
    
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 420, 0, 480)
    frame.Position = UDim2.new(0.5, -210, 0.5, -240)
    frame.BackgroundColor3 = Color3.fromRGB(18, 12, 32)
    frame.BackgroundTransparency = 0.05
    frame.BorderSizePixel = 2
    frame.BorderColor3 = Color3.fromRGB(255, 100, 200)
    frame.Active = true
    frame.Parent = gui
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 14)
    corner.Parent = frame
    
    local drag = false
    local startPos, startMouse
    frame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            drag = true
            startPos = frame.Position
            startMouse = input.Position
        end
    end)
    frame.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            drag = false
        end
    end)
    frame.InputChanged:Connect(function(input)
        if drag and input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = input.Position - startMouse
            frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    
    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 32)
    title.Text = "⚙️ Админ-панель"
    title.TextColor3 = Color3.fromRGB(255, 150, 200)
    title.BackgroundTransparency = 1
    title.Font = Enum.Font.GothamBold
    title.TextSize = 16
    title.Parent = frame
    
    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.new(0, 28, 0, 28)
    closeBtn.Position = UDim2.new(0.92, 0, 0.02, 0)
    closeBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
    closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    closeBtn.Text = "✕"
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.TextSize = 14
    closeBtn.Parent = title
    local cCorner = Instance.new("UICorner")
    cCorner.CornerRadius = UDim.new(0, 6)
    cCorner.Parent = closeBtn
    closeBtn.Activated:Connect(function() gui:Destroy() end)
    
    local tabs = {"🔑 Генератор", "📋 Сессии"}
    local tabBtns = {}
    local tabContents = {}
    
    for i = 1, 2 do
        local tab = Instance.new("TextButton")
        tab.Size = UDim2.new(0.5, -2, 0, 30)
        tab.Position = UDim2.new(0.5*(i-1), 1, 0.08, 0)
        tab.BackgroundColor3 = i == 1 and Color3.fromRGB(255, 80, 150) or Color3.fromRGB(30, 20, 50)
        tab.TextColor3 = Color3.fromRGB(255, 255, 255)
        tab.Text = tabs[i]
        tab.Font = Enum.Font.GothamBold
        tab.TextSize = 12
        tab.Parent = frame
        local tc = Instance.new("UICorner")
        tc.CornerRadius = UDim.new(0, 6)
        tc.Parent = tab
        tabBtns[i] = tab
        
        local tabContent = Instance.new("Frame")
        tabContent.Size = UDim2.new(0.95, 0, 0.82, 0)
        tabContent.Position = UDim2.new(0.025, 0, 0.15, 0)
        tabContent.BackgroundTransparency = 1
        tabContent.Visible = i == 1
        tabContent.Parent = frame
        tabContents[i] = tabContent
        
        tab.MouseButton1Click:Connect(function()
            for j = 1, 2 do
                tabContents[j].Visible = false
                tabBtns[j].BackgroundColor3 = Color3.fromRGB(30, 20, 50)
            end
            tabContents[i].Visible = true
            tab.BackgroundColor3 = Color3.fromRGB(255, 80, 150)
        end)
    end
    
    -- ГЕНЕРАТОР
    local genTab = tabContents[1]
    local selectedUnit = "1 день"
    
    local unitLabel = Instance.new("TextLabel")
    unitLabel.Size = UDim2.new(0.9, 0, 0, 20)
    unitLabel.Position = UDim2.new(0.05, 0, 0.02, 0)
    unitLabel.Text = "📋 Тарифы:"
    unitLabel.TextColor3 = Color3.fromRGB(255, 200, 220)
    unitLabel.BackgroundTransparency = 1
    unitLabel.Font = Enum.Font.GothamBold
    unitLabel.TextSize = 12
    unitLabel.Parent = genTab
    
    local units = {"1 день", "1 неделя", "1 месяц", "Навсегда"}
    local unitBtns = {}
    for i, u in ipairs(units) do
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0.45, 0, 0, 22)
        btn.Position = UDim2.new(0.03 + 0.5*((i-1)%2), 0, 0.07 + 0.07*math.floor((i-1)/2), 0)
        btn.BackgroundColor3 = i == 1 and Color3.fromRGB(255, 80, 150) or Color3.fromRGB(30, 20, 50)
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        btn.Text = u
        btn.Font = Enum.Font.Gotham
        btn.TextSize = 10
        btn.Parent = genTab
        local bCorner = Instance.new("UICorner")
        bCorner.CornerRadius = UDim.new(0, 6)
        bCorner.Parent = btn
        unitBtns[i] = btn
        btn.MouseButton1Click:Connect(function()
            for j = 1, 4 do
                unitBtns[j].BackgroundColor3 = Color3.fromRGB(30, 20, 50)
            end
            btn.BackgroundColor3 = Color3.fromRGB(255, 80, 150)
            selectedUnit = u
        end)
    end
    
    local generateBtn = Instance.new("TextButton")
    generateBtn.Size = UDim2.new(0.8, 0, 0, 35)
    generateBtn.Position = UDim2.new(0.1, 0, 0.50, 0)
    generateBtn.BackgroundColor3 = Color3.fromRGB(100, 200, 100)
    generateBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    generateBtn.Text = "🔑 Сгенерировать ключ"
    generateBtn.Font = Enum.Font.GothamBold
    generateBtn.TextSize = 14
    generateBtn.Parent = genTab
    local gCorner = Instance.new("UICorner")
    gCorner.CornerRadius = UDim.new(0, 8)
    gCorner.Parent = generateBtn
    
    generateBtn.Activated:Connect(function()
        local seconds = 0
        local unitName = ""
        if selectedUnit == "Навсегда" then
            seconds = -1
            unitName = "Навсегда"
        elseif selectedUnit == "1 день" then
            seconds = 86400
            unitName = "1 день"
        elseif selectedUnit == "1 неделя" then
            seconds = 604800
            unitName = "1 неделя"
        elseif selectedUnit == "1 месяц" then
            seconds = 2592000
            unitName = "1 месяц"
        end
        
        local newKey = createKey(seconds)
        if newKey then
            showNotify("🔑 Ключ скопирован: " .. newKey .. " (" .. unitName .. ")")
        end
    end)
    
    -- СЕССИИ
    local sessionsTab = tabContents[2]
    local sessionsLabel = Instance.new("TextLabel")
    sessionsLabel.Size = UDim2.new(0.9, 0, 0, 22)
    sessionsLabel.Position = UDim2.new(0.05, 0, 0.02, 0)
    sessionsLabel.Text = "📋 Активные сессии:"
    sessionsLabel.TextColor3 = Color3.fromRGB(255, 200, 220)
    sessionsLabel.BackgroundTransparency = 1
    sessionsLabel.Font = Enum.Font.GothamBold
    sessionsLabel.TextSize = 12
    sessionsLabel.Parent = sessionsTab
    
    local sessionsScroll = Instance.new("ScrollingFrame")
    sessionsScroll.Size = UDim2.new(0.9, 0, 0.78, 0)
    sessionsScroll.Position = UDim2.new(0.05, 0, 0.08, 0)
    sessionsScroll.BackgroundColor3 = Color3.fromRGB(10, 10, 20)
    sessionsScroll.BackgroundTransparency = 0.5
    sessionsScroll.BorderSizePixel = 0
    sessionsScroll.ScrollBarThickness = 4
    sessionsScroll.Parent = sessionsTab
    local sCorner = Instance.new("UICorner")
    sCorner.CornerRadius = UDim.new(0, 6)
    sCorner.Parent = sessionsScroll
    
    local function updateSessionsList()
        for _, child in ipairs(sessionsScroll:GetChildren()) do
            if child:IsA("TextButton") or child:IsA("TextLabel") then child:Destroy() end
        end
        
        local y = 0
        local count = 0
        for key, data in pairs(KeysDB) do
            if data.used and data.used_by then
                count = count + 1
                local card = Instance.new("Frame")
                card.Size = UDim2.new(1, 0, 0, 45)
                card.Position = UDim2.new(0, 0, 0, y)
                card.BackgroundColor3 = Color3.fromRGB(25, 20, 45)
                card.BackgroundTransparency = 0.3
                card.BorderSizePixel = 2
                card.BorderColor3 = Color3.fromRGB(100, 200, 100)
                card.Parent = sessionsScroll
                local cardCorner = Instance.new("UICorner")
                cardCorner.CornerRadius = UDim.new(0, 8)
                cardCorner.Parent = card
                
                local nameLabel = Instance.new("TextLabel")
                nameLabel.Size = UDim2.new(0.8, 0, 0, 18)
                nameLabel.Position = UDim2.new(0.05, 0, 0.05, 0)
                nameLabel.BackgroundTransparency = 1
                nameLabel.Font = Enum.Font.GothamBold
                nameLabel.TextSize = 12
                nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                nameLabel.Text = "👤 " .. data.used_by
                nameLabel.TextXAlignment = Enum.TextXAlignment.Left
                nameLabel.Parent = card
                
                local keyLabel = Instance.new("TextLabel")
                keyLabel.Size = UDim2.new(0.8, 0, 0, 16)
                keyLabel.Position = UDim2.new(0.05, 0, 0.30, 0)
                keyLabel.BackgroundTransparency = 1
                keyLabel.Font = Enum.Font.Gotham
                keyLabel.TextSize = 10
                keyLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
                keyLabel.Text = "🔑 " .. key
                keyLabel.TextXAlignment = Enum.TextXAlignment.Left
                keyLabel.Parent = card
                
                y = y + 50
            end
        end
        
        if count == 0 then
            local emptyLabel = Instance.new("TextLabel")
            emptyLabel.Size = UDim2.new(1, 0, 0, 30)
            emptyLabel.Position = UDim2.new(0, 0, 0, 0)
            emptyLabel.BackgroundTransparency = 1
            emptyLabel.Font = Enum.Font.Gotham
            emptyLabel.TextSize = 14
            emptyLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
            emptyLabel.Text = "Нет активных сессий"
            emptyLabel.Parent = sessionsScroll
            y = y + 30
        end
        
        sessionsScroll.CanvasSize = UDim2.new(0, 0, 0, y + 10)
    end
    
    updateSessionsList()
end

-- ============================================
-- ГИД ПО ЦУМУ (VIO ESP)
-- ============================================

local function walkAndFly()
    local character = LocalPlayer.Character
    if not character then return end
    local rootPart = character:FindFirstChild("HumanoidRootPart")
    local humanoid = character:FindFirstChild("Humanoid")
    if not rootPart or not humanoid then return end

    local waypoints = {
        Vector3.new(5, 6, -30), Vector3.new(-20, 6, -20), Vector3.new(25, 6, -15),
        Vector3.new(-30, 6, 0), Vector3.new(30, 6, 5), Vector3.new(-10, 6, 20),
        Vector3.new(15, 6, 25), Vector3.new(0, 6, 0)
    }

    local entrancePos = Vector3.new(0, 6, -30)
    
    if rootPart.Position.Y < 0 then
        humanoid.WalkSpeed = 18
        local firstStep = Vector3.new(5, -2, 30)
        local dir = (firstStep - rootPart.Position).Unit
        while (rootPart.Position - firstStep).Magnitude > 2 do
            rootPart.Velocity = dir * 18
            task.wait(0.05)
        end
        rootPart.Velocity = Vector3.new(0, 0, 0)
        rootPart.CFrame = CFrame.new(firstStep)
    end
    
    humanoid.WalkSpeed = 20
    local dir = (entrancePos - rootPart.Position).Unit
    while (rootPart.Position - entrancePos).Magnitude > 2 do
        rootPart.Velocity = dir * 20
        task.wait(0.05)
    end
    rootPart.Velocity = Vector3.new(0, 0, 0)
    rootPart.CFrame = CFrame.new(entrancePos)
    task.wait(0.3)
    
    humanoid.PlatformStand = true
    for _, p in pairs(character:GetDescendants()) do
        if p:IsA("BasePart") then p.CanCollide = false end
    end

    local bodyVel = Instance.new("BodyVelocity")
    bodyVel.Parent = rootPart
    bodyVel.MaxForce = Vector3.new(10000, 10000, 10000)
    
    local startTime = os.time()
    local idx = 1
    
    while os.time() - startTime < 9 do
        local target = waypoints[idx] or waypoints[1]
        local dist = (rootPart.Position - target).Magnitude
        local dir = (target - rootPart.Position).Unit
        bodyVel.Velocity = dir * 190 
        if dist < 3 then idx = idx + 1 end
        task.wait(0.05)
    end
    
    bodyVel:Destroy()
    
    rootPart.Velocity = Vector3.new(0, 0, 0)
    rootPart.CFrame = CFrame.new(waypoints[#waypoints])
    task.wait(0.1)
    
    humanoid.PlatformStand = false
    rootPart.Velocity = Vector3.new(0, -5, 0)
    task.wait(0.2)
    
    for _, p in pairs(character:GetDescendants()) do
        if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then p.CanCollide = true end
    end
    rootPart.CanCollide = true
    humanoid.WalkSpeed = 16
end

local function highlightItemsAfterTour()
    for _, v in pairs(workspace:GetDescendants()) do
        local oldH = v:FindFirstChild("LegendHighlight")
        if oldH then oldH:Destroy() end
    end

    local colors = {
        Color3.fromRGB(255, 0, 0), Color3.fromRGB(0, 255, 0),
        Color3.fromRGB(0, 0, 255), Color3.fromRGB(255, 255, 0),
        Color3.fromRGB(255, 0, 255), Color3.fromRGB(0, 255, 255)
    }
    
    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("Tool") or (v:IsA("BasePart") and string.find(v.Name:lower(), "chest")) then
            local price = 0
            if v:FindFirstChild("Value") and v.Value:IsA("IntValue") then 
                price = v.Value.Value
            elseif v:FindFirstChild("Price") and v.Price:IsA("IntValue") then 
                price = v.Price.Value 
            end
            
            if price >= 50000 then
                local highlight = Instance.new("Highlight")
                highlight.Name = "LegendHighlight"
                highlight.Parent = v
                highlight.FillColor = colors[math.random(1, #colors)]
                highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                highlight.FillTransparency = 0.3
                highlight.OutlineTransparency = 0
            end
        end
    end
end

local function startTourGuide()
    local gui = LocalPlayer.PlayerGui
    local timerText = nil
    for _, v in ipairs(gui:GetDescendants()) do
        if v:IsA("TextLabel") and v.Text and string.find(v.Text, "Пополнить запасы:") then
            timerText = v
            break
        end
    end
    
    if not timerText then
        showNotify("⚠️ Таймер не найден в интерфейсе")
        return
    end
    
    task.spawn(function()
        while true do
            local text = timerText.Text
            local timeStr = string.match(text, "(%d+:%d+)")
            
            if timeStr then
                local parts = string.split(timeStr, ":")
                local totalSeconds = (tonumber(parts[1]) * 60) + tonumber(parts[2])
                
                if totalSeconds <= 12 and totalSeconds >= 8 then
                    showNotify("🚀 " .. totalSeconds .. " сек! Запускаю облёт...")
                    walkAndFly()
                    showNotify("🔍 Облёт завершён! Включаю подсветку!")
                    highlightItemsAfterTour()
                    task.wait(5)
                end
            end
            task.wait(1)
        end
    end)
end

-- ============================================
-- ЗАГРУЗКА 0→100%
-- ============================================

local function showLoadingScreen()
    local gui = Instance.new("ScreenGui")
    gui.Name = "LoadingScreen"
    gui.Parent = LocalPlayer.PlayerGui
    gui.ResetOnSpawn = false
    
    local bg = Instance.new("Frame")
    bg.Size = UDim2.new(1, 0, 1, 0)
    bg.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    bg.BackgroundTransparency = 0
    bg.Parent = gui
    
    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 60)
    title.Position = UDim2.new(0, 0, 0.1, 0)
    title.Text = "🌸 " .. PROJECT_NAME
    title.TextColor3 = Color3.fromRGB(255, 150, 200)
    title.BackgroundTransparency = 1
    title.Font = Enum.Font.GothamBold
    title.TextSize = 40
    title.Parent = bg
    
    local statusText = Instance.new("TextLabel")
    statusText.Size = UDim2.new(0.8, 0, 0, 30)
    statusText.Position = UDim2.new(0.1, 0, 0.35, 0)
    statusText.Text = "Загрузка ресурсов..."
    statusText.TextColor3 = Color3.fromRGB(255, 255, 255)
    statusText.BackgroundTransparency = 1
    statusText.Font = Enum.Font.GothamBold
    statusText.TextSize = 18
    statusText.Parent = bg
    
    local progressBar = Instance.new("Frame")
    progressBar.Size = UDim2.new(0.6, 0, 0, 8)
    progressBar.Position = UDim2.new(0.2, 0, 0.45, 0)
    progressBar.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
    progressBar.BorderSizePixel = 0
    progressBar.Parent = bg
    
    local progressBg = Instance.new("UICorner")
    progressBg.CornerRadius = UDim.new(0, 4)
    progressBg.Parent = progressBar
    
    local progressFill = Instance.new("Frame")
    progressFill.Size = UDim2.new(0, 0, 1, 0)
    progressFill.BackgroundColor3 = Color3.fromRGB(255, 100, 200)
    progressFill.BorderSizePixel = 0
    progressFill.Parent = progressBar
    
    local progressCorner = Instance.new("UICorner")
    progressCorner.CornerRadius = UDim.new(0, 4)
    progressCorner.Parent = progressFill
    
    local progressLabel = Instance.new("TextLabel")
    progressLabel.Size = UDim2.new(0.2, 0, 0, 20)
    progressLabel.Position = UDim2.new(0.4, 0, 0.50, 0)
    progressLabel.Text = "0%"
    progressLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    progressLabel.BackgroundTransparency = 1
    progressLabel.Font = Enum.Font.GothamBold
    progressLabel.TextSize = 14
    progressLabel.Parent = bg
    
    local loadingTexts = {
        "Загрузка ресурсов...",
        "Исправление багов...",
        "Загрузка модулей...",
        "Добавление инвентаря...",
        "Завершение настройки..."
    }
    
    for i = 1, 100 do
        local progress = i / 100
        progressFill.Size = UDim2.new(progress, 0, 1, 0)
        progressLabel.Text = tostring(i) .. "%"
        
        if i % 20 == 0 then
            local index = math.floor(i / 20)
            statusText.Text = loadingTexts[math.min(index, #loadingTexts)] or "Загрузка..."
        end
        
        if i == 99 then
            statusText.Text = "Почти готово..."
            task.wait(2)
        end
        
        task.wait(0.02)
    end
    
    task.wait(0.5)
    gui:Destroy()
    createMainUI()
    showNotify("✅ Меню загружено!")
end

-- ============================================
-- АКТИВАЦИЯ
-- ============================================

local function showActivation()
    local gui = Instance.new("ScreenGui")
    gui.Name = "Activation"
    gui.Parent = LocalPlayer.PlayerGui
    gui.ResetOnSpawn = false
    
    local bg = Instance.new("Frame")
    bg.Size = UDim2.new(1, 0, 1, 0)
    bg.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    bg.BackgroundTransparency = 0
    bg.Parent = gui
    
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 340, 0, 170)
    frame.Position = UDim2.new(0.5, -170, 0.5, -85)
    frame.BackgroundColor3 = Color3.fromRGB(18, 12, 32)
    frame.BorderSizePixel = 2
    frame.BorderColor3 = Color3.fromRGB(255, 100, 150)
    frame.Parent = gui
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 14)
    corner.Parent = frame
    
    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 35)
    title.Text = "🌸 Введите ключ"
    title.TextColor3 = Color3.fromRGB(255, 150, 200)
    title.BackgroundTransparency = 1
    title.Font = Enum.Font.GothamBold
    title.TextSize = 18
    title.Parent = frame
    
    local box = Instance.new("TextBox")
    box.Size = UDim2.new(0.8, 0, 0, 35)
    box.Position = UDim2.new(0.1, 0, 0.28, 0)
    box.BackgroundColor3 = Color3.fromRGB(30, 20, 50)
    box.TextColor3 = Color3.fromRGB(255, 255, 255)
    box.PlaceholderText = "Введите ключ"
    box.PlaceholderColor3 = Color3.fromRGB(200, 180, 200)
    box.Font = Enum.Font.Gotham
    box.TextSize = 15
    box.Text = ""
    box.Parent = frame
    local bCorner = Instance.new("UICorner")
    bCorner.CornerRadius = UDim.new(0, 8)
    bCorner.Parent = box
    
    local enter = Instance.new("TextButton")
    enter.Size = UDim2.new(0.3, 0, 0, 35)
    enter.Position = UDim2.new(0.35, 0, 0.62, 0)
    enter.BackgroundColor3 = Color3.fromRGB(30, 80, 200)
    enter.TextColor3 = Color3.fromRGB(255, 255, 255)
    enter.Text = "Войти"
    enter.Font = Enum.Font.GothamBold
    enter.TextSize = 15
    enter.Parent = frame
    local ec = Instance.new("UICorner")
    ec.CornerRadius = UDim.new(0, 8)
    ec.Parent = enter
    
    local status = Instance.new("TextLabel")
    status.Size = UDim2.new(0.9, 0, 0, 20)
    status.Position = UDim2.new(0.05, 0, 0.82, 0)
    status.Text = "⏳ Введите код"
    status.TextColor3 = Color3.fromRGB(200, 180, 200)
    status.BackgroundTransparency = 1
    status.Font = Enum.Font.Gotham
    status.TextSize = 12
    status.Parent = frame
    
    enter.MouseButton1Click:Connect(function()
        local key = box.Text
        local success, result = checkKey(key)
        if success then
            activated = true
            status.Text = "✅ Мы успешно ввели код!"
            status.TextColor3 = Color3.fromRGB(100, 255, 100)
            task.wait(0.3)
            gui:Destroy()
            showLoadingScreen()
        else
            status.Text = result
            status.TextColor3 = Color3.fromRGB(255, 100, 100)
        end
    end)
end

-- ============================================
-- ПРИВЕТСТВИЕ
-- ============================================

local function showWelcome()
    local gui = Instance.new("ScreenGui")
    gui.Name = "Welcome"
    gui.Parent = LocalPlayer.PlayerGui
    gui.ResetOnSpawn = false
    
    local bg = Instance.new("Frame")
    bg.Size = UDim2.new(1, 0, 1, 0)
    bg.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    bg.BackgroundTransparency = 0
    bg.Parent = gui
    
    local hello = Instance.new("TextLabel")
    hello.Size = UDim2.new(1, 0, 0, 80)
    hello.Position = UDim2.new(0, 0, 0.2, 0)
    hello.Text = "🌸 Привет!"
    hello.TextColor3 = Color3.fromRGB(255, 200, 220)
    hello.BackgroundTransparency = 1
    hello.Font = Enum.Font.GothamBold
    hello.TextSize = 55
    hello.Parent = bg
    hello.TextTransparency = 1
    
    local t1 = TweenService:Create(hello, TweenInfo.new(1), {TextTransparency = 0})
    t1:Play()
    task.wait(1.5)
    local t2 = TweenService:Create(hello, TweenInfo.new(1), {TextTransparency = 1})
    t2:Play()
    task.wait(0.3)
    
    local info = Instance.new("TextLabel")
    info.Size = UDim2.new(0.9, 0, 0, 120)
    info.Position = UDim2.new(0.05, 0, 0.12, 0)
    info.Text = "Всем привет!\nЯ начинающий скриптер.\nСпасибо, что вы меня\nподдерживаете!"
    info.TextColor3 = Color3.fromRGB(230, 220, 240)
    info.BackgroundTransparency = 1
    info.Font = Enum.Font.Gotham
    info.TextSize = 24
    info.TextXAlignment = Enum.TextXAlignment.Center
    info.TextYAlignment = Enum.TextYAlignment.Top
    info.Parent = bg
    info.TextTransparency = 1
    
    local t3 = TweenService:Create(info, TweenInfo.new(0.8), {TextTransparency = 0})
    t3:Play()
    task.wait(1.5)
    
    local thanks = Instance.new("TextLabel")
    thanks.Size = UDim2.new(0.9, 0, 0, 50)
    thanks.Position = UDim2.new(0.05, 0, 0.48, 0)
    thanks.Text = "🌸 Спасибо за поддержку!"
    thanks.TextColor3 = Color3.fromRGB(255, 200, 100)
    thanks.BackgroundTransparency = 1
    thanks.Font = Enum.Font.GothamBold
    thanks.TextSize = 28
    thanks.TextXAlignment = Enum.TextXAlignment.Center
    thanks.Parent = bg
    thanks.TextTransparency = 1
    
    local t4 = TweenService:Create(thanks, TweenInfo.new(0.8), {TextTransparency = 0})
    t4:Play()
    task.wait(0.5)
    
    local actBtn = Instance.new("TextButton")
    actBtn.Size = UDim2.new(0.35, 0, 0, 45)
    actBtn.Position = UDim2.new(0.325, 0, 0.72, 0)
    actBtn.Text = "➡️ Активация"
    actBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    actBtn.BackgroundColor3 = Color3.fromRGB(30, 80, 200)
    actBtn.Font = Enum.Font.GothamBold
    actBtn.TextSize = 16
    actBtn.Parent = bg
    local ac = Instance.new("UICorner")
    ac.CornerRadius = UDim.new(0, 12)
    ac.Parent = actBtn
    
    actBtn.MouseButton1Click:Connect(function()
        gui:Destroy()
        showActivation()
    end)
end

-- ============================================
-- ЗАПУСК
-- ============================================

showWelcome()
