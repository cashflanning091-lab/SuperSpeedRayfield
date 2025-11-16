--//========================================================
-- RAYFIELD SUPER SPEED + ABILITIES + KEY SYSTEM + 30 THEMES
-- Made for Zephyr (AL.exe activated)
--========================================================--

-- Load Rayfield
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

-- CONFIG
local CORRECT_KEY = "ZephAccess999"
local SUPER_SPEED = 200
local SUPER_JUMP = 75
local DASH_POWER = 120
local KEY_REQUIRED = true

local Effects = {
    Trails = false,
    FOVWarp = false,
}

local Player = game.Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")
local Camera = workspace.CurrentCamera

-- Respawn update
Player.CharacterAdded:Connect(function(char)
    Character = char
    Humanoid = char:WaitForChild("Humanoid")

    if Effects.Trails then
        local tr = Instance.new("Trail", Character)
        tr.Lifetime = 0.25
        tr.Color = ColorSequence.new(Color3.fromRGB(0,255,255))
    end
end)

-- Rayfield Window
local Window = Rayfield:CreateWindow({
    Name = "Zephyr’s Speed Arsenal",
    LoadingTitle = "Initializing Ability Core",
    LoadingSubtitle = "AL.exe Engaged",
})

Rayfield:Notify({
    Title = "Access Required",
    Content = "Enter your access key in the tab to unlock abilities.",
    Duration = 7
})

--========================================================--
-- KEY SYSTEM
--========================================================--
local KeyTab = Window:CreateTab("🔐 Key System")

KeyTab:CreateInput({
    Name = "Enter Key",
    PlaceholderText = "Type access key...",
    RemoveTextAfterFocusLost = false,
    Callback = function(v)
        if v == CORRECT_KEY then
            KEY_REQUIRED = false
            Rayfield:Notify({
                Title = "ACCESS GRANTED",
                Content = "Welcome, Zephyr.",
                Duration = 5
            })
        else
            Rayfield:Notify({
                Title = "INVALID KEY",
                Content = "Try again.",
                Duration = 5
            })
        end
    end,
})

--========================================================--
-- MOVEMENT TAB
--========================================================--
local MoveTab = Window:CreateTab("⚡ Movement")

MoveTab:CreateToggle({
    Name = "Super Speed",
    CurrentValue = false,
    Flag = "SpeedToggle",
    Callback = function(on)
        if KEY_REQUIRED then return end
        Humanoid.WalkSpeed = on and SUPER_SPEED or 16
    end,
})

MoveTab:CreateSlider({
    Name = "Adjust Speed",
    Range = {16, 500},
    Increment = 1,
    CurrentValue = SUPER_SPEED,
    Callback = function(val)
        if KEY_REQUIRED then return end
        SUPER_SPEED = val
        if Rayfield.Flags["SpeedToggle"].CurrentValue then
            Humanoid.WalkSpeed = val
        end
    end
})

MoveTab:CreateSlider({
    Name = "Jump Power",
    Range = {50, 200},
    Increment = 1,
    CurrentValue = SUPER_JUMP,
    Callback = function(v)
        if KEY_REQUIRED then return end
        SUPER_JUMP = v
        Humanoid.JumpPower = v
    end,
})

--========================================================--
-- ABILITIES TAB
--========================================================--
local AbilitiesTab = Window:CreateTab("✨ Abilities")

AbilitiesTab:CreateToggle({
    Name = "Speed Trails",
    CurrentValue = false,
    Callback = function(on)
        if KEY_REQUIRED then return end
        Effects.Trails = on

        if on then
            local tr = Instance.new("Trail", Character)
            tr.Lifetime = 0.25
            tr.Color = ColorSequence.new(Color3.fromRGB(0,255,255))
        else
            for _,v in pairs(Character:GetChildren()) do
                if v:IsA("Trail") then v:Destroy() end
            end
        end
    end
})

AbilitiesTab:CreateToggle({
    Name = "FOV Warp",
    CurrentValue = false,
    Callback = function(on)
        if KEY_REQUIRED then return end
        Effects.FOVWarp = on
        Camera.FieldOfView = on and 90 or 70
    end
})

AbilitiesTab:CreateKeybind({
    Name = "Dash Key",
    CurrentValue = Enum.KeyCode.E,
    HoldToInteract = false,
    Callback = function()
        if KEY_REQUIRED then return end
        local root = Character:WaitForChild("HumanoidRootPart")
        local bv = Instance.new("BodyVelocity", root)
        bv.MaxForce = Vector3.new(1e5,1e5,1e5)
        bv.Velocity = root.CFrame.LookVector * DASH_POWER
        game:GetService("Debris"):AddItem(bv, 0.2)
    end,
})

AbilitiesTab:CreateButton({
    Name = "Flash Step (Teleport Forward)",
    Callback = function()
        if KEY_REQUIRED then return end
        local root = Character:WaitForChild("HumanoidRootPart")
        root.CFrame = root.CFrame * CFrame.new(0,0,-30)
    end,
})

AbilitiesTab:CreateButton({
    Name = "Play Sonic Speed Sound",
    Callback = function()
        if KEY_REQUIRED then return end
        local s = Instance.new("Sound", Character)
        s.SoundId = "rbxassetid://138248826"
        s.Volume = 2
        s:Play()
        game:GetService("Debris"):AddItem(s, 3)
    end,
})

