local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local AutoParry = true
local ParryDistance = 12
local Cooldown = 0.5
local LastParry = 0

local function doParry()
    local char = LocalPlayer.Character
    if not char then return end

    local tool = char:FindFirstChildOfClass("Tool")
    if tool then
        tool:Activate()
    end
end

while task.wait(0.1) do
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")

    if AutoParry and hrp then
        for _, v in pairs(Players:GetPlayers()) do
            if v ~= LocalPlayer and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
                local enemyHRP = v.Character.HumanoidRootPart
                local dist = (hrp.Position - enemyHRP.Position).Magnitude

                if dist <= ParryDistance and tick() - LastParry >= Cooldown then
                    LastParry = tick()
                    doParry()
                end
            end
        end
    end
end
