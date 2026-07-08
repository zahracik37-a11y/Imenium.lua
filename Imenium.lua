-- Animal Hospital FULL FARM
local player = game.Players.LocalPlayer
local mouse = player:GetMouse()
local RunService = game:GetService("RunService")
local VirtualUser = game:GetService("VirtualUser")

-- Переменные
local farm = false
local esp = false

-- GUI
local screenGui = Instance.new("ScreenGui")
local frame = Instance.new("Frame")
local farmBtn = Instance.new("TextButton")
local espBtn = Instance.new("TextButton")

screenGui.Parent = player.PlayerGui
frame.Size = UDim2.new(0, 200, 0, 100)
frame.Position = UDim2.new(0.5, -100, 0.5, -50)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.BackgroundTransparency = 0.2
frame.Active = true
frame.Draggable = true
frame.Parent = screenGui

farmBtn.Size = UDim2.new(0, 180, 0, 30)
farmBtn.Position = UDim2.new(0, 10, 0, 10)
farmBtn.Text = "Фарм Вкл"
farmBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
farmBtn.Parent = frame

espBtn.Size = UDim2.new(0, 180, 0, 30)
espBtn.Position = UDim2.new(0, 10, 0, 50)
espBtn.Text = "ESP Вкл"
espBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 150)
espBtn.Parent = frame

-- Фарм
farmBtn.MouseButton1Click:Connect(function()
    farm = not farm
    farmBtn.Text = farm and "Фарм Выкл" or "Фарм Вкл"
    farmBtn.BackgroundColor3 = farm and Color3.fromRGB(150, 0, 0) or Color3.fromRGB(0, 150, 0)
end)

RunService.RenderStepped:Connect(function()
    if farm then
        -- Авто-лечение пациентов
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("Model") and v:FindFirstChild("Humanoid") then
                local humanoid = v.Humanoid
                if humanoid.Health < humanoid.MaxHealth then
                    game:GetService("ReplicatedStorage"):FindFirstChild("Heal"):FireServer(v)
                    wait(0.1)
                end
            end
        end
        -- Авто-уборка
        for _, v in pairs(workspace:GetDescendants()) do
            if v.Name == "Trash" or v.Name == "Dirt" then
                game:GetService("ReplicatedStorage").Clean:FireServer(v)
                wait(0.1)
            end
        end
    end
end)

-- ESP
espBtn.MouseButton1Click:Connect(function()
    esp = not esp
    espBtn.Text = esp and "ESP Выкл" or "ESP Вкл"
    espBtn.BackgroundColor3 = esp and Color3.fromRGB(150, 0, 0) or Color3.fromRGB(0, 0, 150)
    
    if esp then
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("Model") and v:FindFirstChild("HumanoidRootPart") then
                local highlight = Instance.new("Highlight")
                highlight.Parent = v
                highlight.Adornee = v
                highlight.FillColor = Color3.fromRGB(255, 0, 0)
                highlight.FillTransparency = 0.5
                highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
            end
        end
    else
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("Highlight") then
                v:Destroy()
            end
        end
    end
end)

-- Авто-клик (лечение вручную)
game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        local target = mouse.Target
        if target and target.Parent and target.Parent:FindFirstChild("Humanoid") then
            local humanoid = target.Parent.Humanoid
            if humanoid.Health < humanoid.MaxHealth then
                game:GetService("ReplicatedStorage"):FindFirstChild("Heal"):FireServer(target.Parent)
            end
        end
    end
end)

-- Бесконечная выносливость
player.CharacterAdded:Connect(function(char)
    wait(1)
    char:WaitForChild("Humanoid"):SetStateEnabled(Enum.HumanoidStateType.Climbing, false)
    char:WaitForChild("Humanoid"):SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
end)

print("Animal Hospital скрипт загружен! (by Ryzen)")
