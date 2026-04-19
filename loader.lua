local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local lp = Players.LocalPlayer

-- 1. DATA (Location 1 - 20)
local PuzzleLocations = {
    ["Location 1"] = CFrame.new(55.5102158, 4.07713604, -366.637573, 0.952320814, -8.88428673e-08, -0.305098414, 9.07057469e-08, 1, -8.06919598e-09, 0.305098414, -1.99897165e-08, 0.952320814),
    ["Location 2"] = CFrame.new(267.874451, 94.8147888, -310.659149, 0.793476462, -7.24084421e-12, -0.608600974, -1.37631642e-11, 1, -2.98415424e-11, 0.608600974, 3.20548345e-11, 0.793476462),
    ["Location 3"] = CFrame.new(-783.344055, 16.4144039, -295.198547, 0.580341935, -5.33503552e-08, 0.814372897, 8.64615188e-08, 1, 3.89638322e-09, -0.814372897, 6.81506833e-08, 0.580341935),
    ["Location 4"] = CFrame.new(-698.872498, 32.9785042, -524.497925, 0.9896366, -5.1331444e-08, -0.143594712, 5.03080813e-08, 1, -1.07575309e-08, 0.143594712, 3.42207196e-09, 0.9896366),
    ["Location 5"] = CFrame.new(-495.35495, 3.16694736, -1106.51074, -0.49034518, -4.38759562e-09, 0.871528327, -4.46252413e-09, 1, 2.52363419e-09, -0.871528327, -2.65176414e-09, -0.49034518),
    ["Location 6"] = CFrame.new(1787.12109, 144.687363, -89.4914932, -0.981108963, -1.80464887e-09, 0.193455905, 6.92420254e-09, 1, 4.4444473e-08, -0.193455905, 4.49444002e-08, -0.981108963),
    ["Location 7"] = CFrame.new(1408.45178, 192.029892, 580.86615, -0.660555422, -4.15148271e-08, 0.750777304, -7.91305794e-08, 1, -1.43255656e-08, -0.750777304, -6.8872275e-08, -0.660555422),
    ["Location 8"] = CFrame.new(-589.510254, 4.53386593, 930.27124, -0.752952754, 1.63134644e-08, 0.658074558, -4.19659081e-08, 1, -7.28060527e-08, -0.658074558, -8.24362161e-08, -0.752952754),
    ["Location 9"] = CFrame.new(-826.156433, 55.3478355, 1179.01526, 0.472245783, 7.03474825e-08, 0.881466925, -5.37771321e-08, 1, -5.09961957e-08, -0.881466925, -2.3320025e-08, 0.472245783),
    ["Location 10"] = CFrame.new(628.079285, 72.5520782, -2382.73535, -0.691976428, 6.91257385e-10, 0.721920133, 2.418588e-09, 1, 1.36074385e-09, -0.721920133, 2.6876299e-09, -0.691976428),
    ["Location 11"] = CFrame.new(647.366638, 210.439804, -2129.8728, -0.706428289, -2.27497599e-09, -0.707784653, -3.9115438e-08, 1, 3.58262575e-08, 0.707784653, 5.29939861e-08, -0.706428289),
    ["Location 12"] = CFrame.new(-1114.1543, 16.1503468, 150.980667, 0.180433914, -1.96115248e-08, 0.983587086, -7.90538124e-09, 1, 2.13889777e-08, -0.983587086, -1.16349286e-08, 0.180433914),
    ["Location 13"] = CFrame.new(-1428.90466, 6.40209961, 404.707336, 0.874087095, 3.61343599e-09, 0.485769212, -2.77846568e-09, 1, -2.43904896e-09, -0.485769212, 7.822481e-10, 0.874087095),
    ["Location 14"] = CFrame.new(881.022278, 40.7792168, 1286.02588, 0.836154342, -1.45429677e-08, 0.54849422, 1.71878476e-08, 1, 3.12262133e-10, -0.54849422, 9.16633613e-09, 0.836154342),
    ["Location 15"] = CFrame.new(1057.51111, 96.8237, 1480.52893, 0.999658108, -1.00202791e-09, 0.0261471495, 1.64700198e-09, 1, -2.46455514e-08, -0.0261471495, 2.46801903e-08, 0.999658108),
    ["Location 16"] = CFrame.new(-936.016541, 93.9500046, -1218.66956, 0.497692049, 4.8040814e-08, -0.867353797, -2.37571953e-08, 1, 4.17557935e-08, 0.867353797, -1.75633161e-10, 0.497692049),
    ["Location 17"] = CFrame.new(-1572.05042, 41.0742149, -1415.3623, 0.133415475, -3.45812516e-08, -0.991060197, -4.40701591e-08, 1, -4.08258671e-08, 0.991060197, 4.91229848e-08, 0.133415475),
    ["Location 18"] = CFrame.new(-1745.33972, 85.0875168, -749.736389, -0.993551433, -5.71924659e-08, 0.113382496, -5.32711546e-08, 1, 3.76145692e-08, -0.113382496, 3.1331993e-08, -0.993551433),
    ["Location 19"] = CFrame.new(11.7956839, -1.80503392, 2073.28931, 0.999590456, 4.39354402e-08, -0.0286160819, -4.48832864e-08, 1, -3.24804326e-08, 0.0286160819, 3.37515154e-08, 0.999590456),
    ["Location 20"] = CFrame.new(-58.6189995, 9.30875683, 1826.1239, -0.123797655, -1.86899527e-08, -0.992307484, -2.25966357e-08, 1, -1.60157434e-08, 0.992307484, 2.04400994e-08, -0.123797655),
}

