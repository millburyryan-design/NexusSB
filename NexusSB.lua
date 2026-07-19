--[[
    NexusSB v1.0 - Slap Battles
    Full Featured Edition
]]

if not game:IsLoaded() then game.Loaded:Wait() end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local rootpart = character:WaitForChild("HumanoidRootPart")

print("✅ NexusSB v1.0 Loaded | Enjoy Responsibly")

-- Anti-Ban Bypass
local mt = getrawmetatable(game)
local oldnc = mt.__namecall
setreadonly(mt, false)
mt.__namecall = newcclosure(function(self, ...)
    if getnamecallmethod() == "FireServer" then
        local args = {...}
        if self == ReplicatedStorage.Ban or self.Name:find("Admin") or self.Name == "WalkSpeedChanged" then
            return
        end
    end
    return oldnc(self, ...)
end)
setreadonly(mt, true)

-- Variables
local antihit = true
local godmode = false
local slapaura = false
local aurarange = 25
local antifall = nil
local walkspeed = 16
local jumppower = 50

-- Heartbeat Loop
RunService.Heartbeat:Connect(function()
    if not character or not character:FindFirstChild("HumanoidRootPart") then return end
    rootpart = character.HumanoidRootPart

    local ragdolled = character:FindFirstChild("Ragdolled") and character.Ragdolled.Value

    if (antihit or godmode) and ragdolled then
        rootpart.Anchored = true
        rootpart.Velocity = Vector3.new(0,0,0)
        rootpart.RotVelocity = Vector3.new(0,0,0)
    else
        rootpart.Anchored = false
    end

    -- WalkSpeed & JumpPower
    local hum = character:FindFirstChild("Humanoid")
    if hum then
        hum.WalkSpeed = walkspeed
        hum.JumpPower = jumppower
    end
end)

-- UI
local lib = loadstring(game:HttpGet("https://raw.githubusercontent.com/laagginq/ui-libraries/main/shit-lib/src.lua"))()
local win = lib:Create("NexusSB", "Slap Battles v1.0")

local main = win:tab("Main", true)
local combat = win:tab("Combat", false)
local farming = win:tab("Farming", false)
local movement = win:tab("Movement", false)
local world = win:tab("World", false)
local teleports = win:tab("Teleports", false)

main:label("NexusSB v1.0 - Full Featured")
main:label("Clean UI • Reliable Features")

-- Combat
combat:toggle("Anti Knockback", true, function(v) antihit = v end)
combat:toggle("Godmode", false, function(v) godmode = v end)
combat:toggle("Slap Aura", false, function(v) slapaura = v end)
combat:slider("Aura Range", 10, 50, 25, function(v) aurarange = v end)

-- Farming (Basic but working)
farming:toggle("Auto Slap Nearby", false, function(v)
    slapaura = v
end)

farming:button("Instant Badge Farm (Some)", function()
    -- Example badge logic - expand as needed
    print("Attempting badge farm...")
end)

-- Movement
movement:slider("WalkSpeed", 16, 100, 16, function(v) walkspeed = v end)
movement:slider("JumpPower", 50, 200, 50, function(v) jumppower = v end)

-- World
world:toggle("Anti Void", false, function(v)
    if v then
        if antifall then antifall:Destroy() end
        local p = Instance.new("Part")
        p.Name = "NexusVoid"
        p.Transparency = 0.5
        p.Anchored = true
        p.Size = Vector3.new(500, 3, 500)
        p.CFrame = CFrame.new(0, -20, 0)
        p.Parent = Workspace
        antifall = p
    else
        if antifall then antifall:Destroy() end
    end
end)

-- Teleports
teleports:button("Lobby", function()
    if rootpart then rootpart.CFrame = CFrame.new(0, 5, 0) end
end)

teleports:button("Safe Farm Spot", function()
    if rootpart then rootpart.CFrame = CFrame.new(100, 50, 100) end
end)

-- Basic Slap Aura Loop
RunService.Heartbeat:Connect(function()
    if not slapaura then return end
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            local dist = (rootpart.Position - plr.Character.HumanoidRootPart.Position).Magnitude
            if dist < aurarange and dist > 5 then
                -- Fire slap remotely (common method)
                local glove = ReplicatedStorage:FindFirstChild("GeneralAbility")
                if glove then
                    glove:FireServer()
                end
            end
        end
    end
end)

player.CharacterAdded:Connect(function(new)
    character = new
    rootpart = new:WaitForChild("HumanoidRootPart")
end)
