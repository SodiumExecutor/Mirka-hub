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

-- Clean up old UI if re-executed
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
Title.Size = UDim2.new(0.6, 0, 1, 0)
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

local OpenBtn = Instance.new("TextButton", Gui)
OpenBtn.Size = UDim2.new(0, 110, 0, 32)
OpenBtn.Position = UDim2.new(0.02, 0, 0.5, 0)
OpenBtn.BackgroundColor3 = Color3.fromRGB(24, 24, 30)
OpenBtn.Text = "Open Mirka Hub"
OpenBtn.TextColor3 = Color3.fromRGB(240, 240, 245)
OpenBtn.Font = Enum.Font.GothamBold
OpenBtn.TextSize = 12
OpenBtn.Visible = false
Instance.new("UICorner", OpenBtn).CornerRadius = UDim.new(0, 8)
Instance.new("UIStroke", OpenBtn).Color = Color3.fromRGB(55, 55, 70)

MinBtn.MouseButton1Click:Connect(function() Main.Visible = false OpenBtn.Visible = true end)
OpenBtn.MouseButton1Click:Connect(function() Main.Visible = true OpenBtn.Visible = false end)
UIS.InputBegan:Connect(function(i, g)
    if not g and i.KeyCode == Enum.KeyCode.RightShift then
        Main.Visible = not Main.Visible
        OpenBtn.Visible = not Main.Visible
    end
end)

-- Sidebar (Tabs)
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

-- Pages Container
local PagesFolder = Instance.new("Frame", Main)
PagesFolder.Size = UDim2.new(1, -135, 1, -50)
PagesFolder.Position = UDim2.new(0, 130, 0, 45)
PagesFolder.BackgroundTransparency = 1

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
-- COMBAT FEATURES
-- ==========================================
local magnetEnabled = false
local lockedTarget = nil
local magnetStartTime = 0
local magnetSpeed = 35
local bodyVel = nil
local bodyGyro = nil

local function StopMagnet()
    lockedTarget = nil
    if bodyVel then pcall(function() bodyVel:Destroy() end) bodyVel = nil end
    if bodyGyro then pcall(function() bodyGyro:Destroy() end) bodyGyro = nil end
    local char = LP.Character
    local hum = char and char:FindFirstChild("Humanoid")
    if hum then hum.AutoRotate = true end
end

CreateToggle(CombatTab, "Dropkick Magnet", "Press Space to launch feet-first at 1 enemy (2s)", function(v)
    magnetEnabled = v
    if not v then StopMagnet() end
end)

local function FindSingleTarget()
    local char = LP.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return nil end
    local closest, minDist = nil, 90
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP and p.Character then
            local tRoot = p.Character:FindFirstChild("HumanoidRootPart")
            local tHum = p.Character:FindFirstChild("Humanoid")
            if tRoot and tHum and tHum.Health > 0 then
                local dist = (tRoot.Position - root.Position).Magnitude
                if dist < minDist then minDist, closest = dist, tRoot end
            end
        end
    end
    return closest
end

-- Reliable Jump Detection via JumpRequest
UIS.JumpRequest:Connect(function()
    if not magnetEnabled then return end
    if lockedTarget then return end -- Only 1 target at a time
    local char = LP.Character
    local hum = char and char:FindFirstChild("Humanoid")
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if hum and root and hum.FloorMaterial ~= Enum.Material.Air then
        local target = FindSingleTarget()
        if target then
            lockedTarget = target
            magnetStartTime = tick()
            magnetSpeed = 35
            hum.AutoRotate = false

            -- Physics movers override Roblox gravity & walking controls cleanly
            bodyVel = Instance.new("BodyVelocity")
            bodyVel.MaxForce = Vector3.new(100000, 100000, 100000)
            bodyVel.P = 1250
            bodyVel.Velocity = Vector3.new(0, 20, 0)
            bodyVel.Parent = root

            bodyGyro = Instance.new("BodyGyro")
            bodyGyro.MaxTorque = Vector3.new(100000, 100000, 100000)
            bodyGyro.P = 3000
            bodyGyro.D = 100
            bodyGyro.Parent = root
        end
    end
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
    if not v and LP.Character and LP.Character:FindFirstChild("Humanoid") then
        LP.Character.Humanoid.WalkSpeed = 16
    end
end)

local antiRagdoll = false
CreateToggle(PlayerTab, "Anti-Ragdoll", "Prevents falling down from hits", function(v)
    antiRagdoll = v
end)

-- ==========================================
-- LOOPS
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
                local hum = p.Character:FindFirstChild("Humanoid")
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
    local hum = char and char:FindFirstChild("Humanoid")
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if hum and root then
        if speedEnabled then hum.WalkSpeed = 35 end
        if antiRagdoll and (hum:GetState() == Enum.HumanoidStateType.Physics or hum:GetState() == Enum.HumanoidStateType.FallingDown) then
            hum:ChangeState(Enum.HumanoidStateType.GettingUp)
        end

        -- Active Dropkick Magnet Physics
        if magnetEnabled and lockedTarget and bodyVel and bodyGyro then
            local elapsed = tick() - magnetStartTime
            local tHum = lockedTarget.Parent and lockedTarget.Parent:FindFirstChild("Humanoid")
            if elapsed > 2 or not lockedTarget.Parent or not tHum or tHum.Health <= 0 then
                StopMagnet()
            else
                magnetSpeed = math.min(magnetSpeed + (175 * dt), 145)
                local dir = (lockedTarget.Position - root.Position).Unit
                bodyVel.Velocity = dir * magnetSpeed
                -- Tilt feet-first toward target
                bodyGyro.CFrame = CFrame.lookAt(root.Position, lockedTarget.Position) * CFrame.Angles(math.rad(90), 0, 0)
            end
        end
    end
end)