local CurrentSpeed = 150
local PART_NAME = "ULOLLLLLLL JORENS"

-- 2. UI CONSTRUCTION
local screenGui = lp:WaitForChild("PlayerGui"):FindFirstChild("RuminLoHUB_TP") or Instance.new("ScreenGui", lp.PlayerGui)
screenGui.Name = "LocationTeleporter"
screenGui.ResetOnSpawn = false

local mainFrame = Instance.new("Frame", screenGui)
mainFrame.Size = UDim2.new(0, 250, 0, 350)
mainFrame.Position = UDim2.new(0.5, -125, 0.5, -175)
mainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
mainFrame.Active = true
mainFrame.Draggable = true
Instance.new("UICorner", mainFrame)

local titleBar = Instance.new("TextLabel", mainFrame)
titleBar.Text = "  ANCIENT FRAGMENTS"
titleBar.Size = UDim2.new(1, 0, 0, 35)
titleBar.BackgroundColor3 = Color3.fromRGB(120, 0, 200)
titleBar.TextColor3 = Color3.new(1, 1, 1)
titleBar.Font = Enum.Font.GothamBold
titleBar.TextXAlignment = Enum.TextXAlignment.Left
Instance.new("UICorner", titleBar)

local speedBox = Instance.new("TextBox", mainFrame)
speedBox.PlaceholderText = "Set Speed (Def: 150)"
speedBox.Size = UDim2.new(0.9, 0, 0, 30)
speedBox.Position = UDim2.new(0.05, 0, 0, 45)
speedBox.BackgroundColor3 = Color3.fromRGB(45, 45, 60)
speedBox.TextColor3 = Color3.new(1, 1, 1)
speedBox.Font = Enum.Font.Gotham
Instance.new("UICorner", speedBox)

speedBox.FocusLost:Connect(function()
    local val = tonumber(speedBox.Text)
    if val then CurrentSpeed = val speedBox.PlaceholderText = "Speed: "..val end
    speedBox.Text = ""
end)

local scrollFrame = Instance.new("ScrollingFrame", mainFrame)
scrollFrame.Position = UDim2.new(0.05, 0, 0, 85)
scrollFrame.Size = UDim2.new(0.9, 0, 0, 250)
scrollFrame.BackgroundTransparency = 1
scrollFrame.ScrollBarThickness = 4
scrollFrame.ScrollBarImageColor3 = Color3.fromRGB(120, 0, 200)

local layout = Instance.new("UIListLayout", scrollFrame)
layout.Padding = UDim.new(0, 5)
layout.HorizontalAlignment = Enum.HorizontalAlignment.Center

-- This makes the CanvasSize update automatically based on buttons
layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    scrollFrame.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 10)
end)

-- 3. AUTO-COLLECT LOGIC
local function TPAndCollect(islandName)
    local char = lp.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local target = PuzzleLocations[islandName]

    if root and target then
        char.Humanoid.Sit = false
        local duration = (root.Position - target.Position).Magnitude / CurrentSpeed
        local tween = TweenService:Create(root, TweenInfo.new(duration, Enum.EasingStyle.Linear), {CFrame = target})
        
        tween.Completed:Connect(function()
            task.wait(1)
            for _, v in pairs(workspace:GetDescendants()) do
                if v.Name == PART_NAME and (v.Position - root.Position).Magnitude < 400 then
                    root.CFrame = v.CFrame
                    if firetouchinterest then
                        firetouchinterest(root, v, 0)
                        firetouchinterest(root, v, 1)
                    end
                    local prompt = v:FindFirstChildWhichIsA("ProximityPrompt", true)
                    if prompt and fireproximityprompt then fireproximityprompt(prompt) end
                    print("Collected piece at " .. islandName)
                    break
                end
            end
        end)
        tween:Play()
    end
end

-- 4. BUTTON GENERATION
local sortedNames = {}
for name in pairs(PuzzleLocations) do
    table.insert(sortedNames, name)
end

table.sort(sortedNames, function(a, b)
    local numA = tonumber(a:match("%d+")) or 0
    local numB = tonumber(b:match("%d+")) or 0
    return numA < numB
end)

for _, name in ipairs(sortedNames) do
    local btn = Instance.new("TextButton", scrollFrame)
    btn.Text = name
    btn.Size = UDim2.new(0.95, 0, 0, 35)
    btn.BackgroundColor3 = Color3.fromRGB(130, 0, 220)
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.Font = Enum.Font.GothamBold
    Instance.new("UICorner", btn)
    
    btn.MouseButton1Click:Connect(function()
        TPAndCollect(name)
    end)
end

-- 5. TOGGLE UI (LeftControl)
UserInputService.InputBegan:Connect(function(input, gp)
    if not gp and input.KeyCode == Enum.KeyCode.LeftControl then
        mainFrame.Visible = not mainFrame.Visible
    end
end)
