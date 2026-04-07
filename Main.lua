-- QUEEN BEE'S ULTIMATE CHAOS-STEALTH 🐝
-- Optimized for Universal Mobile (Phone/Tablet)
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer
local camera = workspace.CurrentCamera

-- [GUI SETUP]
local sg = Instance.new("ScreenGui")
sg.Name = "QB_Chaos_Universal_V2"
sg.ResetOnSpawn = false
sg.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
-- Scaled Size for Phones (using Scale instead of just Offset)
frame.Size = UDim2.new(0, 300, 0, 500) 
frame.Position = UDim2.new(0.5, -150, 0.5, -250)
frame.BackgroundColor3 = Color3.fromRGB(12, 10, 18)
frame.Active = true
frame.Draggable = true
frame.Parent = sg

local corner = Instance.new("UICorner", frame)
corner.CornerRadius = UDim.new(0, 10)

local stroke = Instance.new("UIStroke", frame)
stroke.Color = Color3.fromRGB(255, 140, 0)
stroke.Thickness = 2

-- [MOBILE TOUCH FIX: GET 3D POSITION]
local function getTouchPoint()
    local mousePos = UIS:GetMouseLocation()
    local unitRay = camera:ScreenPointToRay(mousePos.X, mousePos.Y)
    local ray = Ray.new(unitRay.Origin, unitRay.Direction * 1000)
    local hitPart, hitPos = workspace:FindPartOnRay(ray, player.Character)
    return hitPart, hitPos
end

-- [LOGGING SYSTEM]
local logScroll = Instance.new("ScrollingFrame")
logScroll.Size = UDim2.new(1, -20, 0, 80)
logScroll.Position = UDim2.new(0, 10, 1, -90)
logScroll.BackgroundColor3 = Color3.fromRGB(5, 5, 8)
logScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
logScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
logScroll.ScrollBarThickness = 2
logScroll.Parent = frame

local logLayout = Instance.new("UIListLayout", logScroll)
logLayout.Padding = UDim.new(0, 2)

local function addLog(txt, col)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, 0, 0, 16)
    l.Text = " 🐝 " .. txt
    l.TextColor3 = col or Color3.new(1,1,1)
    l.TextSize = 10
    l.Font = Enum.Font.Gotham
    l.BackgroundTransparency = 1
    l.Parent = logScroll
end

-- [THE STEALTH SCANNER]
local function fireChaos(remoteName, extraArg)
    local target = ReplicatedStorage:FindFirstChild(remoteName, true) -- Recursive Search
    
    if target then
        local hitT, tPos = getTouchPoint()
        
        if target:IsA("RemoteFunction") then
            task.spawn(function() target:InvokeServer(hitT, tPos, extraArg) end)
            addLog("Invoked: " .. remoteName, Color3.new(0, 0.7, 1))
        elseif target:IsA("RemoteEvent") then
            target:FireServer(hitT, tPos, extraArg)
            addLog("Fired: " .. remoteName, Color3.new(0, 1, 0.5))
        end
    else
        addLog("Missing: " .. remoteName, Color3.new(1, 0, 0))
    end
end

-- [SECTIONS]
local function createLabel(txt, y)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, -20, 0, 20)
    l.Position = UDim2.new(0, 10, 0, y)
    l.Text = "— " .. txt
    l.TextColor3 = Color3.fromRGB(255, 140, 0)
    l.Font = Enum.Font.GothamBold
    l.TextSize = 11
    l.BackgroundTransparency = 1
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = frame
end

-- [ULTIMATES]
createLabel("ULTIMATES", 40)
local ults = {
    {n = "Mitena", r = "MitenaUltimateEvent"},
    {n = "Amihan", r = "AmihanUltimateEvent"},
    {n = "Minea", r = "MineaUltimateEvent"}
}

for i, ab in pairs(ults) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 85, 0, 35)
    btn.Position = UDim2.new(0, 10 + (i-1)*92, 0, 65)
    btn.Text = ab.n
    btn.BackgroundColor3 = Color3.fromRGB(30, 20, 45)
    btn.TextColor3 = Color3.new(1,1,1)
    btn.Font = Enum.Font.GothamBold; btn.TextSize = 10
    btn.Parent = frame
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)
    btn.MouseButton1Click:Connect(function() fireChaos(ab.r) end)
end

-- [BEAM POWERS]
createLabel("BEAM LIST", 115)
local beams = {"Dark Beam", "Light Beam", "Air Beam", "Dust Beam", "Fire Beam", "Water Beam"}
for i, bName in pairs(beams) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 135, 0, 32)
    local col = (i-1)%2
    local row = math.floor((i-1)/2)
    btn.Position = UDim2.new(0, 10 + (col*145), 0, 140 + (row*38))
    btn.Text = "✨ " .. bName
    btn.BackgroundColor3 = Color3.fromRGB(20, 30, 40)
    btn.TextColor3 = Color3.fromRGB(150, 230, 255)
    btn.Font = Enum.Font.Gotham; btn.TextSize = 10
    btn.Parent = frame
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)
    btn.MouseButton1Click:Connect(function() fireChaos("BeamEvent", bName) end)
end

-- [ITEM GIVE BOX]
createLabel("GIVE ITEM", 260)
local box = Instance.new("TextBox")
box.Size = UDim2.new(1, -80, 0, 35)
box.Position = UDim2.new(0, 10, 0, 285)
box.PlaceholderText = "Tool Name..."
box.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
box.TextColor3 = Color3.new(1,1,1)
box.Parent = frame
Instance.new("UICorner", box)

local get = Instance.new("TextButton")
get.Size = UDim2.new(0, 60, 0, 35)
get.Position = UDim2.new(1, -65, 0, 285)
get.Text = "GET"
get.BackgroundColor3 = Color3.fromRGB(0, 100, 50)
get.TextColor3 = Color3.new(1,1,1)
get.Parent = frame
Instance.new("UICorner", get)

get.MouseButton1Click:Connect(function()
    local t = ReplicatedStorage:FindFirstChild(box.Text, true)
    if t and t:IsA("Tool") then
        t:Clone().Parent = player.Backpack
        addLog("Gave: " .. t.Name, Color3.new(1, 1, 0))
    else
        addLog("Tool Not Found", Color3.new(1, 0, 0))
    end
end)

-- [EXIT / CLOSE]
local ex = Instance.new("TextButton")
ex.Size = UDim2.new(0, 30, 0, 30)
ex.Position = UDim2.new(1, -35, 0, 5)
ex.Text = "X"
ex.BackgroundColor3 = Color3.new(0.7, 0, 0)
ex.TextColor3 = Color3.new(1,1,1)
ex.Parent = frame
Instance.new("UICorner", ex).CornerRadius = UDim.new(1, 0)
ex.MouseButton1Click:Connect(function() sg:Destroy() end)

addLog("Queen Bee Loaded - Universal Mobile", Color3.new(0, 0.8, 1))
