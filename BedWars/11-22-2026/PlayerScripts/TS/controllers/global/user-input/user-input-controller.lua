-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local UserInputService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").UserInputService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local UserInputType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "user-input", "user-input-type").UserInputType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "UserInputController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 22
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "UserInputController"
end

function self.KnitStart(p2) -- line: 26
    -- upvalues: KnitController (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("RequestUserInputType"):Connect(function() -- line: 28
        -- upvalues: p2 (copy), default (copy)
        default.Client:Get("SendUserInputType"):SendToServer({
            userInputType = p2:getUserInputType()
        })
    end)
end

function self.getUserInputType(_) -- line: 34
    -- upvalues: UserInputService (copy), UserInputType (copy)
    if UserInputService.GamepadEnabled then
        return UserInputType.GAMEPAD
    end

    if not UserInputService.TouchEnabled or UserInputService.MouseEnabled then
        return UserInputType.PC
    end

    return UserInputType.MOBILE
end

KnitClient.CreateController(self.new())

return nil
