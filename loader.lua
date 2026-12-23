local MAIN_SCRIPT_URL = "https://raw.githubusercontent.com/SodiumExecutor/Mirka-hub/refs/heads/main/main.lua"
local GET_KEY_LINK = "https://work.ink/2YEi/key-system"
local FOLDER_NAME = "MirkaHub"
local SAVE_FILE = FOLDER_NAME .. "/key.txt"

local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")
local LP = game:GetService("Players").LocalPlayer
local API_BASE = "https://" .. "work.ink/_api/v2/token/isValid/"

local function VerifyKey(k)
    local cleanKey = string.gsub(tostring(k), "%s+", "")
    if cleanKey == "" then return false end
    
    local ok, res = pcall(function()
        return game:HttpGet(API_BASE .. cleanKey)
    end)
    
    if ok and res then
        local dOk, data = pcall(function()
            return HttpService:JSONDecode(res)
        end)
        if dOk and data and data.valid == true then
            return true
        end
    end
    return false
end

local function StartCheat()
    loadstring(game:HttpGet(MAIN_SCRIPT_URL))()
end

-- Проверка сохранённого ключа в папке Solara/workspace/MirkaHub
local savedKey = nil
pcall(function()
    if isfolder and not isfolder(FOLDER_NAME) and makefolder then
        makefolder(FOLDER_NAME)
    end
    if isfile and readfile and isfile(SAVE_FILE) then
        savedKey = readfile(SAVE_FILE)
    end
end)

if savedKey and VerifyKey(savedKey) then
    StartCheat()
    return
end

-- Окно Key System
local SGui = Instance.new("ScreenGui")
SGui.Name = "KeySystemUI"
pcall(function() SGui.Parent = CoreGui end)
if not SGui.Parent then SGui.Parent = LP:WaitForChild("PlayerGui") end

local MF = Instance.new("Frame", SGui)
MF.Size = UDim2.new(0, 340, 0, 170)
MF.Position = UDim2.new(0.5, -170, 0.5, -85)
MF.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
MF.Active, MF.Draggable = true, true
Instance.new("UICorner", MF).CornerRadius = UDim.new(0, 8)

local T = Instance.new("TextLabel", MF)
T.Size = UDim2.new(1, 0, 0, 38)
T.BackgroundTransparency = 1
T.Text = "Mirka Hub | Key System"
T.TextColor3 = Color3.new(1, 1, 1)
T.Font = Enum.Font.GothamBold
T.TextSize = 15

local KB = Instance.new("TextBox", MF)
KB.Size = UDim2.new(0.85, 0, 0, 34)
KB.Position = UDim2.new(0.075, 0, 0.3, 0)
KB.BackgroundColor3 = Color3.fromRGB(35, 35, 42)
KB.TextColor3 = Color3.new(1, 1, 1)
KB.PlaceholderText = "Вставьте ключ с сайта..."
KB.Text = ""
KB.Font = Enum.Font.Gotham
Instance.new("UICorner", KB).CornerRadius = UDim.new(0, 6)

local CB = Instance.new("TextButton", MF)
CB.Size = UDim2.new(0.4, 0, 0, 34)
CB.Position = UDim2.new(0.075, 0, 0.65, 0)
CB.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
CB.Text = "Проверить"
CB.TextColor3 = Color3.new(1, 1, 1)
CB.Font = Enum.Font.GothamBold
Instance.new("UICorner", CB).CornerRadius = UDim.new(0, 6)

local GB = Instance.new("TextButton", MF)
GB.Size = UDim2.new(0.4, 0, 0, 34)
GB.Position = UDim2.new(0.525, 0, 0.65, 0)
GB.BackgroundColor3 = Color3.fromRGB(52, 152, 219)
GB.Text = "Получить ключ"
GB.TextColor3 = Color3.new(1, 1, 1)
GB.Font = Enum.Font.GothamBold
Instance.new("UICorner", GB).CornerRadius = UDim.new(0, 6)

GB.MouseButton1Click:Connect(function()
    if setclipboard then
        setclipboard(GET_KEY_LINK)
        GB.Text = "Скопировано!"
        task.wait(2)
        GB.Text = "Получить ключ"
    end
end)

CB.MouseButton1Click:Connect(function()
    CB.Text = "Проверка..."
    local entered = KB.Text
    if VerifyKey(entered) then
        pcall(function()
            if makefolder and isfolder and not isfolder(FOLDER_NAME) then makefolder(FOLDER_NAME) end
            if writefile then writefile(SAVE_FILE, string.gsub(entered, "%s+", "")) end
        end)
        CB.Text = "Успешно!"
        task.wait(0.3)
        SGui:Destroy()
        StartCheat()
    else
        CB.BackgroundColor3 = Color3.fromRGB(231, 76, 60)
        CB.Text = "Неверный ключ!"
        task.wait(1.2)
        CB.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
        CB.Text = "Проверить"
    end
end)
