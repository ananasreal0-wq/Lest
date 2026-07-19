-- SETTINGS: Paste your image ID here, or leave as 0 for auto-avatar
local MY_SKIN_IMAGE_ID = "rbxassetid://0000000000" 

local UIS = game:GetService("UserInputService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

if MY_SKIN_IMAGE_ID == "rbxassetid://0000000000" then
    local userId = LocalPlayer.UserId
    MY_SKIN_IMAGE_ID = "rbxassetid://" .. tostring(userId)
end

-- Screen GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "Ananas1kGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game.CoreGui

-- Floating Icon
local OpenButton = Instance.new("ImageButton")
OpenButton.Size = UDim2.new(0, 55, 0, 55)
OpenButton.Position = UDim2.new(0, 15, 0, 15)
OpenButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
OpenButton.Image = MY_SKIN_IMAGE_ID
OpenButton.ScaleType = Enum.ScaleType.Crop
OpenButton.Active = true
OpenButton.Draggable = true
OpenButton.Parent = ScreenGui

local IconCorner = Instance.new("UICorner")
IconCorner.CornerRadius = UDim.new(0, 12)
IconCorner.Parent = OpenButton

-- Main Menu
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 320, 0, 420)
MainFrame.Position = UDim2.new(0.5, -160, 0.5, -210)
MainFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
MainFrame.BorderSizePixel = 0
MainFrame.Visible = false
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 16)
MainCorner.Parent = MainFrame

-- Menu Icon
local MenuIcon = Instance.new("ImageLabel")
MenuIcon.Size = UDim2.new(0, 60, 0, 60)
MenuIcon.Position = UDim2.new(0, 15, 0, 15)
MenuIcon.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MenuIcon.Image = MY_SKIN_IMAGE_ID
MenuIcon.ScaleType = Enum.ScaleType.Crop
local MenuIconCorner = Instance.new("UICorner")
MenuIconCorner.CornerRadius = UDim.new(0, 10)
MenuIconCorner.Parent = MenuIcon
MenuIcon.Parent = MainFrame

-- Title
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(0, 150, 0, 30)
Title.Position = UDim2.new(0, 85, 0, 20)
Title.Text = "ananas1k scriptss"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.BackgroundTransparency = 1
Title.TextSize = 20
Title.Font = Enum.Font.SourceSansBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = MainFrame

-- Buttons: Minimize & Close
local MinimizeBtn = Instance.new("TextButton")
MinimizeBtn.Size = UDim2.new(0, 30, 0, 30)
MinimizeBtn.Position = UDim2.new(1, -75, 0, 15)
MinimizeBtn.Text = "-"
MinimizeBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
MinimizeBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
MinimizeBtn.TextSize = 14
MinimizeBtn.Font = Enum.Font.SourceSansBold
local MinCorner = Instance.new("UICorner")
MinCorner.CornerRadius = UDim.new(0, 8)
MinCorner.Parent = MinimizeBtn
MinimizeBtn.Parent = MainFrame

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -40, 0, 15)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
CloseBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
CloseBtn.TextSize = 14
CloseBtn.Font = Enum.Font.SourceSansBold
local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 8)
CloseCorner.Parent = CloseBtn
CloseBtn.Parent = MainFrame

MinimizeBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
    OpenButton.Visible = true
end)

CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

OpenButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = true
    OpenButton.Visible = false
end)

-- State Variables
local WalkSpeedEnabled = false
local TargetSpeed = 16
local InfJumpEnabled = false
local FlyEnabled = false
local FlySpeed = 1
local EspEnabled = false
local EspColor = Color3.fromRGB(255, 255, 255)

-- UI Toggle Creator
local function createToggle(name, yPos, callback)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0, 140, 0, 40)
    label.Position = UDim2.new(0, 20, 0, yPos)
    label.Text = name
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextSize = 18
    label.Font = Enum.Font.SourceSans
    label.BackgroundTransparency = 1
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = MainFrame

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 80, 0, 35)
    btn.Position = UDim2.new(0, 220, 0, yPos + 2)
    btn.Text = "OFF"
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
    btn.TextSize = 16
    btn.Font = Enum.Font.SourceSansBold
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 8)
    btnCorner.Parent = btn
    btn.Parent = MainFrame

    local enabled = false
    btn.MouseButton1Click:Connect(function()
        enabled = not enabled
        btn.Text = enabled and "ON" or "OFF"
        btn.BackgroundColor3 = enabled and Color3.fromRGB(50, 200, 50) or Color3.fromRGB(200, 50, 50)
        callback(enabled)
    end)
