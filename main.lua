local authKey = ...
if authKey ~= "MirkaSecret_8472" then
    game:GetService("Players").LocalPlayer:Kick("Please run Mirka Hub through the official Key System!")
    return
end

local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Cam = workspace.CurrentCamera
local LP = Players.LocalPlayer

-- Clean up old UI
pcall(function()
    if CoreGui:FindFirstChild("MirkaHub_UI") then CoreGui.MirkaHub_UI:Destroy() end
    if LP.PlayerGui:FindFirstChild("MirkaHub_UI") then LP.PlayerGui.MirkaHub_UI:Destroy() end
end)

local Gui = Instance.new("ScreenGui")
Gui.Name = "MirkaHub_UI"
Gui.ResetOnSpawn = false
pcall(function() Gui.Parent = CoreGui end)
if not Gui.Parent then Gui.Parent = LP:WaitForChild("PlayerGui") end

-- Main Window
local Main = Instance.new("Frame", Gui)
Main.Size = UDim2.new(0, 480, 0, 320)
Main.Position = UDim2.new(0.5, -240, 0.5, -160)
Main.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.ClipsDescendants = true
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 10)

local MainStroke = Instance.new("UIStroke", Main)
MainStroke.Color = Color3.fromRGB(45, 45, 58)
MainStroke.Thickness = 1

-- Top Bar
local TopBar = Instance.new("Frame", Main)
TopBar.Size = UDim2.new(1, 0, 0, 40)
TopBar.BackgroundColor3 = Color3.fromRGB(24, 24, 30)
TopBar.BorderSizePixel = 0
Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 10)

local TopCover = Instance.new("Frame", TopBar)
TopCover.Size = UDim2.new(1, 0, 0, 10)
TopCover.Position = UDim2.new(0, 0, 1, -10)
TopCover.BackgroundColor3 = Color3.fromRGB(24, 24, 30)
TopCover.BorderSizePixel = 0

local Title = Instance.new("TextLabel", TopBar)
Title.Size = UDim2.new(0.65, 0, 1, 0)
Title.Position = UDim2.new(0, 14, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "MIRKA HUB  <font color='#64748b'>|  Half Punch</font>"
Title.RichText = true
Title.TextColor3 = Color3.fromRGB(240, 240, 245)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.TextXAlignment = Enum.TextXAlignment.Left

local MinBtn = Instance.new("TextButton", TopBar)
MinBtn.Size = UDim2.new(0, 28, 0, 28)
MinBtn.Position = UDim2.new(1, -34, 0, 6)
MinBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 44)
MinBtn.Text = "-"
MinBtn.TextColor3 = Color3.fromRGB(200, 200, 210)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 16
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 6)

-- Sidebar & Pages
local Sidebar = Instance.new("Frame", Main)
Sidebar.Size = UDim2.new(0, 125, 1, -40)
Sidebar.Position = UDim2.new(0, 0, 0, 40)
Sidebar.BackgroundColor3 = Color3.fromRGB(21, 21, 26)
Sidebar.BorderSizePixel = 0
Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 10)

local SideList = Instance.new("UIListLayout", Sidebar)
SideList.Padding = UDim.new(0, 6)
SideList.HorizontalAlignment = Enum.HorizontalAlignment.Center

local SidePad = Instance.new("UIPadding", Sidebar)
SidePad.PaddingTop = UDim.new(0, 12)

local PagesFolder = Instance.new("Frame", Main)
PagesFolder.Size = UDim2.new(1, -135, 1, -50)
PagesFolder.Position = UDim2.new(0, 130, 0, 45)
PagesFolder.BackgroundTransparency = 1

-- Compact Minimize / Expand Logic (Window shrinks to header bar)
local isMinimized = false
local function ToggleMinimize()
    isMinimized = not isMinimized
    if isMinimized then
        Sidebar.Visible = false
        PagesFolder.Visible = false
        TopCover.Visible = false
        Main.Size = UDim2.new(0, 230, 0, 40)
        MinBtn.Text = "+"
    else
        Main.Size = UDim2.new(0, 480, 0, 320)
        Sidebar.Visible = true
        PagesFolder.Visible = true
        TopCover.Visible = true
        MinBtn.Text = "-"
    end
end

MinBtn.MouseButton1Click:Connect(ToggleMinimize)
UIS.InputBegan:Connect(function(i, g)
    if not g and i.KeyCode == Enum.KeyCode.RightShift then
        Main.Visible = not Main.Visible
    end
end)

