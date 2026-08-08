-- ARONC FLY ONLY
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Player = Players.LocalPlayer
local Character, Humanoid, RootPart

-- CONFIG
local CORRECT_KEY = "ARONC-27-2011"
local FlySpeed = 16

-- KEY SCREEN
local KeyGui = Instance.new("ScreenGui")
KeyGui.Name = "ARONC_KEY"
KeyGui.Parent = Player.PlayerGui

local KeyFrame = Instance.new("Frame")
KeyFrame.Size = UDim2.new(0, 240, 0, 130)
KeyFrame.Position = UDim2.new(0.5, -120, 0.5, -65)
KeyFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
KeyFrame.CornerRadius = UDim.new(0, 10)
KeyFrame.Parent = KeyGui

Instance.new("TextLabel", KeyFrame).Size = UDim2.new(1,0,0,30)
Instance.new("TextLabel", KeyFrame).Position = UDim2.new(0,0,0,10)
Instance.new("TextLabel", KeyFrame).BackgroundTransparency = 1
Instance.new("TextLabel", KeyFrame).Text = "|•ARONC FLY•|"
Instance.new("TextLabel", KeyFrame).TextColor3 = Color3.fromRGB(230,230,230)
Instance.new("TextLabel", KeyFrame).Font = Enum.Font.GothamBold
Instance.new("TextLabel", KeyFrame).TextSize = 14

local KeyBox = Instance.new("TextBox")
KeyBox.Size = UDim2.new(1,-30,0,35)
KeyBox.Position = UDim2.new(0,15,0,50)
KeyBox.BackgroundColor3 = Color3.fromRGB(40,40,40)
KeyBox.CornerRadius = UDim.new(0,6)
KeyBox.Text = ""
KeyBox.PlaceholderText = "Enter Key..."
KeyBox.TextColor3 = Color3.fromRGB(255,255,255)
KeyBox.Font = Enum.Font.Gotham
KeyBox.TextSize = 13
KeyBox.TextXAlignment = Enum.TextXAlignment.Center
KeyBox.Parent = KeyFrame

local KeyBtn = Instance.new("TextButton")
KeyBtn.Size = UDim2.new(1,-30,0,35)
KeyBtn.Position = UDim2.new(0,15,0,95)
KeyBtn.BackgroundColor3 = Color3.fromRGB(30,130,50)
KeyBtn.CornerRadius = UDim.new(0,6)
KeyBtn.Text = "UNLOCK"
KeyBtn.TextColor3 = Color3.fromRGB(255,255,255)
KeyBtn.Font = Enum.Font.GothamBold
KeyBtn.TextSize = 14
KeyBtn.Parent = KeyFrame

local KeyStatus = Instance.new("TextLabel")
KeyStatus.Size = UDim2.new(1,0,0,18)
KeyStatus.Position = UDim2.new(0,0,1,-20)
KeyStatus.BackgroundTransparency = 1
KeyStatus.Text = ""
KeyStatus.TextColor3 = Color3.fromRGB(255,80,80)
KeyStatus.Font = Enum.Font.Gotham
KeyStatus.TextSize = 10
KeyStatus.Parent = KeyFrame

