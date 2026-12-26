-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-types")
local WinterCrownAttribute, WinterCrownCharacterAttribute, WinterCrownState = v1.WinterCrownAttribute, v1.WinterCrownCharacterAttribute, v1.WinterCrownState
local WinterCrownAnchorWatch = RuntimeLib.import(script, script.Parent, "winter-crown-anchor-watch").WinterCrownAnchorWatch
local t1 = {
    WinterCrownCharacterAttribute.WINTER_CROWN_FROSTBITE_SPEED,
    WinterCrownCharacterAttribute.WINTER_CROWN_STORM_SPEED
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "WinterCrownMovementController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: Maid (copy), KnitController (copy), WinterCrownAnchorWatch (copy)
    KnitController.constructor(p1)
    p1.Name = "WinterCrownMovementController"
    p1.anchorWatch = WinterCrownAnchorWatch.new(function(p2, p3) -- line: 30
        -- upvalues: p1 (copy)
        return p1:bindAnchor(p2, p3)
    end, function() -- line: 32
        -- upvalues: p1 (copy)
        return p1.characterMaid:DoCleaning()
    end)
    p1.characterMaid = Maid.new()
end

function self.KnitStart(p4) -- line: 37
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p4)
    p4.anchorWatch:start()
end

function self.bindAnchor(p5, p6, p7) -- line: 41
    -- upvalues: Players (copy), WinterCrownAttribute (copy)
    local LocalPlayer = Players.LocalPlayer

    p7:GiveTask(p6:GetAttributeChangedSignal(WinterCrownAttribute.WINTER_CROWN_STATE):Connect(function() -- line: 43
        -- upvalues: p5 (copy)
        return p5:refreshAnchor()
    end))
    p7:GiveTask(LocalPlayer.CharacterAdded:Connect(function(p8) -- line: 46
        -- upvalues: p5 (copy)
        return p5:bindCharacter(p8)
    end))
    p7:GiveTask(LocalPlayer.CharacterRemoving:Connect(function() -- line: 49
        -- upvalues: p5 (copy)
        return p5.characterMaid:DoCleaning()
    end))

    if not p5:refreshAnchor() then
        return nil
    end

    local Character = LocalPlayer.Character

    if Character then
        p5:bindCharacter(Character)
    end
end

function self.refreshAnchor(p9) -- line: 60
    -- upvalues: WinterCrownAttribute (copy), WinterCrownState (copy)
    local v5 = p9.anchorWatch:getAnchor()

    if v5 ~= nil then
        if v5:GetAttribute(WinterCrownAttribute.WINTER_CROWN_STATE) ~= WinterCrownState.ENDED then
            return true
        end

        p9.anchorWatch:release()
    end

    return false
end

function self.bindCharacter(p10, p11) -- line: 71
    -- upvalues: KnitClient (copy), Players (copy), t1 (copy)
    p10.characterMaid:DoCleaning()

    local characterMaid = p10.characterMaid
    local v6 = KnitClient.Controllers.SprintController:getMovementStatusModifier()
    local t5 = {
        moveSpeedMultiplier = 1
    }
    local v7 = true

    local function v8() -- line: 80
        -- upvalues: p10 (copy), p11 (copy), v6 (copy), t5 (copy), v7 (ref), Players (copy)
        if not v7 or Players.LocalPlayer.Character ~= p11 then
            return nil
        end

        local v9 = p10:getMultiplier(p11)
        local v10 = v6:getModifiers()[t5] ~= nil

        if v10 and t5.moveSpeedMultiplier == v9 then
            return nil
        end

        t5.moveSpeedMultiplier = v9

        if v9 < 1 then
            if v10 then
                v6:updateModifiers()
            else
                v6:addModifier(t5)
            end
        elseif v10 then
            v6:removeModifier(t5)
        end
    end

    for _, v11 in t1 do
        characterMaid:GiveTask(p11:GetAttributeChangedSignal(v11):Connect(v8))
    end

    characterMaid:GiveTask(p11.AncestryChanged:Connect(function() -- line: 103
        -- upvalues: p10 (copy), p11 (copy)
        if not p11:IsDescendantOf(game) then
            p10.characterMaid:DoCleaning()
        end
    end))
    characterMaid:GiveTask(function() -- line: 108
        -- upvalues: v6 (copy), t5 (copy), v7 (ref)
        v7 = false
        task.spawn(function() -- line: 111
            -- upvalues: v6 (copy), t5 (copy)
            return v6:removeModifier(t5)
        end)
    end)
    task.defer(v8)
end

function self.getMultiplier(_, p13) -- line: 118
    -- upvalues: t1 (copy)
    local n1 = 1

    for _, v12 in t1 do
        local Attribute = p13:GetAttribute(v12)

        if type(Attribute) == "number" and Attribute > 0 and Attribute < 1 then
            n1 *= Attribute
        end
    end

    return n1
end

KnitClient.CreateController(self.new())

return nil