end

-- WalkSpeed
createToggle("WalkSpeed", 95, function(val) WalkSpeedEnabled = val end)
local SpeedText = Instance.new("TextLabel")
SpeedText.Size = UDim2.new(0, 280, 0, 20)
SpeedText.Position = UDim2.new(0, 20, 0, 135)
SpeedText.Text = "WalkSpeed: 16"
SpeedText.TextColor3 = Color3.fromRGB(180, 180, 180)
SpeedText.BackgroundTransparency = 1
SpeedText.TextSize = 14
SpeedText.TextXAlignment = Enum.TextXAlignment.Left
SpeedText.Parent = MainFrame

local SliderBg = Instance.new("TextButton")
SliderBg.Size = UDim2.new(0, 280, 0, 8)
SliderBg.Position = UDim2.new(0, 20, 0, 160)
SliderBg.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
SliderBg.Text = ""
Instance.new("UICorner", SliderBg).CornerRadius = UDim.new(1, 0)
SliderBg.Parent = MainFrame

local SliderBtn = Instance.new("ImageButton")
SliderBtn.Size = UDim2.new(0, 18, 0, 18)
SliderBtn.Position = UDim2.new(0, 0, 0.5, -9)
SliderBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Instance.new("UICorner", SliderBtn).CornerRadius = UDim.new(1, 0)
SliderBtn.Parent = SliderBg

local function updateSpeed(input)
    local relX = math.clamp((input.Position.X - SliderBg.AbsolutePosition.X) / SliderBg.AbsoluteSize.X, 0, 1)
    SliderBtn.Position = UDim2.new(relX, -9, 0.5, -9)
    TargetSpeed = math.floor(16 + (relX * (50 - 16)))
    SpeedText.Text = "WalkSpeed: " .. tostring(TargetSpeed)
end

local dragSpeed = false
SliderBtn.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then dragSpeed = true end end)
UIS.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then dragSpeed = false end end)
UIS.InputChanged:Connect(function(i) if dragSpeed and (i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseMovement) then updateSpeed(i) end end)

RunService.Heartbeat:Connect(function()
    if WalkSpeedEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.WalkSpeed = TargetSpeed
    end
end)

-- InfJump
createToggle("Inf Jump", 185, function(val) InfJumpEnabled = val end)
UIS.JumpRequest:Connect(function()
    if InfJumpEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
        LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

-- Fly
createToggle("Fly Mode", 235, function(val) FlyEnabled = val end)
local FlyText = Instance.new("TextLabel")
FlyText.Size = UDim2.new(0, 280, 0, 20)
FlyText.Position = UDim2.new(0, 20, 0, 275)
FlyText.Text = "Fly Speed: 1"
FlyText.TextColor3 = Color3.fromRGB(180, 180, 180)
FlyText.BackgroundTransparency = 1
FlyText.TextSize = 14
FlyText.TextXAlignment = Enum.TextXAlignment.Left
FlyText.Parent = MainFrame

local FlySliderBg = Instance.new("TextButton")
FlySliderBg.Size = UDim2.new(0, 280, 0, 8)
FlySliderBg.Position = UDim2.new(0, 20, 0, 300)
FlySliderBg.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
FlySliderBg.Text = ""
Instance.new("UICorner", FlySliderBg).CornerRadius = UDim.new(1, 0)
FlySliderBg.Parent = MainFrame

local FlySliderBtn = Instance.new("ImageButton")
FlySliderBtn.Size = UDim2.new(0, 18, 0, 18)
FlySliderBtn.Position = UDim2.new(0, 0, 0.5, -9)
FlySliderBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Instance.new("UICorner", FlySliderBtn).CornerRadius = UDim.new(1, 0)
FlySliderBtn.Parent = FlySliderBg

local function updateFly(input)
    local relX = math.clamp((input.Position.X - FlySliderBg.AbsolutePosition.X) / FlySliderBg.AbsoluteSize.X, 0, 1)
    FlySliderBtn.Position = UDim2.new(relX, -9, 0.5, -9)
    FlySpeed = math.floor(1 + (relX * (5 - 1)))
    FlyText.Text = "Fly Speed: " .. tostring(FlySpeed)
end

local dragFly = false
FlySliderBtn.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then dragFly = true end end)
UIS.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then dragFly = false end end)
UIS.InputChanged:Connect(function(i) if dragFly and (i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseMovement) then updateFly(i) end end)