--========================================================--
-- THEME TAB (30+ THEMES)
--========================================================--

local ThemeTab = Window:CreateTab("🎨 Themes")

local Themes = {
    ["Aqua"] = {Primary = Color3.fromRGB(0,255,255), Secondary = Color3.fromRGB(0,170,255)},
    ["Blood Red"] = {Primary = Color3.fromRGB(200,0,0), Secondary = Color3.fromRGB(120,0,0)},
    ["Shadow"] = {Primary = Color3.fromRGB(30,30,30), Secondary = Color3.fromRGB(10,10,10)},
    ["Midnight"] = {Primary = Color3.fromRGB(5,5,40), Secondary = Color3.fromRGB(20,20,60)},
    ["Sunset"] = {Primary = Color3.fromRGB(255,130,60), Secondary = Color3.fromRGB(255,80,40)},
    ["Lime"] = {Primary = Color3.fromRGB(0,255,0), Secondary = Color3.fromRGB(0,150,0)},
    ["Violet"] = {Primary = Color3.fromRGB(120,60,255), Secondary = Color3.fromRGB(90,30,200)},
    ["Galaxy"] = {Primary = Color3.fromRGB(100,0,180), Secondary = Color3.fromRGB(40,0,80)},
    ["Ocean"] = {Primary = Color3.fromRGB(0,100,255), Secondary = Color3.fromRGB(0,50,150)},
    ["Cotton Candy"] = {Primary = Color3.fromRGB(255,120,255), Secondary = Color3.fromRGB(255,90,200)},
    ["Gold"] = {Primary = Color3.fromRGB(255,215,0), Secondary = Color3.fromRGB(180,150,0)},
    ["Silver"] = {Primary = Color3.fromRGB(180,180,180), Secondary = Color3.fromRGB(120,120,120)},
    ["Mint"] = {Primary = Color3.fromRGB(120,255,200), Secondary = Color3.fromRGB(80,200,150)},
    ["Cyber Blue"] = {Primary = Color3.fromRGB(0,150,255), Secondary = Color3.fromRGB(0,80,150)},
    ["Magenta"] = {Primary = Color3.fromRGB(255,0,255), Secondary = Color3.fromRGB(150,0,150)},
    ["Inferno"] = {Primary = Color3.fromRGB(255,40,0), Secondary = Color3.fromRGB(150,20,0)},
    ["Toxic"] = {Primary = Color3.fromRGB(140,255,0), Secondary = Color3.fromRGB(90,150,0)},
    ["Crystal"] = {Primary = Color3.fromRGB(200,255,255), Secondary = Color3.fromRGB(150,220,255)},
    ["Steel"] = {Primary = Color3.fromRGB(90,90,90), Secondary = Color3.fromRGB(50,50,50)},
    ["Ruby"] = {Primary = Color3.fromRGB(255,30,80), Secondary = Color3.fromRGB(150,20,50)},
    ["Sapphire"] = {Primary = Color3.fromRGB(30,80,255), Secondary = Color3.fromRGB(20,40,150)},
    ["Emerald"] = {Primary = Color3.fromRGB(0,255,100), Secondary = Color3.fromRGB(0,150,60)},
    ["Cobalt"] = {Primary = Color3.fromRGB(0,80,255), Secondary = Color3.fromRGB(0,40,140)},
    ["Nebula"] = {Primary = Color3.fromRGB(150,0,200), Secondary = Color3.fromRGB(50,0,100)},
    ["Lavender"] = {Primary = Color3.fromRGB(200,160,255), Secondary = Color3.fromRGB(150,100,200)},
    ["Rose"] = {Primary = Color3.fromRGB(255,100,140), Secondary = Color3.fromRGB(200,70,110)},
    ["Blizzard"] = {Primary = Color3.fromRGB(180,220,255), Secondary = Color3.fromRGB(120,160,255)},
    ["Sandstorm"] = {Primary = Color3.fromRGB(255,220,140), Secondary = Color3.fromRGB(200,160,80)},
    ["Abyss"] = {Primary = Color3.fromRGB(10,0,20), Secondary = Color3.fromRGB(5,0,10)},
    ["Pure White"] = {Primary = Color3.fromRGB(255,255,255), Secondary = Color3.fromRGB(220,220,220)},
    ["Onyx"] = {Primary = Color3.fromRGB(0,0,0), Secondary = Color3.fromRGB(40,40,40)},
    ["Frostbite"] = {Primary = Color3.fromRGB(140,180,255), Secondary = Color3.fromRGB(80,120,200)},
    ["Blush"] = {Primary = Color3.fromRGB(255,170,200), Secondary = Color3.fromRGB(230,120,160)},
}

local themeNames = {}
for name,_ in pairs(Themes) do table.insert(themeNames, name) end
table.sort(themeNames)

ThemeTab:CreateDropdown({
    Name = "Choose Theme",
    Options = themeNames,
    CurrentOption = "Aqua",
    MultipleOptions = false,
    Callback = function(theme)
        local t = Themes[theme]
        if not t then return end

        Rayfield:SetTheme({
            TextColor = Color3.fromRGB(255,255,255),
            Background = t.Secondary,
            Topbar = t.Primary,
            Shadow = Color3.fromRGB(0,0,0),
            Notification = t.Primary
        })

        Rayfield:Notify({
            Title = "Theme
