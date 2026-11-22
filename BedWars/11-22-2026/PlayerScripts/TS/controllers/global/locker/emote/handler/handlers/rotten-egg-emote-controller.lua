-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage = services.Players, services.ReplicatedStorage
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PartFollowUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "part-follow-util").PartFollowUtil
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "RottenEggEmoteController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 28
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "RottenEggEmoteController"
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: KnitClient (copy), Players (copy), ReplicatedStorage (copy), KnitController (copy), EntityUtil (copy), EmoteType (copy), GameSound (copy), PartFollowUtil (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local ROTTEN_EGG = EmoteType.ROTTEN_EGG
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 40
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 46
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 50
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p3, ...)
    end

    function self.onEnable(p4, p5, p6, _, p8) -- line: 53
        -- upvalues: Players (copy), ReplicatedStorage (copy), EntityUtil (copy), GameSound (copy), PartFollowUtil (copy)
        local LeftHand = p6.LeftHand

        if not LeftHand then
            return nil
        end

        local PlayerByUserId = Players:GetPlayerByUserId(p5)

        if not PlayerByUserId then
            return nil
        end

        local v5 = EntityUtil:getEntity(PlayerByUserId)

        if not v5 then
            return nil
        end

        local v6 = v5:hideHandItem()
        local clone = ReplicatedStorage.Assets.Misc.RottenEgg:Clone()

        clone.Parent = LeftHand
        clone:PivotTo(LeftHand.CFrame * CFrame.new((Vector3.new(0, 0, -0.75))))

        local v7 = PartFollowUtil.startFollowing(clone.PrimaryPart, LeftHand, Vector3.new(0, 0, -0.75), true, false, (Vector3.new(90, 0, 0)))

        task.delay(0.3, function() -- line: 77
            -- upvalues: p4 (copy), p5 (copy), p6 (copy), GameSound (copy)
            p4:playAudio(GameSound.ROTTEN_EGG_EMOTE_SOUND, p5, {
                rollOffMaxDistance = 55,
                playbackSpeedMultiplier = 0.7,
                position = p6:GetPivot().Position
            })
        end)
        task.delay(3, function() -- line: 85
            -- upvalues: v6 (copy), clone (copy), v7 (copy)
            if clone and clone.Parent ~= nil then
                clone:Destroy()
            end

            if v7 then
                v7:Destroy()
            end

            v6:DoCleaning()
        end)
        p8:GiveTask(function() -- line: 94
            -- upvalues: v6 (copy), clone (copy), v7 (copy)
            if clone and clone.Parent ~= nil then
                clone:Destroy()
            end

            if v7 then
                v7:Destroy()
            end

            v6:DoCleaning()
        end)
    end

    function self.onDisable(_, _, _, _) -- line: 104
    end

    EmoteHandlerController:registerHandler(ROTTEN_EGG, self)
end

KnitClient.CreateController(self.new())

return nil