local bv, bg
RunService.RenderStepped:Connect(function()
    local char = LocalPlayer.Character
    if FlyEnabled and char and char:FindFirstChild("HumanoidRootPart") and char:FindFirstChild("Humanoid") then
        local hrp = char.HumanoidRootPart
        if not hrp:FindFirstChild("FlyBV") then
            bv = Instance.new("BodyVelocity", hrp); bv.Name = "FlyBV"; bv.maxForce = Vector3.new(9e9,9e9,9e9)
            bg = Instance.new("BodyGyro", hrp); bg.Name = "FlyBG"; bg.maxTorque = Vector3.new(9e9,9e9,9e9); bg.CFrame = hrp.CFrame
        end
        bv.Velocity = char.Humanoid.MoveDirection * (FlySpeed * 25)
        bg.CFrame = workspace.CurrentCamera.CFrame
    else
        if char and char:FindFirstChild("HumanoidRootPart") then
            if char.HumanoidRootPart:FindFirstChild("FlyBV") then char.HumanoidRootPart.FlyBV:Destroy() end
            if char.HumanoidRootPart:FindFirstChild("FlyBG") then char.HumanoidRootPart.FlyBG:Destroy() end
        end
    end
end)

-- ESP
createToggle("ESP", 325, function(val) EspEnabled = val end)
local WhiteBtn = Instance.new("TextButton")
WhiteBtn.Size = UDim2.new(0, 80, 0, 30)
WhiteBtn.Position = UDim2.new(0, 20, 0, 370)
WhiteBtn.Text = "White"
WhiteBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
WhiteBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
WhiteBtn.Font = Enum.Font.SourceSansBold
Instance.new("UICorner", WhiteBtn).CornerRadius = UDim.new(0, 8)
WhiteBtn.Parent = MainFrame

local BlackBtn = Instance.new("TextButton")
BlackBtn.Size = UDim2.new(0, 80, 0, 30)
BlackBtn.Position = UDim2.new(0, 110, 0, 370)
BlackBtn.Text = "Black"
BlackBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
BlackBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
BlackBtn.Font = Enum.Font.SourceSansBold
Instance.new("UICorner", BlackBtn).CornerRadius = UDim.new(0, 8)
BlackBtn.Parent = MainFrame

WhiteBtn.MouseButton1Click:Connect(function() EspColor = Color3.fromRGB(255, 255, 255) end)
BlackBtn.MouseButton1Click:Connect(function() EspColor = Color3.fromRGB(0, 0, 0) end)

local function setupESP(player)
    if player == LocalPlayer then return end
    local function apply(char)
        local hrp = char:WaitForChild("HumanoidRootPart", 5)
        if not hrp then return end
        local hl = char:FindFirstChild("ESPHighlight") or Instance.new("Highlight", char)
        hl.Name = "ESPHighlight"; hl.FillTransparency = 0.6; hl.OutlineTransparency = 0; hl.Adornee = char
        local bgui = char:FindFirstChild("ESPName") or Instance.new("BillboardGui", char)
        bgui.Name = "ESPName"; bgui.AlwaysOnTop = true; bgui.Size = UDim2.new(0, 200, 0, 40); bgui.StudsOffset = Vector3.new(0, 3, 0); bgui.Adornee = hrp
        local txt = bgui:FindFirstChild("TextLabel") or Instance.new("TextLabel", bgui)
        txt.Size = UDim2.new(1,0,1,0); txt.BackgroundTransparency = 1; txt.Text = player.Name; txt.TextColor3 = Color3.new(0,0,0); txt.TextSize = 16; txt.Font = Enum.Font.SourceSansBold
    end
    if player.Character then apply(player.Character) end
    player.CharacterAdded:Connect(apply)
end

Players.PlayerAdded:Connect(setupESP)
for _, p in pairs(Players:GetPlayers()) do setupESP(p) end

RunService.RenderStepped:Connect(function()
    for _, p in pairs(Players:GetPlayers()) do
        if p.Character then
            local hl = p.Character:FindFirstChild("ESPHighlight")
            local gui = p.Character:FindFirstChild("ESPName")
            if hl then hl.Enabled = EspEnabled; hl.FillColor = EspColor; hl.OutlineColor = EspColor end
            if gui then gui.Enabled = EspEnabled end
        end
    end
end)
