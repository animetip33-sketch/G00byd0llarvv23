local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

if PlayerGui:FindFirstChild("G00BYD0LLAR_GUI_V2") then
    PlayerGui:FindFirstChild("G00BYD0LLAR_GUI_V2"):Destroy()
end

local DECAL_ID = "rbxassetid://116419967751389"
local MUSIC_ID = "rbxassetid://107921843874431"

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "G00BYD0LLAR_GUI_V2"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = PlayerGui

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 360, 0, 460)
MainFrame.Position = UDim2.new(0.5, -180, 0.5, -230)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.BorderColor3 = Color3.fromRGB(120, 120, 120)
MainFrame.BorderSizePixel = 2
MainFrame.Active = true
MainFrame.Parent = ScreenGui

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Name = "Title"
TitleLabel.Size = UDim2.new(1, 0, 0, 35)
TitleLabel.Position = UDim2.new(0, 0, 0, 0)
TitleLabel.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
TitleLabel.BorderColor3 = Color3.fromRGB(120, 120, 120)
TitleLabel.BorderSizePixel = 2
TitleLabel.Font = Enum.Font.Code
TitleLabel.Text = "G00BYD0LLAR GUI V2"
TitleLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
TitleLabel.TextSize = 18
TitleLabel.Parent = MainFrame

local dragging, dragInput, dragStart, startPos

TitleLabel.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

TitleLabel.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        local targetPos = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
        TweenService:Create(MainFrame, TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Position = targetPos}):Play()
    end
end)

local SubTitle = Instance.new("TextLabel")
SubTitle.Name = "SubTitle"
SubTitle.Size = UDim2.new(1, 0, 0, 20)
SubTitle.Position = UDim2.new(0, 0, 0, 37)
SubTitle.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
SubTitle.BorderSizePixel = 0
SubTitle.Font = Enum.Font.Code
SubTitle.Text = "Chaos & Destruction Edition"
SubTitle.TextColor3 = Color3.fromRGB(140, 140, 140)
SubTitle.TextSize = 12
SubTitle.Parent = MainFrame

local ScrollingFrame = Instance.new("ScrollingFrame")
ScrollingFrame.Size = UDim2.new(1, -20, 1, -70)
ScrollingFrame.Position = UDim2.new(0, 10, 0, 62)
ScrollingFrame.BackgroundTransparency = 1
ScrollingFrame.BorderSizePixel = 0
ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 650)
ScrollingFrame.ScrollBarThickness = 6
ScrollingFrame.Parent = MainFrame

local UIGridLayout = Instance.new("UIGridLayout")
UIGridLayout.CellSize = UDim2.new(0.48, 0, 0, 35)
UIGridLayout.CellPadding = UDim2.new(0.04, 0, 0, 8)
UIGridLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIGridLayout.Parent = ScrollingFrame

local function CreateButton(text, order, callback)
    local btn = Instance.new("TextButton")
    btn.Name = text
    btn.LayoutOrder = order
    btn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    btn.BorderColor3 = Color3.fromRGB(120, 120, 120)
    btn.BorderSizePixel = 2
    btn.Font = Enum.Font.Code
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(200, 200, 200)
    btn.TextSize = 12
    btn.TextWrapped = true
    btn.Parent = ScrollingFrame

    btn.MouseEnter:Connect(function()
        btn.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
        btn.TextColor3 = Color3.fromRGB(0, 0, 0)
    end)
    btn.MouseLeave:Connect(function()
        btn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
        btn.TextColor3 = Color3.fromRGB(200, 200, 200)
    end)

    btn.MouseButton1Click:Connect(callback)
    return btn
end

CreateButton("Theme (Music)", 1, function()
    if Workspace:FindFirstChild("HubMusic") then
        Workspace.HubMusic:Destroy()
    end

    local sound = Instance.new("Sound")
    sound.Name = "HubMusic"
    sound.Parent = Workspace
    sound.SoundId = MUSIC_ID
    sound.Playing = true
    sound.Looped = true
    sound.Pitch = 1
    sound.Volume = 10

    local distortion = Instance.new("DistortionSoundEffect")
    distortion.Level = 1
    distortion.Parent = sound
    
    sound:Play()
end)

CreateButton("Set Skybox", 2, function()
    for _, v in ipairs(Lighting:GetChildren()) do
        if v:IsA("Sky") then v:Destroy() end
    end

    local sky = Instance.new("Sky")
    sky.Name = "G00BY_SKY"
    sky.SkyboxBk = DECAL_ID
    sky.SkyboxDn = DECAL_ID
    sky.SkyboxFt = DECAL_ID
    sky.SkyboxLf = DECAL_ID
    sky.SkyboxRt = DECAL_ID
    sky.SkyboxUp = DECAL_ID
    sky.Parent = Lighting
end)

CreateButton("Decal Spam", 3, function()
    local faces = {Enum.NormalId.Front, Enum.NormalId.Back, Enum.NormalId.Left, Enum.NormalId.Right, Enum.NormalId.Top, Enum.NormalId.Bottom}
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") and not obj:IsDescendantOf(LocalPlayer.Character) then
            for _, face in ipairs(faces) do
                local decal = Instance.new("Decal")
                decal.Name = "G00BY_DECAL"
                decal.Texture = DECAL_ID
                decal.Face = face
                decal.Parent = obj
            end
        end
    end
end)

