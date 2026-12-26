-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local Entity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity").Entity
local NameTag = RuntimeLib.import(script, script.Parent, "nametag").NameTag

return function(_) -- line: 10
    -- upvalues: default (copy), src (copy), ReplicatedStorage (copy), Workspace (copy), Entity (copy), NameTag (copy)
    local BaseR15Rig = ReplicatedStorage.Assets:FindFirstChild("BaseR15Rig")

    if if BaseR15Rig == nil then BaseR15Rig else BaseR15Rig:IsA("Model") then
        local clone = BaseR15Rig:Clone()

        clone.Name = "NametagDummy"
        clone.PrimaryPart.Anchored = true
        clone.Parent = Workspace

        local v1 = Entity.new(clone)

        v1:hideLobbyDisplayName()
        v1:setHealth(150)
        v1:setBaseMaxHealth(150)

        local v2 = src.mount(src.createElement(NameTag, {
            EntityInstance = clone
        }), clone)

        return function() -- line: 31
            -- upvalues: clone (copy), v2 (copy), src (copy)
            src.unmount(v2)
            clone:Destroy()
        end
    end

    default.Warn("[NametagStory] ReplicatedStorage.Assets.BaseR15Rig is unavailable")

    return nil
end