-- Tabs Builder
local tabs = {}
local function CreateTab(name)
    local TabBtn = Instance.new("TextButton", Sidebar)
    TabBtn.Size = UDim2.new(0, 108, 0, 34)
    TabBtn.BackgroundColor3 = Color3.fromRGB(28, 28, 35)
    TabBtn.Text = name
    TabBtn.TextColor3 = Color3.fromRGB(160, 165, 180)
    TabBtn.Font = Enum.Font.GothamSemibold
    TabBtn.TextSize = 13
    Instance.new("UICorner", TabBtn).CornerRadius = UDim.new(0, 7)

    local Page = Instance.new("ScrollingFrame", PagesFolder)
    Page.Size = UDim2.new(1, 0, 1, 0)
    Page.BackgroundTransparency = 1
    Page.ScrollBarThickness = 3
    Page.ScrollBarImageColor3 = Color3.fromRGB(60, 60, 75)
    Page.CanvasSize = UDim2.new(0, 0, 0, 260)
    Page.Visible = false

    local Layout = Instance.new("UIListLayout", Page)
    Layout.Padding = UDim.new(0, 8)
    Layout.HorizontalAlignment = Enum.HorizontalAlignment.Center

    local Pad = Instance.new("UIPadding", Page)
    Pad.PaddingTop = UDim.new(0, 4)

    table.insert(tabs, {Btn = TabBtn, Page = Page})

    TabBtn.MouseButton1Click:Connect(function()
        for _, t in ipairs(tabs) do
            t.Page.Visible = false
            t.Btn.BackgroundColor3 = Color3.fromRGB(28, 28, 35)
            t.Btn.TextColor3 = Color3.fromRGB(160, 165, 180)
        end
        Page.Visible = true
        TabBtn.BackgroundColor3 = Color3.fromRGB(59, 130, 246)
        TabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    end)

    if #tabs == 1 then
        Page.Visible = true
        TabBtn.BackgroundColor3 = Color3.fromRGB(59, 130, 246)
        TabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    end

    return Page
end

local function CreateToggle(parentPage, titleText, descText, callback)
    local state = false
    local Card = Instance.new("TextButton", parentPage)
    Card.Size = UDim2.new(0.96, 0, 0, 48)
    Card.BackgroundColor3 = Color3.fromRGB(26, 26, 33)
    Card.Text = ""
    Card.AutoButtonColor = false
    Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 8)

    local Stroke = Instance.new("UIStroke", Card)
    Stroke.Color = Color3.fromRGB(40, 40, 50)
    Stroke.Thickness = 1

    local Label = Instance.new("TextLabel", Card)
    Label.Size = UDim2.new(0.72, 0, 0, 20)
    Label.Position = UDim2.new(0, 12, 0, 6)
    Label.BackgroundTransparency = 1
    Label.Text = titleText
    Label.TextColor3 = Color3.fromRGB(235, 235, 240)
    Label.Font = Enum.Font.GothamBold
    Label.TextSize = 13
    Label.TextXAlignment = Enum.TextXAlignment.Left

    local Sub = Instance.new("TextLabel", Card)
    Sub.Size = UDim2.new(0.72, 0, 0, 16)
    Sub.Position = UDim2.new(0, 12, 0, 25)
    Sub.BackgroundTransparency = 1
    Sub.Text = descText
    Sub.TextColor3 = Color3.fromRGB(130, 135, 150)
    Sub.Font = Enum.Font.Gotham
    Sub.TextSize = 11
    Sub.TextXAlignment = Enum.TextXAlignment.Left

    local Pill = Instance.new("Frame", Card)
    Pill.Size = UDim2.new(0, 42, 0, 22)
    Pill.Position = UDim2.new(1, -54, 0.5, -11)
    Pill.BackgroundColor3 = Color3.fromRGB(45, 45, 56)
    Instance.new("UICorner", Pill).CornerRadius = UDim.new(1, 0)

    local Dot = Instance.new("Frame", Pill)
    Dot.Size = UDim2.new(0, 16, 0, 16)
    Dot.Position = UDim2.new(0, 3, 0.5, -8)
    Dot.BackgroundColor3 = Color3.fromRGB(180, 185, 200)
    Instance.new("UICorner", Dot).CornerRadius = UDim.new(1, 0)

    Card.MouseButton1Click:Connect(function()
        state = not state
        if state then
            Pill.BackgroundColor3 = Color3.fromRGB(34, 197, 94)
            Dot.Position = UDim2.new(1, -19, 0.5, -8)
            Dot.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            Stroke.Color = Color3.fromRGB(34, 197, 94)
        else
            Pill.BackgroundColor3 = Color3.fromRGB(45, 45, 56)
            Dot.Position = UDim2.new(0, 3, 0.5, -8)
            Dot.BackgroundColor3 = Color3.fromRGB(180, 185, 200)
            Stroke.Color = Color3.fromRGB(40, 40, 50)
        end
        callback(state)
    end)
