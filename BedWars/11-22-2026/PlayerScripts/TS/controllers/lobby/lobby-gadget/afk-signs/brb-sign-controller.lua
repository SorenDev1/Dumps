-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AnimationUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "BrbSignController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 26
    -- upvalues: Maid (copy), HandKnitController (copy), default (copy)
    HandKnitController.constructor(p1)
    p1.Name = "BrbSignController"
    p1.playerMaid = {}
    p1.request = default.Client:Get("AfkSignRequest")
    p1.partialInvisibility = {
        transparency = 0.9
    }
    p1.fullInvisibility = {
        transparency = 1
    }
    p1.localMaid = Maid.new()
    p1.isActive = false
end

function self.KnitStart(p2) -- line: 40
    -- upvalues: HandKnitController (copy)
    HandKnitController.KnitStart(p2)
end

function self.isRelevantItem(_, p4) -- line: 43
    -- upvalues: ItemType (copy)
    return p4.itemType == ItemType.BRB_SIGN
end

function self.onEnable(p5, _, _) -- line: 46
    p5:hookLocalPlayer()
    p5:active()
end

function self.onDisable(p8) -- line: 51
    p8:deactive()
    p8.localMaid:DoCleaning()
end

function self.active(p9) -- line: 56
    -- upvalues: AnimationUtil (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy)
    local v3 = AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.HOLDING_SIGN), {
        looped = true
    })

    p9.localMaid:GiveTask(function() -- line: 63
        -- upvalues: v3 (copy)
        if v3 ~= nil then
            v3:Stop()
        end

        if v3 ~= nil then
            v3:Destroy()
        end
    end)
end

function self.deactive(p10) -- line: 74
    p10.localMaid:DoCleaning()
end

function self.hookLocalPlayer(p11) -- line: 78
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    local Character2 = Character
    local n1 = 0

    if not Character then
        return nil
    end

    p11.localMaid:GiveTask(task.spawn(function() -- line: 91
        -- upvalues: p11 (copy), Character2 (ref), n1 (ref), Players (copy)
        while true do
            local v4 = task.wait(1)

            if v4 == 0 or v4 ~= v4 or not v4 then
                break
            end

            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character = Character.PrimaryPart

                if Character ~= nil then
                    Character = Character.Position
                end
            end

            if not p11.isActive and Character2 then
                if Character then
                    if (Character - Character2).Magnitude < 1 then
                        n1 += 1
                    end

                    if n1 > 1 then
                        p11:active()
                        n1 = 0
                    end

                    Character2 = Character
                end
            elseif Character2 then
                n1 = 0

                local Character3 = Players.LocalPlayer.Character

                if Character3 ~= nil then
                    Character3 = Character3.PrimaryPart

                    if Character3 ~= nil then
                        Character3 = Character3.Position
                    end
                end

                if Character3 then
                    if (Character3 - Character2).Magnitude > 1 then
                        p11:deactive()
                    end

                    if Character then
                        Character2 = Character
                    end
                else
                    p11:deactive()
                end
            elseif Character then
                Character2 = Character
            end
        end
    end))
end

KnitClient.CreateController(self.new())

return nil
