-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ResetTime = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ResetTime
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local OneForAllUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "one-for-all", "one-for-all-util").OneForAllUtil
local OneForAllBoard = RuntimeLib.import(script, script.Parent, "one-for-all-board").OneForAllBoard

return function(_) -- line: 10
    -- upvalues: ResetTime (copy), src (copy), ReplicatedStorage (copy), Workspace (copy), OneForAllUtil (copy), OneForAllBoard (copy)
    local _ = {
        DisplayName = "OnlyTwentyCharacters"
    }
    local clone = ReplicatedStorage.Assets.BaseR15Rig:Clone()

    clone.PrimaryPart.Anchored = true
    clone.Name = "ONE_FOR_ALL_ADORNEE"
    clone.Parent = Workspace
    clone:PivotTo(CFrame.new(30.913, 306.437, 469.703))

    local v1 = ResetTime.new(OneForAllUtil.getCurrTimestamp())
    local v2 = OneForAllUtil.pickRandomKit()
    local v3 = v1:getNextResetTime(OneForAllUtil.pickInterval)
    local v4 = src.mount(src.createElement(OneForAllBoard, {
        Adornee = clone.PrimaryPart,
        BedwarsKit = v2,
        EndTime = v3
    }), clone)

    return function() -- line: 28
        -- upvalues: clone (copy), v4 (copy), src (copy)
        clone:Destroy()
        src.unmount(v4)
    end
end
