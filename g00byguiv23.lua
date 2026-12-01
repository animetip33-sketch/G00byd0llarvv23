local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

if PlayerGui:FindFirstChild("G00BYD0LLAR_GUI_V2") then
    PlayerGui:FindFirstChild("G00BYD0LLAR_GUI_V2"):Destroy()
end

local RAW_DECAL_ID = 116419967751389
local MUSIC_ID = "rbxassetid://107921843874431"

local DECAL_ID = "rbxthumb://type=Asset&id=" .. tostring(RAW_DECAL_ID) .. "&w=420&h=420"
task.spawn(function()
    local ok, obj = pcall(function()
        return game:GetObjects("rbxassetid://" .. tostring(RAW_DECAL_ID))[1]
    end)
    if ok and obj and obj:IsA("Decal") and obj.Texture ~= "" then
        DECAL_ID = obj.Texture
    end
end)

local BG_BLACK = Color3.fromRGB(0, 0, 0)
local DARK_GREEN = Color3.fromRGB(0, 55, 0)

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "G00BYD0LLAR_GUI_V2"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = PlayerGui

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 520, 0, 540)
MainFrame.Position = UDim2.new(0.5, -260, 0.5, -270)
MainFrame.BackgroundColor3 = BG_BLACK
MainFrame.BorderColor3 = DARK_GREEN
MainFrame.BorderSizePixel = 3
MainFrame.Active = true
MainFrame.Parent = ScreenGui

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Name = "Title"
TitleLabel.Size = UDim2.new(1, 0, 0, 44)
TitleLabel.Position = UDim2.new(0, 0, 0, 0)
TitleLabel.BackgroundColor3 = BG_BLACK
TitleLabel.BorderColor3 = DARK_GREEN
TitleLabel.BorderSizePixel = 3
TitleLabel.Font = Enum.Font.Code
TitleLabel.Text = "G00BYD0LLAR GUI V2 // GOD MODE"
TitleLabel.TextColor3 = DARK_GREEN
TitleLabel.TextSize = 20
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

local ScrollingFrame = Instance.new("ScrollingFrame")
ScrollingFrame.Size = UDim2.new(1, -24, 1, -60)
ScrollingFrame.Position = UDim2.new(0, 12, 0, 52)
ScrollingFrame.BackgroundColor3 = BG_BLACK
ScrollingFrame.BorderSizePixel = 0
ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 880)
ScrollingFrame.ScrollBarThickness = 5
ScrollingFrame.ScrollBarImageColor3 = DARK_GREEN
ScrollingFrame.Parent = MainFrame

local UIGridLayout = Instance.new("UIGridLayout")
UIGridLayout.CellSize = UDim2.new(0.485, 0, 0, 40)
UIGridLayout.CellPadding = UDim2.new(0.03, 0, 0, 8)
UIGridLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIGridLayout.Parent = ScrollingFrame

local function CreateButton(text, order, callback)
    local btn = Instance.new("TextButton")
    btn.Name = text
    btn.LayoutOrder = order
    btn.BackgroundColor3 = BG_BLACK
    btn.BorderColor3 = DARK_GREEN
    btn.BorderSizePixel = 2
    btn.Font = Enum.Font.Code
    btn.Text = text
    btn.TextColor3 = DARK_GREEN
    btn.TextSize = 13
    btn.TextWrapped = true
    btn.Parent = ScrollingFrame

    btn.MouseEnter:Connect(function()
        btn.BackgroundColor3 = DARK_GREEN
        btn.TextColor3 = BG_BLACK
    end)
    btn.MouseLeave:Connect(function()
        btn.BackgroundColor3 = BG_BLACK
        btn.TextColor3 = DARK_GREEN
    end)

    btn.MouseButton1Click:Connect(callback)
    return btn
end