end

-- Create Tabs
local CombatTab = CreateTab("Combat")
local VisualsTab = CreateTab("Visuals")
local PlayerTab = CreateTab("Player")

-- ==========================================
-- COMBAT: DROPKICK MAGNET (FIXED FOR RAGDOLL/PHYSICS)
-- ==========================================
local magnetEnabled = false
local lockedTarget = nil
local magnetStartTime = 0
local magnetSpeed = 35
local wasJumping = false

local function GetBestBodyPart(char)
    if not char then return nil end
    return char:FindFirstChild("HumanoidRootPart")
        or char:FindFirstChild("UpperTorso")
        or char:FindFirstChild("Torso")
        or char:FindFirstChild("Head")
end

local function FindSingleTarget()
    local myPart = GetBestBodyPart(LP.Character)
    if not myPart then return nil end
    local closest, minDist = nil, 100
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP and p.Character then
            local tPart = GetBestBodyPart(p.Character)
            local tHum = p.Character:FindFirstChildOfClass("Humanoid")
            if tPart and (not tHum or tHum.Health > 0) then
                local dist = (tPart.Position - myPart.Position).Magnitude
                if dist < minDist then
                    minDist = dist
                    closest = tPart
                end
            end
        end
    end
    return closest
end

local function TriggerDropkick()
    if not magnetEnabled or lockedTarget then return end
    local char = LP.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local myPart = GetBestBodyPart(char)
    if myPart and (not hum or hum.FloorMaterial ~= Enum.Material.Air) then
        local target = FindSingleTarget()
        if target then
            lockedTarget = target
            magnetStartTime = tick()
            magnetSpeed = 35
        end
    end
end

-- Catch Space key regardless of GameProcessedEvent
UIS.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.Space then
        TriggerDropkick()
    end
end)

CreateToggle(CombatTab, "Dropkick Magnet", "Press Space to launch feet-first at 1 enemy (2s)", function(v)
    magnetEnabled = v
    if not v then lockedTarget = nil end
end)

local hbEnabled = false
CreateToggle(CombatTab, "Hitbox Expander", "Expands enemy torso & head hitboxes", function(v)
    hbEnabled = v
    if not v then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LP and p.Character then
                local t = p.Character:FindFirstChild("UpperTorso") or p.Character:FindFirstChild("Torso")
                local h = p.Character:FindFirstChild("Head")
                if t then t.Size, t.Transparency = Vector3.new(2, 2, 1), 0 end
                if h then h.Size, h.Transparency = Vector3.new(1.2, 1, 1), 0 end
            end
        end
    end
end)

-- ==========================================
-- VISUALS FEATURES
-- ==========================================
local skelEnabled, skelLines = false, {}
local R15 = {{"Head","UpperTorso"},{"UpperTorso","LowerTorso"},{"UpperTorso","LeftUpperArm"},{"LeftUpperArm","LeftLowerArm"},{"LeftLowerArm","LeftHand"},{"UpperTorso","RightUpperArm"},{"RightUpperArm","RightLowerArm"},{"RightLowerArm","RightHand"},{"LowerTorso","LeftUpperLeg"},{"LeftUpperLeg","LeftLowerLeg"},{"LeftLowerLeg","LeftFoot"},{"LowerTorso","RightUpperLeg"},{"RightUpperLeg","RightLowerLeg"},{"RightLowerLeg","RightFoot"}}
local R6 = {{"Head","Torso"},{"Torso","Left Arm"},{"Torso","Right Arm"},{"Torso","Left Leg"},{"Torso","Right Leg"}}

local function ClearSkel(plr)
    if skelLines[plr] then
        for _, ln in ipairs(skelLines[plr]) do pcall(function() ln:Remove() end) end
        skelLines[plr] = nil
    end
end

CreateToggle(VisualsTab, "Skeleton ESP", "Draws player bones through walls", function(v)
    skelEnabled = v
    if not v then for p, _ in pairs(skelLines) do ClearSkel(p) end end
end)
Players.PlayerRemoving:Connect(ClearSkel)

