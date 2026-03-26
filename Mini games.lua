-- [[ GUI & CANDY ESP SCRIPT ]] --

local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local ToggleBtn = Instance.new("TextButton")
local UIStroke = Instance.new("UIStroke")

-- Настройки интерфейса
ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.ResetOnSpawn = false

MainFrame.Name = "CandyMenu"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MainFrame.Position = UDim2.new(0.05, 0, 0.4, 0)
MainFrame.Size = UDim2.new(0, 180, 0, 100)
MainFrame.Active = true
MainFrame.Draggable = true -- Можно двигать мышкой

UIStroke.Parent = MainFrame
UIStroke.Thickness = 2
UIStroke.Color = Color3.fromRGB(255, 105, 180) -- Розовый контур

Title.Parent = MainFrame
Title.Size = UDim2.new(1, 0, 0.4, 0)
Title.Text = "Menu"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.GothamBold
Title.TextSize = 18

ToggleBtn.Parent = MainFrame
ToggleBtn.Position = UDim2.new(0.1, 0, 0.5, 0)
ToggleBtn.Size = UDim2.new(0.8, 0, 0.4, 0)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
ToggleBtn.Text = "Candy ESP: OFF"
ToggleBtn.TextColor3 = Color3.new(1, 1, 1)
ToggleBtn.Font = Enum.Font.Gotham
ToggleBtn.TextSize = 14

-- [[ ЛОГИКА СКРИПТА ]] --

local espEnabled = false
local connections = {}

local function clearESP()
    for _, obj in pairs(game.Workspace:GetDescendants()) do
        if obj:FindFirstChild("CandyHighlight") then
            obj.CandyHighlight:Destroy()
        end
    end
end

local function updateESP()
    if not espEnabled then return end
    
    for _, candy in pairs(game.Workspace:GetDescendants()) do
        if candy.Name == "Candy" then
            -- Ищем мину (признак: наличие скрипта, BoolValue или другого объекта внутри)
            local isMined = candy:FindFirstChildOfClass("BoolValue") or candy:FindFirstChildOfClass("Script")
            
            if isMined and not candy:FindFirstChild("CandyHighlight") then
                local hl = Instance.new("Highlight")
                hl.Name = "CandyHighlight"
                hl.FillColor = Color3.fromRGB(255, 0, 0) -- Красный = МИНА
                hl.OutlineColor = Color3.new(1, 1, 1)
                hl.FillTransparency = 0.3
                hl.Parent = candy
            end
        end
    end
end

-- Обработка кнопки
ToggleBtn.MouseButton1Click:Connect(function()
    espEnabled = not espEnabled
    
    if espEnabled then
        ToggleBtn.Text = "Candy ESP: ON"
        ToggleBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 0) -- Зеленый при включении
        updateESP()
        -- Следим за новыми конфетами
        table.insert(connections, game.Workspace.DescendantAdded:Connect(function()
            task.wait(0.2)
            updateESP()
        end))
    else
        ToggleBtn.Text = "Candy ESP: OFF"
        ToggleBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
        for _, c in pairs(connections) do c:Disconnect() end
        connections = {}
        clearESP()
    end
end)
