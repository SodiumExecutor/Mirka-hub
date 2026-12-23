local authKey = ...
if authKey ~= "MirkaSecret_8472" then
    game:GetService("Players").LocalPlayer:Kick("Запускайте Mirka Hub только через официальную Key System!")
    return
end

local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Cam = workspace.CurrentCamera
local LP = Players.LocalPlayer

local Gui = Instance.new("ScreenGui")
Gui.Name = "HalfPunchHub_Main"
pcall(function() Gui.Parent = CoreGui end)
if not Gui.Parent then Gui.Parent = LP:WaitForChild("PlayerGui") end

local Main = Instance.new("Frame", Gui)
Main.Size = UDim2.new(0, 400, 0, 340)
Main.Position = UDim2.new(0.5, -200, 0.5, -170)
Main.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
Main.Active, Main.Draggable = true, true
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 10)

local Header = Instance.new("Frame", Main)
Header.Size = UDim2.new(1, 0, 0, 38)
Header.BackgroundColor3 = Color3.fromRGB(30, 30, 38)
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 10)

local Title = Instance.new("TextLabel", Header)
Title.Size = UDim2.new(0.8, 0, 1, 0)
Title.Position = UDim2.new(0.04, 0, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "Mirka Hub | [RightShift]"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.TextXAlignment = Enum.TextXAlignment.Left

local Close = Instance.new("TextButton", Header)
Close.Size = UDim2.new(0, 28, 0, 28)
Close.Position = UDim2.new(1, -33, 0, 5)
Close.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
Close.Text = "X"
Close.TextColor3 = Color3.new(1, 1, 1)
Close.Font = Enum.Font.GothamBold
Instance.new("UICorner", Close).CornerRadius = UDim.new(0, 6)

local Open = Instance.new("TextButton", Gui)
Open.Size = UDim2.new(0, 100, 0, 30)
Open.Position = UDim2.new(0.02, 0, 0.5, 0)
Open.BackgroundColor3 = Color3.fromRGB(30, 30, 38)
Open.Text = "Меню"
Open.TextColor3 = Color3.new(1, 1, 1)
Open.Font = Enum.Font.GothamBold
Open.Visible = false
Instance.new("UICorner", Open).CornerRadius = UDim.new(0, 6)

Open.MouseButton1Click:Connect(function() Main.Visible = true Open.Visible = false end)
Close.MouseButton1Click:Connect(function() Main.Visible = false Open.Visible = true end)
UIS.InputBegan:Connect(function(i, g) if not g and i.KeyCode == Enum.KeyCode.RightShift then Main.Visible = not Main.Visible Open.Visible = not Main.Visible end end)

local List = Instance.new("ScrollingFrame", Main)
List.Size = UDim2.new(0.92, 0, 0.83, 0)
List.Position = UDim2.new(0.04, 0, 0.14, 0)
List.BackgroundTransparency = 1
List.ScrollBarThickness = 4
List.CanvasSize = UDim2.new(0, 0, 0, 340)
Instance.new("UIListLayout", List).Padding = UDim.new(0, 8)

local function AddToggle(txt, cb)
    local st = false
    local b = Instance.new("TextButton", List)
    b.Size = UDim2.new(0.96, 0, 0, 38)
    b.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    b.Text = "  " .. txt .. " : ВЫКЛ"
    b.TextColor3 = Color3.fromRGB(220, 220, 220)
    b.Font = Enum.Font.GothamSemibold
    b.TextSize = 13
    b.TextXAlignment = Enum.TextXAlignment.Left
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    b.MouseButton1Click:Connect(function()
        st = not st
        b.BackgroundColor3 = st and Color3.fromRGB(46, 160, 90) or Color3.fromRGB(35, 35, 45)
        b.Text = "  " .. txt .. (st and " : ВКЛ" or " : ВЫКЛ")
        cb(st)
    end)
end

-- 1. DROPKICK MAGNET (По Space, 1 цель, 2 сек, ногами вперёд)
local magnetEnabled = false
local lockedTarget = nil
local magnetStartTime = 0
local magnetSpeed = 35

AddToggle("Dropkick Magnet (Прыжок на Space)", function(v)
    magnetEnabled = v
    if not v then lockedTarget = nil end
end)

local function FindSingleTarget()
    local char = LP.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return nil end
    local closest, minDist = nil, 80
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

UIS.InputBegan:Connect(function(input, gpe)
    if gpe or not magnetEnabled then return end
    if input.KeyCode == Enum.KeyCode.Space then
        local char = LP.Character
        local hum = char and char:FindFirstChild("Humanoid")
        if hum and hum.FloorMaterial ~= Enum.Material.Air then
            local target = FindSingleTarget()
            if target then
                lockedTarget = target
                magnetStartTime = tick()
                magnetSpeed = 35
            end
        end
    end
end)

-- 2. Физический Hitbox
local hb = false
AddToggle("Физический Hitbox (Торс/Голова)", function(v)
    hb = v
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

-- 3. Skeleton Body ESP
local skelEnabled, skelLines = false, {}
local R15 = {{"Head","UpperTorso"},{"UpperTorso","LowerTorso"},{"UpperTorso","LeftUpperArm"},{"LeftUpperArm","LeftLowerArm"},{"LeftLowerArm","LeftHand"},{"UpperTorso","RightUpperArm"},{"RightUpperArm","RightLowerArm"},{"RightLowerArm","RightHand"},{"LowerTorso","LeftUpperLeg"},{"LeftUpperLeg","LeftLowerLeg"},{"LeftLowerLeg","LeftFoot"},{"LowerTorso","RightUpperLeg"},{"RightUpperLeg","RightLowerLeg"},{"RightLowerLeg","RightFoot"}}
local R6 = {{"Head","Torso"},{"Torso","Left Arm"},{"Torso","Right Arm"},{"Torso","Left Leg"},{"Torso","Right Leg"}}

local function ClearSkel(plr)
    if skelLines[plr] then
        for _, ln in ipairs(skelLines[plr]) do pcall(function() ln:Remove() end) end
        skelLines[plr] = nil
    end
end

AddToggle("Skeleton Body (Скелет ESP)", function(v)
    skelEnabled = v
    if not v then for p, _ in pairs(skelLines) do ClearSkel(p) end end
end)
Players.PlayerRemoving:Connect(ClearSkel)

RunService.RenderStepped:Connect(function()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP and p.Character then
            if hb then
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
                            l.Color, l.Thickness, l.Transparency = Color3.fromRGB(0, 255, 140), 1.5, 1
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

-- 4. Highlight ESP, Speed, Anti-Ragdoll
AddToggle("Подсветка контура (Highlight ESP)", function(v)
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP and p.Character then
            local h = p.Character:FindFirstChild("HubESP")
            if v and not h then
                local nh = Instance.new("Highlight", p.Character)
                nh.Name, nh.FillColor = "HubESP", Color3.fromRGB(255, 50, 50)
            elseif not v and h then h:Destroy() end
        end
    end
end)

local sp, ar = false, false
AddToggle("Быстрый бег (Speed 35)", function(v)
    sp = v
    if not v and LP.Character and LP.Character:FindFirstChild("Humanoid") then LP.Character.Humanoid.WalkSpeed = 16 end
end)
AddToggle("Анти-падение (Anti-Ragdoll)", function(v) ar = v end)

RunService.Heartbeat:Connect(function(dt)
    local char = LP.Character
    local hum = char and char:FindFirstChild("Humanoid")
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if hum and root then
        if sp then hum.WalkSpeed = 35 end
        if ar and (hum:GetState() == Enum.HumanoidStateType.Physics or hum:GetState() == Enum.HumanoidStateType.FallingDown) then
            hum:ChangeState(Enum.HumanoidStateType.GettingUp)
        end
        -- Логика Dropkick Magnet (2 секунды, 1 цель, ногами вперёд)
        if magnetEnabled and lockedTarget then
            local elapsed = tick() - magnetStartTime
            local tHum = lockedTarget.Parent and lockedTarget.Parent:FindFirstChild("Humanoid")
            if elapsed > 2 or not lockedTarget.Parent or not tHum or tHum.Health <= 0 then
                lockedTarget = nil -- Отпускаем через 2 секунды
            else
                magnetSpeed = math.min(magnetSpeed + (160 * dt), 140)
                local dir = (lockedTarget.Position - root.Position).Unit
                root.AssemblyLinearVelocity = dir * magnetSpeed
                -- Разворот ногами вперёд (горизонтальный наклон на 90 градусов к цели)
                root.CFrame = CFrame.lookAt(root.Position, lockedTarget.Position) * CFrame.Angles(math.rad(90), 0, 0)
            end
        end
    end
end)