CreateToggle(VisualsTab, "Highlight ESP", "Highlights enemy outlines through walls", function(v)
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP and p.Character then
            local h = p.Character:FindFirstChild("HubESP")
            if v and not h then
                local nh = Instance.new("Highlight", p.Character)
                nh.Name, nh.FillColor = "HubESP", Color3.fromRGB(239, 68, 68)
            elseif not v and h then h:Destroy() end
        end
    end
end)

-- ==========================================
-- PLAYER FEATURES
-- ==========================================
local speedEnabled = false
CreateToggle(PlayerTab, "Speed Boost", "Increases walk speed to 35", function(v)
    speedEnabled = v
    if not v and LP.Character and LP.Character:FindFirstChildOfClass("Humanoid") then
        LP.Character:FindFirstChildOfClass("Humanoid").WalkSpeed = 16
    end
end)

local antiRagdoll = false
CreateToggle(PlayerTab, "Anti-Ragdoll", "Prevents falling down from hits", function(v)
    antiRagdoll = v
end)

-- ==========================================
-- MAIN LOOPS
-- ==========================================
RunService.RenderStepped:Connect(function()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP and p.Character then
            if hbEnabled then
                local t = p.Character:FindFirstChild("UpperTorso") or p.Character:FindFirstChild("Torso")
                local h = p.Character:FindFirstChild("Head")
                if t then t.Size, t.Transparency, t.CanCollide = Vector3.new(6, 6, 6), 0.75, false end
                if h then h.Size, h.Transparency, h.CanCollide = Vector3.new(4, 4, 4), 0.75, false end
            end
            if skelEnabled and Drawing then
                local hum = p.Character:FindFirstChildOfClass("Humanoid")
                if hum and hum.Health > 0 then
                    local bones = p.Character:FindFirstChild("UpperTorso") and R15 or R6
                    if not skelLines[p] then
                        skelLines[p] = {}
                        for i = 1, #bones do
                            local l = Drawing.new("Line")
                            l.Color, l.Thickness, l.Transparency = Color3.fromRGB(34, 197, 94), 1.5, 1
                            skelLines[p][i] = l
                        end
                    end
                    for i, pair in ipairs(bones) do
                        local p1, p2 = p.Character:FindFirstChild(pair[1]), p.Character:FindFirstChild(pair[2])
                        local ln = skelLines[p][i]
                        if p1 and p2 and ln then
                            local v1, vis1 = Cam:WorldToViewportPoint(p1.Position)
                            local v2, vis2 = Cam:WorldToViewportPoint(p2.Position)
                            ln.From, ln.To, ln.Visible = Vector2.new(v1.X, v1.Y), Vector2.new(v2.X, v2.Y), (vis1 and vis2)
                        elseif ln then ln.Visible = false end
                    end
                else ClearSkel(p) end
            end
        else ClearSkel(p) end
    end
end)

RunService.Heartbeat:Connect(function(dt)
    local char = LP.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local myPart = GetBestBodyPart(char)

    if hum then
        if speedEnabled then hum.WalkSpeed = 35 end
        if antiRagdoll and (hum:GetState() == Enum.HumanoidStateType.Physics or hum:GetState() == Enum.HumanoidStateType.FallingDown) then
            hum:ChangeState(Enum.HumanoidStateType.GettingUp)
        end
        -- Backup jump detection via Humanoid.Jump
        if hum.Jump and not wasJumping then
            TriggerDropkick()
        end
        wasJumping = hum.Jump
    end

    -- Active Dropkick Magnet (Direct Velocity + Feet-First Orientation)
    if magnetEnabled and lockedTarget and myPart then
        local elapsed = tick() - magnetStartTime
        local tHum = lockedTarget.Parent and lockedTarget.Parent:FindFirstChildOfClass("Humanoid")
        if elapsed > 2 or not lockedTarget.Parent or (tHum and tHum.Health <= 0) then
            lockedTarget = nil
        else
            magnetSpeed = math.min(magnetSpeed + (185 * dt), 150)
            local dir = (lockedTarget.Position - myPart.Position).Unit
            local vel = dir * magnetSpeed
            local lookCF = CFrame.lookAt(myPart.Position, lockedTarget.Position) * CFrame.Angles(math.rad(90), 0, 0)

            -- Apply velocity to all character parts so ragdoll physics in Half Punch never resist it
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.AssemblyLinearVelocity = vel
                end
            end
            myPart.CFrame = lookCF
        end
    end
end)
