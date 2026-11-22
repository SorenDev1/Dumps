-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local GameReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "game-reducer").GameReducer
local Entity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity").Entity
local GamePlayerNametag = RuntimeLib.import(script, script.Parent, "game-player-nametag").GamePlayerNametag

return function(_) -- line: 14
    -- upvalues: default (copy), Maid (copy), src (copy), StoreProvider (copy), src2 (copy), ReplicatedStorage (copy), Workspace (copy), GameReducer (copy), Entity (copy), GamePlayerNametag (copy)
    local v1 = Maid.new()
    local v2 = src2.Store.new(src2.combineReducers({
        Game = GameReducer
    }), {
        Game = {
            myTeam = nil
        }
    })
    local BaseR15Rig = ReplicatedStorage.Assets:FindFirstChild("BaseR15Rig")

    if if BaseR15Rig == nil then BaseR15Rig else BaseR15Rig:IsA("Model") then
        local clone = BaseR15Rig:Clone()

        clone.Name = "GameNametagDummy"
        clone.PrimaryPart.Anchored = true
        clone.Parent = Workspace

        local v3 = Entity.new(clone)

        v3:hideLobbyDisplayName()
        v3:setHealth(150)
        v3:setBaseMaxHealth(150)
        v1:GiveTask(function() -- line: 42
            -- upvalues: clone (copy)
            clone:Destroy()
        end)

        local v4 = src.mount(src.createElement(StoreProvider, {
            store = v2
        }, {
            src.createElement(GamePlayerNametag, {
                AppId = "GameNametag",
                EntityInstance = clone
            })
        }), clone)

        v1:GiveTask(function() -- line: 53
            -- upvalues: v4 (copy), src (copy)
            src.unmount(v4)
        end)

        return function() -- line: 56
            -- upvalues: v1 (copy)
            v1:DoCleaning()
        end
    end

    default.Warn("[GameNametagStory] ReplicatedStorage.Assets.BaseR15Rig is unavailable.")

    return function() -- line: 30
        -- upvalues: v1 (copy)
        return v1:DoCleaning()
    end
end
