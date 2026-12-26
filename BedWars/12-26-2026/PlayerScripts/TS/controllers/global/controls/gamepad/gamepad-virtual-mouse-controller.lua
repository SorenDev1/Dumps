-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local GamepadService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").GamepadService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "GamepadVirtualMouseController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 17
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 21
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "GamepadVirtualMouseController"
end

function self.KnitStart(p2) -- line: 25
    -- upvalues: Flamework (copy), GamepadService (copy), KnitController (copy)
    KnitController.KnitStart(p2)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        actionId = "GamepadToggleVirtualMouse",
        action = "ToggleVirtualMouse",
        boundFunction = function(_, p4, _) -- boundFunction | line: 30
            -- upvalues: GamepadService (copy)
            if p4 == Enum.UserInputState.End then
                if GamepadService.GamepadCursorEnabled then
                    GamepadService:DisableGamepadCursor()
                else
                    GamepadService:EnableGamepadCursor(nil)
                end
            end
        end
    })
end

KnitClient.CreateController(self.new())

return nil