CreateButton("Particle Spam", 4, function()
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") then
            local pe = Instance.new("ParticleEmitter")
            pe.Name = "G00BY_PARTICLE"
            pe.Texture = DECAL_ID
            pe.Rate = 50
            pe.Lifetime = NumberRange.new(2, 4)
            pe.Speed = NumberRange.new(5, 15)
            pe.SpreadAngle = Vector2.new(360, 360)
            pe.Parent = obj
        end
    end
end)

CreateButton("Jumpscare", 5, function()
    local jumpGui = Instance.new("ImageLabel")
    jumpGui.Name = "G00BY_JUMPSCARE"
    jumpGui.Size = UDim2.new(1, 0, 1, 0)
    jumpGui.Position = UDim2.new(0, 0, 0, 0)
    jumpGui.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    jumpGui.BorderSizePixel = 0
    jumpGui.Image = DECAL_ID
    jumpGui.ZIndex = 100
    jumpGui.Parent = ScreenGui

    local scream = Instance.new("Sound")
    scream.SoundId = MUSIC_ID
    scream.Volume = 10
    scream.Pitch = 1.5
    scream.Parent = ScreenGui
    scream:Play()

    task.delay(3, function()
        if jumpGui then jumpGui:Destroy() end
        if scream then scream:Destroy() end
    end)
end)

CreateButton("Unanchor All", 6, function()
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") and not obj:IsDescendantOf(LocalPlayer.Character) then
            obj.Anchored = false
        end
    end
end)

CreateButton("Break Joints", 7, function()
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") and not obj:IsDescendantOf(LocalPlayer.Character) then
            obj:BreakJoints()
        end
    end
end)

CreateButton("Delete Terrain", 8, function()
    pcall(function()
        Workspace.Terrain:Clear()
    end)
end)

CreateButton("Explode Parts", 9, function()
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") and not obj:IsDescendantOf(LocalPlayer.Character) then
            local exp = Instance.new("Explosion")
            exp.Position = obj.Position
            exp.BlastRadius = 10
            exp.BlastPressure = 500000
            exp.Parent = Workspace
        end
    end
end)

CreateButton("Randomize Colors", 10, function()
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") and not obj:IsDescendantOf(LocalPlayer.Character) then
            obj.Color = Color3.fromRGB(math.random(0,255), math.random(0,255), math.random(0,255))
            obj.Material = Enum.Material.Neon
        end
    end
end)

CreateButton("Remove Doors", 11, function()
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") and (string.lower(obj.Name):find("door") or string.lower(obj.Name):find("gate")) then
            obj:Destroy()
        end
    end
end)

CreateButton("Delete All Tools", 12, function()
    for _, p in ipairs(Players:GetPlayers()) do
        if p.Character then
            for _, v in ipairs(p.Character:GetChildren()) do
                if v:IsA("Tool") then v:Destroy() end
            end
        end
        if p:FindFirstChild("Backpack") then
            p.Backpack:ClearAllChildren()
        end
    end
end)

CreateButton("Remove Foliage", 13, function()
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") and (string.lower(obj.Name):find("tree") or string.lower(obj.Name):find("bush") or string.lower(obj.Name):find("leaf") or string.lower(obj.Name):find("plant")) then
            obj:Destroy()
        end
    end
end)

CreateButton("Spin Parts", 14, function()
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") and not obj:IsDescendantOf(LocalPlayer.Character) then
            local bv = Instance.new("BodyAngularVelocity")
            bv.Name = "G00BY_SPIN"
            bv.AngularVelocity = Vector3.new(math.random(-50,50), math.random(-50,50), math.random(-50,50))
            bv.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
            bv.Parent = obj
        end
    end
end)

CreateButton("Void Parts", 15, function()
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") and not obj:IsDescendantOf(LocalPlayer.Character) then
            obj.Position = Vector3.new(obj.Position.X, -5000, obj.Position.Z)
        end
    end
end)

CreateButton("Kill All Players", 16, function()
    for _, p in ipairs(Players:GetPlayers()) do
        if p.Character and p.Character:FindFirstChild("Humanoid") then
            p.Character.Humanoid.Health = 0
        end
    end
end)

CreateButton("666 Fire", 17, function()
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") and not obj:IsDescendantOf(LocalPlayer.Character) then
            local fire = Instance.new("Fire")
            fire.Name = "G00BY_FIRE"
            fire.Color = Color3.fromRGB(150, 150, 150)
            fire.SecondaryColor = Color3.fromRGB(0, 0, 0)
            fire.Size = 10
            fire.Heat = 15
            fire.Parent = obj
        end
    end
end)

CreateButton("Top Hint", 18, function()
    if Workspace:FindFirstChild("G00BY_HINT") then
        Workspace.G00BY_HINT:Destroy()
    end
    local hint = Instance.new("Hint")
    hint.Name = "G00BY_HINT"
    hint.Text = "G00BYD0LLAR GUI V2 LOADED! DESTRUCTION ACTIVE!"
    hint.Parent = Workspace
end)

CreateButton("Clear Visuals", 19, function()
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj.Name == "G00BY_DECAL" or obj.Name == "G00BY_PARTICLE" or obj.Name == "G00BY_FIRE" or obj.Name == "G00BY_SPIN" or obj.Name == "G00BY_HINT" or obj.Name == "HubMusic" then
            obj:Destroy()
        end
    end
    for _, v in ipairs(Lighting:GetChildren()) do
        if v.Name == "G00BY_SKY" then v:Destroy() end
    end
end)

CreateButton("Close GUI", 20, function()
    ScreenGui:Destroy()
end)
