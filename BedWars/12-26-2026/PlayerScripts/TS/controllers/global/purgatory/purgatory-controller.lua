-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCollectionTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "PurgatoryController"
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
    p1.Name = "PurgatoryController"
end

function self.KnitStart(p2) -- line: 25
    -- upvalues: WatchCollectionTag (copy), KnitClient (copy), KnitController (copy), EntityUtil (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("entity", function(p3) -- line: 27
        -- upvalues: KnitClient (copy), EntityUtil (copy)
        local t4 = {
            transparency = 1
        }

        p3:GetAttributeChangedSignal("IsInPurgatory"):Connect(function() -- line: 32
            -- upvalues: p3 (copy), t4 (copy), KnitClient (copy), EntityUtil (copy)
            debug.profilebegin("purgatory-toggle")

            local v3 = EntityUtil:getEntity(p3)

            if p3:GetAttribute("IsInPurgatory") == true then
                KnitClient.Controllers.CharacterTransparencyController:getTransparencyModifier(p3):addModifier(t4)

                if p3:GetAttribute("PurgatoryKeepNametag") ~= true and v3 ~= nil then
                    v3:hideNametag()
                end
            else
                KnitClient.Controllers.CharacterTransparencyController:getTransparencyModifier(p3):removeModifier(t4)

                if v3 ~= nil then
                    v3:showNametag()
                end
            end

            debug.profileend()
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