CreateButton("Theme", 1, function()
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

CreateButton("God Skybox", 2, function()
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

CreateButton("Particle Wrath", 4, function()
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") then
            local pe = Instance.new("ParticleEmitter")
            pe.Name = "G00BY_PARTICLE"
            pe.Texture = DECAL_ID
            pe.Rate = 100
            pe.Lifetime = NumberRange.new(2, 5)
            pe.Speed = NumberRange.new(10, 25)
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
    jumpGui.BackgroundColor3 = BG_BLACK
    jumpGui.BorderSizePixel = 0
    jumpGui.Image = DECAL_ID
    jumpGui.ZIndex = 100
    jumpGui.Parent = ScreenGui

    local scream = Instance.new("Sound")
    scream.SoundId = MUSIC_ID
    scream.Volume = 10
    scream.Pitch = 1.6
    scream.Parent = ScreenGui
    local dist = Instance.new("DistortionSoundEffect")
    dist.Level = 1
    dist.Parent = scream
    scream:Play()

    task.spawn(function()
        local t = tick()
        while tick() - t < 4 and jumpGui.Parent do
            jumpGui.Position = UDim2.new(0, math.random(-30, 30), 0, math.random(-30, 30))
            jumpGui.ImageColor3 = (math.random(1, 2) == 1) and Color3.fromRGB(255, 255, 255) or DARK_GREEN
            task.wait(0.025)
        end
        if jumpGui then jumpGui:Destroy() end
        if scream then scream:Destroy() end
    end)
end)

CreateButton("Morph: DYTIREDT", 6, function()
    pcall(function()
        local char = LocalPlayer.Character
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        local userId = Players:GetUserIdFromNameAsync("DYTIREDT")
        local desc = Players:GetHumanoidDescriptionFromUserId(userId)
        hum:ApplyDescriptionClientServer(desc)
    end)
end)

CreateButton("God Proclamation", 7, function()
    if Workspace:FindFirstChild("G00BY_HINT") then
        Workspace.G00BY_HINT:Destroy()
    end
    local hint = Instance.new("Hint")
    hint.Name = "G00BY_HINT"
    hint.Text = "KNEEL BEFORE THE SUPREME DEITY G00BYD0LLAR! YOUR EXISTENCE IS MINE!"
    hint.Parent = Workspace
end)

CreateButton("Divine Judgment", 8, function()
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") and not obj:IsDescendantOf(LocalPlayer.Character) then
            local beamPart = Instance.new("Part")
            beamPart.Anchored = true
            beamPart.CanCollide = false
            beamPart.Size = Vector3.new(2, 500, 2)
            beamPart.Position = obj.Position + Vector3.new(0, 250, 0)
            beamPart.Color = DARK_GREEN
            beamPart.Material = Enum.Material.Neon
            beamPart.Parent = Workspace

            local exp = Instance.new("Explosion")
            exp.Position = obj.Position
            exp.BlastRadius = 30
            exp.BlastPressure = 1000000
            exp.Parent = Workspace

            task.delay(0.4, function()
                if beamPart then beamPart:Destroy() end
            end)
        end
    end
end)

CreateButton("All-Seeing Eyes", 9, function()
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") and not obj:IsDescendantOf(LocalPlayer.Character) and math.random(1, 3) == 1 then
            local bb = Instance.new("BillboardGui")
            bb.Size = UDim2.new(0, 120, 0, 120)
            bb.AlwaysOnTop = true
            bb.Parent = obj

            local img = Instance.new("ImageLabel")
            img.Size = UDim2.new(1, 0, 1, 0)
            img.BackgroundTransparency = 1
            img.Image = DECAL_ID
            img.Parent = bb
        end
    end
end)

CreateButton("Terminal Hack Spam", 10, function()
    local lines = {
        "[SYSTEM BREACH]: ROOT ACCESS GRANTED TO G00BYD0LLAR",
        "[WARNING]: REALITY KERNEL CORRUPTED",
        "[GOD PROTOCOL]: ALL ENTITIES SUBMIT TO G00BYD0LLAR",
        "[FATAL ERROR]: NO ESCAPE FROM THE VOID",
        "[OVERRIDE]: G00BYD0LLAR IS THE ONLY GOD HERE"
    }
    task.spawn(function()
        for i = 1, 25 do
            local lbl = Instance.new("TextLabel")
            lbl.Size = UDim2.new(0, 450, 0, 28)
            lbl.Position = UDim2.new(math.random(5, 65) / 100, 0, math.random(5, 85) / 100, 0)
            lbl.BackgroundColor3 = BG_BLACK
            lbl.BorderColor3 = DARK_GREEN
            lbl.BorderSizePixel = 2
            lbl.Font = Enum.Font.Code
            lbl.Text = lines[math.random(1, #lines)]
            lbl.TextColor3 = DARK_GREEN
            lbl.TextSize = 13
            lbl.ZIndex = 50
            lbl.Parent = ScreenGui
            task.wait(0.08)
        end
    end)
end)

CreateButton("Blackout Abyss", 11, function()
    for _, v in ipairs(Lighting:GetChildren()) do
        if v:IsA("Sky") then v:Destroy() end
    end
    Lighting.Ambient = BG_BLACK
    Lighting.OutdoorAmbient = BG_BLACK
    Lighting.Brightness = 0
    Lighting.FogColor = BG_BLACK
    Lighting.FogStart = 0
    Lighting.FogEnd = 25
    Lighting.ClockTime = 0
end)

CreateButton("Apocalypse", 12, function()
    Lighting.Ambient = BG_BLACK
    Lighting.OutdoorAmbient = BG_BLACK
    Lighting.FogColor = BG_BLACK
    Lighting.FogEnd = 70
    Lighting.ClockTime = 0

    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") and not obj:IsDescendantOf(LocalPlayer.Character) then
            obj.Color = BG_BLACK
            obj.Material = Enum.Material.CorrodedMetal
            local fire = Instance.new("Fire")
            fire.Color = DARK_GREEN
            fire.SecondaryColor = BG_BLACK
            fire.Size = 18
            fire.Heat = 25
            fire.Parent = obj
        end
    end
end)

CreateButton("Total Shatter", 13, function()
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") and not obj:IsDescendantOf(LocalPlayer.Character) then
            obj.Anchored = false
            obj:BreakJoints()
            obj.Velocity = Vector3.new(math.random(-300, 300), math.random(150, 350), math.random(-300, 300))
            obj.RotVelocity = Vector3.new(math.random(-60, 60), math.random(-60, 60), math.random(-60, 60))
        end
    end
end)

CreateButton("Zero Gravity Chaos", 14, function()
    Workspace.Gravity = 0
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") and not obj:IsDescendantOf(LocalPlayer.Character) then
            obj.Anchored = false
            obj.Velocity = Vector3.new(math.random(-40, 40), math.random(10, 60), math.random(-40, 40))
        end
    end
end)

CreateButton("Rapture Ascend", 15, function()
    for _, p in ipairs(Players:GetPlayers()) do
        if p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            local hrp = p.Character.HumanoidRootPart
            local bv = Instance.new("BodyVelocity")
            bv.Velocity = Vector3.new(0, 150, 0)
            bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
            bv.Parent = hrp
        end
    end
end)

CreateButton("Curse Avatars", 16, function()
    for _, p in ipairs(Players:GetPlayers()) do
        if p.Character then
            for _, part in ipairs(p.Character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.Color = BG_BLACK
                    part.Material = Enum.Material.CorrodedMetal
                    local decal = Instance.new("Decal")
                    decal.Texture = DECAL_ID
                    decal.Face = Enum.NormalId.Front
                    decal.Parent = part
                end
            end
        end
    end
end)

CreateButton("Nuke All", 17, function()
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") and not obj:IsDescendantOf(LocalPlayer.Character) then
            local exp = Instance.new("Explosion")
            exp.Position = obj.Position
            exp.BlastRadius = 60
            exp.BlastPressure = 1000000
            exp.Parent = Workspace
        end
    end
end)

CreateButton("Void Map", 18, function()
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") and not obj:IsDescendantOf(LocalPlayer.Character) then
            obj.Position = Vector3.new(obj.Position.X, -9999, obj.Position.Z)
        end
    end
end)

CreateButton("Delete Terrain", 19, function()
    pcall(function()
        Workspace.Terrain:Clear()
    end)
end)

CreateButton("666 Fire", 20, function()
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") and not obj:IsDescendantOf(LocalPlayer.Character) then
            local fire = Instance.new("Fire")
            fire.Color = DARK_GREEN
            fire.SecondaryColor = BG_BLACK
            fire.Size = 22
            fire.Heat = 25
            fire.Parent = obj
        end
    end
end)

CreateButton("Earthquake Shake", 21, function()
    local cam = Workspace.CurrentCamera
    task.spawn(function()
        local t = tick()
        while tick() - t < 15 do
            cam.CFrame = cam.CFrame * CFrame.Angles(math.rad(math.random(-10, 10)), math.rad(math.random(-10, 10)), math.rad(math.random(-10, 10)))
            RunService.RenderStepped:Wait()
        end
    end)
end)

CreateButton("Massacre All", 22, function()
    for _, p in ipairs(Players:GetPlayers()) do
        if p.Character then
            p.Character:BreakJoints()
            if p.Character:FindFirstChild("Humanoid") then
                p.Character.Humanoid.Health = 0
            end
        end
    end
end)

CreateButton("Spin Vortex", 23, function()
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") and not obj:IsDescendantOf(LocalPlayer.Character) then
            obj.Anchored = false
            local bv = Instance.new("BodyAngularVelocity")
            bv.AngularVelocity = Vector3.new(math.random(-200, 200), math.random(-200, 200), math.random(-200, 200))
            bv.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
            bv.Parent = obj
        end
    end
end)

CreateButton("Glitch Strobes", 24, function()
    task.spawn(function()
        for i = 1, 60 do
            Lighting.Ambient = (i % 2 == 0) and DARK_GREEN or BG_BLACK
            Lighting.OutdoorAmbient = Lighting.Ambient
            Lighting.FogColor = Lighting.Ambient
            Lighting.FogEnd = 90
            task.wait(0.05)
        end
        Lighting.Ambient = BG_BLACK
        Lighting.OutdoorAmbient = BG_BLACK
    end)
end)

CreateButton("God Giant", 25, function()
    local char = LocalPlayer.Character
    if char and char:FindFirstChildOfClass("Humanoid") then
        for _, v in ipairs(char:GetDescendants()) do
            if v:IsA("BasePart") then
                v.Size = v.Size * 4
            end
        end
    end
end)

CreateButton("Void Black Hole", 26, function()
    local char = LocalPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") and not obj:IsDescendantOf(char) then
            obj.Anchored = false
            local bp = Instance.new("BodyPosition")
            bp.Position = root.Position + Vector3.new(0, 15, 0)
            bp.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
            bp.P = 5000
            bp.Parent = obj
        end
    end
end)

CreateButton("Clone Army", 27, function()
    local char = LocalPlayer.Character
    if not char then return end
    char.Archivable = true
    for i = 1, 15 do
        local clone = char:Clone()
        clone.Parent = Workspace
        clone:MoveTo(char:GetPivot().Position + Vector3.new(math.random(-35, 35), 5, math.random(-35, 35)))
    end
end)

CreateButton("Close GUI", 28, function()
    ScreenGui:Destroy()
end)
