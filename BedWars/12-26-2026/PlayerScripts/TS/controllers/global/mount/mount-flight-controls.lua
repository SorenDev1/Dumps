-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local bindUpControls, bindDownControls
local t1 = {}

function t1.bindUpDownControls() -- line: 27
    -- upvalues: Maid (copy), bindUpControls (ref), bindDownControls (ref)
    local v1 = Maid.new()
    local v2 = bindUpControls()
    local v3 = bindDownControls()

    v1:GiveTask(v2.bindActionMaid)
    v1:GiveTask(v3.bindActionMaid)

    return {
        bindActionMaid = v1,
        shouldFlyUpRef = v2.shouldFlyUpRef,
        shouldFlyDownRef = v3.shouldFlyDownRef
    }
end

function bindUpControls() -- line: 47
    -- upvalues: Flamework (copy), Maid (copy)
    local BoolValue = Instance.new("BoolValue")
    local v4 = Maid.new()

    v4:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "MoveMountUp",
        actionId = "mount-flying-up",
        boundFunction = function(_, p2) -- boundFunction | line: 54
            -- upvalues: BoolValue (copy)
            if p2 == Enum.UserInputState.Begin then
                BoolValue.Value = true
            elseif p2 == Enum.UserInputState.End or p2 == Enum.UserInputState.Cancel then
                BoolValue.Value = false
            end

            return Enum.ContextActionResult.Sink
        end,
        priority = Enum.ContextActionPriority.High.Value
    }))

    return {
        bindActionMaid = v4,
        shouldFlyUpRef = BoolValue
    }
end

t1.bindUpControls = bindUpControls

function bindDownControls() -- line: 76
    -- upvalues: Flamework (copy), Maid (copy)
    local BoolValue = Instance.new("BoolValue")
    local v6 = Maid.new()

    v6:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "MoveMountDown",
        actionId = "mount-flying-down",
        boundFunction = function(_, p4) -- boundFunction | line: 83
            -- upvalues: BoolValue (copy)
            if p4 == Enum.UserInputState.Begin then
                BoolValue.Value = true
            elseif p4 == Enum.UserInputState.End or p4 == Enum.UserInputState.Cancel then
                BoolValue.Value = false
            end

            return Enum.ContextActionResult.Sink
        end,
        priority = Enum.ContextActionPriority.High.Value
    }))

    return {
        bindActionMaid = v6,
        shouldFlyDownRef = BoolValue
    }
end

t1.bindDownControls = bindDownControls

return {
    MountFlightControls = t1
}
