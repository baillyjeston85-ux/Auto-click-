
-- AUTO CLICKER MOBILE
-- À placer dans un LocalScript (StarterPlayerScripts)

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local enabled = false
local cps = 5
local running = true

local gui = Instance.new("ScreenGui")
gui.Name = "AutoClicker"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- Rond de ciblage
local circle = Instance.new("Frame")
circle.Size = UDim2.fromOffset(65, 65)
circle.Position = UDim2.new(0.5, -32, 0.5, -32)
circle.BackgroundColor3 = Color3.fromRGB(100, 50, 255)
circle.BackgroundTransparency = 0.65
circle.BorderSizePixel = 0
circle.Active = true
circle.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(1, 0)
corner.Parent = circle

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(160, 100, 255)
stroke.Thickness = 3
stroke.Parent = circle

-- Déplacement du rond
local dragging = false
local dragStart
local startPos

circle.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = circle.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging then
        if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = input.Position - dragStart
            circle.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
        end
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- Panneau
local panel = Instance.new("Frame")
panel.Size = UDim2.fromOffset(190, 160)
panel.Position = UDim2.new(0.5, 45, 0.5, -80)
panel.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
panel.BorderSizePixel = 0
panel.Parent = gui

Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 12)

local function label(text, y)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, -20, 0, 30)
    l.Position = UDim2.fromOffset(10, y)
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextColor3 = Color3.new(1,1,1)
    l.TextSize = 16
    l.Font = Enum.Font.GothamBold
    l.Parent = panel
    return l
end

label("AUTO CLICKER", 8)

-- Bouton ON/OFF
local toggle = Instance.new("TextButton")
toggle.Size = UDim2.new(1, -20, 0, 35)
toggle.Position = UDim2.fromOffset(10, 43)
toggle.BackgroundColor3 = Color3.fromRGB(180, 50, 65)
toggle.Text = "OFF"
toggle.TextColor3 = Color3.new(1,1,1)
toggle.Font = Enum.Font.GothamBold
toggle.TextSize = 16
toggle.Parent = panel

Instance.new("UICorner", toggle).CornerRadius = UDim.new(0, 8)

toggle.MouseButton1Click:Connect(function()
    enabled = not enabled
    toggle.Text = enabled and "ON" or "OFF"
    toggle.BackgroundColor3 = enabled
        and Color3.fromRGB(40, 180, 100)
        or Color3.fromRGB(180, 50, 65)
end)

-- Vitesse
local speedLabel = label("Vitesse : 5 CPS", 84)

local minus = Instance.new("TextButton")
minus.Size = UDim2.fromOffset(45, 30)
minus.Position = UDim2.fromOffset(10, 120)
minus.Text = "-"
minus.Parent = panel

local plus = Instance.new("TextButton")
plus.Size = UDim2.fromOffset(45, 30)
plus.Position = UDim2.fromOffset(135, 120)
plus.Text = "+"
plus.Parent = panel

local function updateSpeed()
    speedLabel.Text = "Vitesse : " .. cps .. " CPS"
end

minus.MouseButton1Click:Connect(function()
    cps = math.max(1, cps - 1)
    updateSpeed()
end)

plus.MouseButton1Click:Connect(function()
    cps = math.min(60, cps + 1)
    updateSpeed()
end)

-- Zone de clic personnalisable
local function getTargetPosition()
    return circle.AbsolutePosition + circle.AbsoluteSize / 2
end

-- Événement à connecter à la mécanique de clic
-- de ton propre jeu.
local lastClick = 0

RunService.Heartbeat:Connect(function()
    if enabled and not dragging then
        if os.clock() - lastClick >= 1 / cps then
            lastClick = os.clock()

            local position = getTargetPosition()
            gui:SetAttribute("ClickX", position.X)
            gui:SetAttribute("ClickY", position.Y)

            -- Ton système de clic doit utiliser cette position.
        end
    end
end)
