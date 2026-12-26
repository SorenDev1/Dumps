-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local MurderBedState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "murderer", "murderer-costants").MurderBedState
local MurderBed = RuntimeLib.import(script, script.Parent, "murder-bed-progress").MurderBed

return function(p1) -- line: 10
    -- upvalues: Maid (copy), src (copy), ReplicatedStorage (copy), Workspace (copy), MurderBedState (copy), MurderBed (copy)
    local v1 = Maid.new()
    local clone = ReplicatedStorage.Assets.Misc.Bed_Red:Clone()

    clone.Parent = Workspace
    v1:GiveTask(function() -- line: 14
        -- upvalues: clone (copy)
        clone:Destroy()
    end)

    local v2 = src.mount(src.createElement(MurderBed, {
        BedStage = 1,
        Progress = 1,
        Adornee = clone,
        BedState = MurderBedState.IDLE
    }), p1)

    return function() -- line: 23
        -- upvalues: v1 (copy), v2 (copy), src (copy)
        src.unmount(v2)
        v1:DoCleaning()
    end
end
