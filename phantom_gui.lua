-- Phantom Troll GUI - Natural Disaster Survival
-- Client-side fun GUI

if not game:IsLoaded() then
    game.Loaded:Wait()
end

local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()

-- ===== CONFIG =====
local IMAGE_ID = "rbxassetid://93795524222191"
local LAUGH_ID = "rbxassetid://138081500" -- risa meme

-- ===== SONIDO =====
local sound = Instance.new("Sound")
sound.Parent = workspace
sound.SoundId = LAUGH_ID
sound.Volume = 4
sound.Looped = true

-- ===== GUI =====
local gui = Instance.new("ScreenGui")
gui.Name = "PhantomGUI"
gui.Parent = game.CoreGui

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0, 230, 0, 340)
frame.Position = UDim2.new(0, 20, 0.5, -170)
frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
frame.BorderSizePixel = 0
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 14)

local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1,0,0,40)
title.BackgroundTransparency = 1
title.Text = "👻 Phantom GUI"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextSize = 18

-- ===== BOTONES =====
local function createButton(text, y, callback)
    local btn = Instance.new("TextButton", frame)
    btn.Size = UDim2.new(0.9,0,0,32)
    btn.Position = UDim2.new(0.05,0,0,y)
    btn.Text = text
    btn.BackgroundColor3 = Color3.fromRGB(60,60,60)
    btn.TextColor3 = Color3.new(1,1,1)
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 14
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0,8)
    btn.MouseButton1Click:Connect(callback)
end

-- ===== ANUNCIO =====
createButton("Anuncio 👀", 50, function()
    game.StarterGui:SetCore("SendNotification", {
        Title = "⚠ WARNING",
        Text = "Phantom is here",
        Duration = 4
    })
end)

-- ===== RISA =====
createButton("Risa troll 😂", 90, function()
    if not sound.IsPlaying then
        sound:Play()
    end
end)

createButton("Silenciar 🔇", 130, function()
    sound:Stop()
end)

-- ===== CIELO =====
local sky
createButton("Cielo terror 🌌", 170, function()
    if sky then sky:Destroy() end
    sky = Instance.new("Sky", game.Lighting)
    sky.SkyboxBk = 937955242221
    sky.SkyboxDn = 937955242221
    sky.SkyboxFt = 937955242221
    sky.SkyboxLf = 937955242221
    sky.SkyboxRt = 937955242221
    sky.SkyboxUp = 937955242221
end)

-- ===== RESET =====
createButton("Reset 🔄", 210, function()
    if sky then
        sky:Destroy()
        sky = nil
    end
    sound:Stop()
end)

-- ===== CERRAR GUI =====
createButton("Cerrar ❌", 250, function()
    sound:Stop()
    gui:Destroy()
end)
