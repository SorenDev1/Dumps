-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "YetiAbilityController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 23
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "YetiAbilityController"
end

function self.KnitStart(p2) -- line: 27
    -- upvalues: AudioManager (copy), KnitClient (copy), KnitController (copy), EntityUtil (copy), default (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    default.Client:OnEvent("YetiAbility", function(p3) -- line: 29
        -- upvalues: AudioManager (copy), KnitClient (copy), EntityUtil (copy), GameSound (copy)
        if p3.senderEntityInstance then
            local v3 = EntityUtil:getEntity(p3.senderEntityInstance)
            local YETI_ROAR = GameSound.YETI_ROAR

            if v3 ~= nil then
                v3 = v3:isLocalPlayer()
            end

            AudioManager:playAudio(YETI_ROAR, {
                position = if v3 then nil else p3.position
            })
        end

        KnitClient.Controllers.FreezeBlocksController:freezeBlocks(p3.position, p3.frozenBlocks)
    end)
end

KnitClient.CreateController(self.new())

return nil
