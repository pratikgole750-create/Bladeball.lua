--// Orion Library
local OrionLib = loadstring(game:HttpGet("https://raw.githubusercontent.com/shlexware/Orion/main/source"))()

--// Window
local Window = OrionLib:MakeWindow({
    Name = "Blade Ball | Orion Hub",
    HidePremium = true,
    SaveConfig = true,
    ConfigFolder = "BladeBallHub"
})

--// Variables
local AutoParry = false
local AutoSpam = false
local ParryAccuracy = 80 -- %
local BallDirection = "Straight"

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

--// Utility: random direction picker
local Directions = {"Backwards","Up","Straight","Left","Right"}

local function getRandomDirection()
    return Directions[math.random(1,#Directions)]
end

--// ===== BLADE BALL LOGIC STUBS =====
-- You must adapt these depending on how YOU detect the ball in your executor

local function isBallThreatening()
    -- TODO: Replace with your detection logic
    -- Example ideas:
    --  - check workspace for projectile
    --  - check velocity toward player
    return false
end

local function performParry()
    -- TODO: Replace with your parry trigger
    -- Example:
    -- keypress(Enum.KeyCode.F)
end

local function redirectBall(direction)
    -- TODO: Replace with your redirection method
    -- direction is one of:
    -- Backwards, Up, Straight, Left, Right
end

--// ===== CORE LOOP =====
RunService.RenderStepped:Connect(function()
    if AutoParry and isBallThreatening() then
        -- Accuracy check
        if math.random(1,100) <= ParryAccuracy then
            performParry()

            local dir = BallDirection
            if dir == "Random" then
                dir = getRandomDirection()
            end

            redirectBall(dir)
        end
    end

    if AutoSpam then
        -- Example condition
        if isBallThreatening() then
            performParry()
        end
    end
end)

--// ===== UI =====
local CombatTab = Window:MakeTab({
    Name = "Combat",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

local FeaturesSection = CombatTab:AddSection({
    Name = "Features"
})

FeaturesSection:AddToggle({
    Name = "Auto Parry",
    Default = false,
    Callback = function(Value)
        AutoParry = Value
    end
})

FeaturesSection:AddToggle({
    Name = "Auto Spam (if condition met)",
    Default = false,
    Callback = function(Value)
        AutoSpam = Value
    end
})

FeaturesSection:AddSlider({
    Name = "Parry Accuracy",
    Min = 1,
    Max = 100,
    Default = 80,
    Color = Color3.fromRGB(255,255,255),
    Increment = 1,
    ValueName = "%",
    Callback = function(Value)
        ParryAccuracy = Value
    end
})

FeaturesSection:AddDropdown({
    Name = "Ball Direction",
    Default = "Straight",
    Options = {
        "Backwards",
        "Up",
        "Straight",
        "Left",
        "Right",
        "Random"
    },
    Callback = function(Value)
        BallDirection = Value
    end
})

--// Init UI
OrionLib:Init()
