-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local RunService, StarterGui = services.RunService, services.StarterGui
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "ResetController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 28
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "ResetController"
end

function self.KnitStart(_) -- line: 32
    -- upvalues: RuntimeLib (copy), KnitClient2 (copy), RunService (copy), StarterGui (copy), getQueueMeta (copy), PlaceUtil (copy), self (copy)
    local v3

    if PlaceUtil.isGameServer() then
        local v4, v5 = KnitClient2.Controllers.MatchController:getQueueTypeAsync():await()

        if v4 then
            v4 = getQueueMeta(v5)

            if v4 ~= nil then
                v4 = v4.disableCharacterReset
            end
        end

        v3 = not v4 and self:createBindable()
    else
        v3 = self:createBindable()
    end

    local v6 = false

    while not v6 do
        RuntimeLib.try(function() -- line: 54
            -- upvalues: v3 (ref), v6 (ref), StarterGui (copy)
            StarterGui:SetCore("ResetButtonCallback", v3)
            v6 = true
        end, function(_) -- line: 57
        end)
        RunService.Stepped:Wait()
    end
end

function self.createBindable(_) -- line: 61
    -- upvalues: default (copy)
    local BindableEvent = Instance.new("BindableEvent")

    BindableEvent.Event:Connect(function() -- line: 63
        -- upvalues: default (copy)
        default.Client:Get("ResetCharacter"):SendToServer()
    end)

    return BindableEvent
end

KnitClient.CreateController(self.new())

return nil
