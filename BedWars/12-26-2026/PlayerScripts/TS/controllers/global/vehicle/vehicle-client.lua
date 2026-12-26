-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local t1 = {}

function t1.constructor(p1, p2) -- line: 9
    p1.vehicleModel = p2
    p1.enginePowerRatio = 0
end

function t1.onEnable(_) -- line: 13
end

function t1.enable(p4, p5) -- line: 15
    -- upvalues: Maid (copy), Players (copy), default (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:FindFirstChild("Humanoid")
    end

    if not Character then
        return nil
    end

    local v1 = Maid.new()

    v1:GiveTask(function() -- line: 25
        -- upvalues: p4 (copy)
        p4:onDisable()
    end)
    v1:GiveTask(p5:GetPropertyChangedSignal("Occupant"):Connect(function() -- line: 28
        -- upvalues: p5 (copy), Character (ref), v1 (copy)
        if p5.Occupant == nil or p5.Occupant ~= Character then
            v1:DoCleaning()
        end
    end))

    local v3 = true

    v1:GiveTask(function() -- line: 35
        -- upvalues: v3 (ref)
        v3 = false
    end)
    task.spawn(function() -- line: 38
        -- upvalues: p4 (copy), v3 (ref), default (copy)
        local SetEnginePower = default.Client:GetNamespace("Vehicle"):Get("SetEnginePower")
        local n1 = -1

        while true do
            local v4 = task.wait(0.1)

            if v4 ~= 0 and v4 == v4 then
                v4 = v4 and v3
            end

            if v4 ~= 0 and v4 == v4 and v4 then
                task.spawn(function() -- line: 49
                    -- upvalues: SetEnginePower (copy), n1 (ref), p4 (copy)
                    if n1 ~= p4.enginePowerRatio then
                        n1 = p4.enginePowerRatio
                        SetEnginePower:SendToServer(p4.vehicleModel, p4.enginePowerRatio)
                    end
                end)
                continue
            end

            break
        end
    end)
end

function t1.onDisable(_) -- line: 58
end

function t1.setEnginePowerRatio(p7, p8) -- line: 60
    p7.enginePowerRatio = p8
end

return {
    VehicleClient = t1
}
