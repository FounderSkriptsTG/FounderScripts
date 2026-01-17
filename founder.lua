--[[
    FOUNDER SCRIPTS - NO-LAG GOLD TP EDITION
    Status: Optimized for Mobile (2026)
    Functions: Smooth TP, Anti-Lag, Gold Search, Stealth Mode
]]

local player = game.Players.LocalPlayer
local runService = game:GetService("RunService")
local task = task

-- Настройки
_G.GoldTP = false
_G.isFlying = false
_G.SavedPos = _G.SavedPos or nil

-- ИНТЕРФЕЙС FOUNDER (BLACK PREMIUM)
local sg = Instance.new("ScreenGui", player.PlayerGui)
sg.Name = "FounderNoLag"
sg.ResetOnSpawn = false

local main = Instance.new("Frame", sg)
main.Size = UDim2.new(0, 200, 0, 280)
main.Position = UDim2.new(0.5, -100, 0.2, 0)
main.BackgroundColor3 = Color3.fromRGB(5, 5, 5)
main.Active = true
main.Draggable = true
Instance.new("UIStroke", main).Color = Color3.fromRGB(255, 0, 0)
Instance.new("UICorner", main)

-- Кнопка F (Открыть/Закрыть)
local tgl = Instance.new("TextButton", sg)
tgl.Size = UDim2.new(0, 40, 0, 40)
tgl.Position = UDim2.new(0, 10, 0.5, -20)
tgl.Text = "F"
tgl.TextColor3 = Color3.new(1, 0, 0)
tgl.BackgroundColor3 = Color3.new(0, 0, 0)
Instance.new("UIStroke", tgl).Color = Color3.new(1, 0, 0)
Instance.new("UICorner", tgl)
tgl.MouseButton1Click:Connect(function() main.Visible = not main.Visible end)

local function createBtn(text, pos, color, var)
    local b = Instance.new("TextButton", main)
    b.Size = UDim2.new(0.9, 0, 0, 40)
    b.Position = pos
    b.Text = text
    b.BackgroundColor3 = color
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 11
    Instance.new("UICorner", b)
    
    b.MouseButton1Click:Connect(function()
        if var then
            _G[var] = not _G[var]
            b.BackgroundColor3 = _G[var] and Color3.fromRGB(150, 0, 0) or color
            -- Оптимизация лагов при включении
            runService:Set3dRenderingEnabled(not _G.GoldTP)
        end
    end)
    return b
end

-- КНОПКИ
createBtn("БЕЗ ЛАГОВ GOLD TP: OFF", UDim2.new(0.05, 0, 0.05, 0), Color3.fromRGB(30, 30, 0), "GoldTP")
createBtn("БЫСТРЫЙ ПОЛЕТ: OFF", UDim2.new(0.05, 0, 0.25, 0), Color3.fromRGB(30, 0, 0), "isFlying")
createBtn("SAVE POSITION", UDim2.new(0.05, 0, 0.5, 0), Color3.fromRGB(20, 20, 20)).MouseButton1Click:Connect(function()
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        _G.SavedPos = player.Character.HumanoidRootPart.CFrame
    end
end)
createBtn("TP TO SAVED", UDim2.new(0.05, 0, 0.75, 0), Color3.fromRGB(20, 20, 20)).MouseButton1Click:Connect(function()
    if player.Character and _G.SavedPos then player.Character.HumanoidRootPart.CFrame = _G.SavedPos end
end)

-- УМНЫЙ ЦИКЛ СБОРА (БЕЗ ЛАГОВ)
task.spawn(function()
    while true do
        task.wait(0.05) -- Оптимальная задержка для прогрузки
        if _G.GoldTP and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local root = player.Character.HumanoidRootPart
            local items = workspace:GetDescendants()
            
            for i = 1, #items do
                local obj = items[i]
                if _G.GoldTP and obj:IsA("BasePart") and (obj.Name:find("Gold") or obj.Name:find("Ingot")) then
                    -- Мягкий ТП (обходит лаг десериализации)
                    root.CFrame = obj.CFrame + Vector3.new(0, 1, 0)
                    
                    -- Сбор через Proximity (2026 Bypass)
                    local p = obj:FindFirstChildOfClass("ProximityPrompt")
                    if p then fireproximityprompt(p) end
                    
                    task.wait(0.02) -- Микро-пауза для стабильности FPS
                end
            end
        end
    end
end)

-- ПОЛЕТ И NOCLIP
runService.Heartbeat:Connect(function()
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return end

    if _G.isFlying and not _G.GoldTP then
        root.Velocity = Vector3.new(0, 0, 0)
        local look = workspace.CurrentCamera.CFrame.LookVector
        local dir = Vector3.new(look.X, 0, look.Z).Unit
        root.CFrame = root.CFrame + (dir * 3.5)
        root.CFrame = CFrame.new(root.Position.X, 60, root.Position.Z)
        root.CFrame = CFrame.lookAt(root.Position, root.Position + dir)
    end

    if _G.GoldTP or _G.isFlying then
        if char:FindFirstChild("Humanoid") then char.Humanoid.Health = 100 end
        for _, v in pairs(char:GetDescendants()) do
            if v:IsA("BasePart") then v.CanCollide = false end
        end
    end
end)