-- MAIN MENU
local function ShowMenu()
    KeyGui:Destroy()
    local Gui = Instance.new("ScreenGui")
    Gui.Name = "ARONC_FLY"
    Gui.Parent = Player.PlayerGui

    local Box = Instance.new("Frame")
    Box.Size = UDim2.new(0, 200, 0, 100)
    Box.Position = UDim2.new(0.02, 0, 0.5, -50)
    Box.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
    Box.CornerRadius = UDim.new(0, 10)
    Box.Parent = Gui

    Instance.new("TextLabel", Box).Size = UDim2.new(1,0,0,28)
    Instance.new("TextLabel", Box).Position = UDim2.new(0,0,0,5)
    Instance.new("TextLabel", Box).BackgroundTransparency = 1
    Instance.new("TextLabel", Box).Text = "|•ARONC FLY•|"
    Instance.new("TextLabel", Box).TextColor3 = Color3.fromRGB(220,220,220)
    Instance.new("TextLabel", Box).Font = Enum.Font.GothamBold
    Instance.new("TextLabel", Box).TextSize = 12

    local FlyBtn = Instance.new("TextButton")
    FlyBtn.Size = UDim2.new(1,-20,0,35)
    FlyBtn.Position = UDim2.new(0,10,0,38)
    FlyBtn.BackgroundColor3 = Color3.fromRGB(35,35,35)
    FlyBtn.CornerRadius = UDim.new(0,7)
    FlyBtn.Text = "FLY"
    FlyBtn.TextColor3 = Color3.fromRGB(80,255,80)
    FlyBtn.Font = Enum.Font.GothamBold
    FlyBtn.TextSize = 14
    FlyBtn.Parent = Box

    local SpeedBox = Instance.new("TextBox")
    SpeedBox.Size = UDim2.new(0,45,0,28)
    SpeedBox.Position = UDim2.new(1,-55,0,42)
    SpeedBox.BackgroundColor3 = Color3.fromRGB(45,45,45)
    SpeedBox.CornerRadius = UDim.new(0,5)
    SpeedBox.Text = "16"
    SpeedBox.TextColor3 = Color3.fromRGB(255,255,255)
    SpeedBox.Font = Enum.Font.Gotham
    SpeedBox.TextSize = 12
    SpeedBox.TextXAlignment = Enum.TextXAlignment.Center
    SpeedBox.Parent = Box

    Instance.new("TextLabel", Box).Size = UDim2.new(1,0,0,15)
    Instance.new("TextLabel", Box).Position = UDim2.new(0,0,0,80)
    Instance.new("TextLabel", Box).BackgroundTransparency = 1
    Instance.new("TextLabel", Box).Text = "Speed: 1-50"
    Instance.new("TextLabel", Box).TextColor3 = Color3.fromRGB(140,140,140)
    Instance.new("TextLabel", Box).Font = Enum.Font.Gotham
    Instance.new("TextLabel", Box).TextSize = 10

    local FlyEnabled = false

    local function UpdateChar()
        Character = Player.Character or Player.CharacterAdded:Wait()
        Humanoid = Character:FindFirstChild("Humanoid")
        RootPart = Character:FindFirstChild("HumanoidRootPart")
    end
    Player.CharacterAdded:Connect(UpdateChar)
    UpdateChar()

    FlyBtn.MouseButton1Click:Connect(function()
        if not Humanoid then return end
        FlyEnabled = not FlyEnabled
        FlyBtn.Text = FlyEnabled and "UNFLY" or "FLY"
        FlyBtn.TextColor3 = FlyEnabled and Color3.fromRGB(255,80,80) or Color3.fromRGB(80,255,80)
        FlySpeed = tonumber(SpeedBox.Text) or 16
        if FlySpeed < 1 then FlySpeed = 1 end
        if FlySpeed > 50 then FlySpeed = 50 end
        Humanoid.PlatformStand = FlyEnabled
    end)

    RunService.RenderStepped:Connect(function()
        if not RootPart or not Humanoid or not FlyEnabled then return end
        local cam = workspace.CurrentCamera.CFrame
        local move = Vector3.new()
        if UIS:IsKeyDown(Enum.KeyCode.W) then move += cam.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.S) then move -= cam.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.A) then move -= cam.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.D) then move += cam.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.Space) then move += Vector3.new(0,1,0) end
        if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then move -= Vector3.new(0,1,0) end
        RootPart.Velocity = move * FlySpeed
    end)
end

-- KEY CHECK
KeyBtn.MouseButton1Click:Connect(function()
    if KeyBox.Text ~= CORRECT_KEY then
        KeyStatus.Text = "❌ Wrong key! Try again!"
        return
    end
    KeyStatus.Text = "✅ Key valid! Loading..."
    task.wait(0.8)
    ShowMenu()
end)

KeyBox.FocusLost:Connect(function(e) if e then KeyBtn:Activate() end end)
