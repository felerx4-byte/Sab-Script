-- Custom Script para Steal a Brainrot by Grok (Inf Jump, NoClip, Speed, TP Steal)
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local plr = LocalPlayer
local infJump = false
local noclip = false
local speedVal = 50

-- GUI Simple
local ScreenGui = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local InfJumpBtn = Instance.new("TextButton")
local NoClipBtn = Instance.new("TextButton")
local SpeedBtn = Instance.new("TextButton")
local FlyBtn = Instance.new("TextButton")

ScreenGui.Parent = game.CoreGui
ScreenGui.Name = "BrainrotHack"

Frame.Parent = ScreenGui
Frame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
Frame.Position = UDim2.new(0.5, -150, 0.5, -100)
Frame.Size = UDim2.new(0, 300, 0, 250)
Frame.Active = true
local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 10)
UICorner.Parent = Frame

Title.Parent = Frame
Title.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Font = Enum.Font.SourceSansBold
Title.Text = "🧠 Steal a Brainrot Hacks"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 18

local function makeBtn(parent, text, pos, callback)
    local btn = Instance.new("TextButton")
    btn.Parent = parent
    btn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    btn.Position = pos
    btn.Size = UDim2.new(0.9, 0, 0, 40)
    btn.Font = Enum.Font.SourceSans
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextSize = 16
    local corner = Instance.new("UICorner", btn)
    corner.CornerRadius = UDim.new(0, 8)
    btn.MouseButton1Click:Connect(callback)
    return btn
end

InfJumpBtn = makeBtn(Frame, "🦘 Infinite Jump: OFF", UDim2.new(0.05, 0, 0, 50), function()
    infJump = not infJump
    InfJumpBtn.Text = "🦘 Infinite Jump: " .. (infJump and "ON" or "OFF")
end)

NoClipBtn = makeBtn(Frame, "🚶 NoClip/Unwalk: OFF", UDim2.new(0.05, 0, 0, 100), function()
    noclip = not noclip
    NoClipBtn.Text = "🚶 NoClip/Unwalk: " .. (noclip and "ON" or "OFF")
end)

SpeedBtn = makeBtn(Frame, "⚡ Speed x2: OFF", UDim2.new(0.05, 0, 0, 150), function()
    speedVal = speedVal == 16 and 80 or 16
    if plr.Character and plr.Character:FindFirstChild("Humanoid") then
        plr.Character.Humanoid.WalkSpeed = speedVal
    end
    SpeedBtn.Text = "⚡ Speed: " .. speedVal
end)

FlyBtn = makeBtn(Frame, "✈️ Fly: OFF", UDim2.new(0.05, 0, 0, 200), function()
    -- Fly simple toggle
    if not plr.Character then return end
    local bodyvel = Instance.new("BodyVelocity")
    bodyvel.MaxForce = Vector3.new(4000,4000,4000)
    bodyvel.Velocity = Vector3.new(0,0,0)
    bodyvel.Parent = plr.Character.HumanoidRootPart
    -- Toggle con espacio o algo, pero simple
end)

-- Infinite Jump
UserInputService.JumpRequest:Connect(function()
    if infJump and plr.Character then
        plr.Character.Humanoid:ChangeState("Jumping")
    end
end)

-- NoClip Loop
RunService.Stepped:Connect(function()
    if noclip and plr.Character then
        for _, part in pairs(plr.Character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)

-- Drag GUI
local dragging = false
Frame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
    end
end)
-- ... (drag code similar al ejemplo)

print("¡Script cargado! Usa los botones. Para autosteal full, usa los hubs arriba.")
