-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCollectionTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCollectionTag
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local CollectionService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").CollectionService
local WINTER_CROWN_ANCHOR_TAG = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-types").WINTER_CROWN_ANCHOR_TAG
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 10
        return "WinterCrownAnchorWatch"
    end
})

self.__index = self

function self.new(...) -- line: 15
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3) -- line: 19
    -- upvalues: Maid (copy)
    p1.onBind = p2
    p1.onRelease = p3
    p1.maid = Maid.new()
end

function self.start(p4) -- line: 24
    -- upvalues: WatchCollectionTag (copy), CollectionService (copy), WINTER_CROWN_ANCHOR_TAG (copy)
    CollectionService:GetInstanceRemovedSignal(WINTER_CROWN_ANCHOR_TAG):Connect(function(p5) -- line: 25
        -- upvalues: p4 (copy)
        if p5 == p4.anchor then
            p4:release()
        end
    end)
    WatchCollectionTag(WINTER_CROWN_ANCHOR_TAG, function(p6) -- line: 30
        -- upvalues: p4 (copy)
        return p4:follow(p6)
    end)
end

function self.getAnchor(p7) -- line: 34
    return p7.anchor
end

function self.release(p8) -- line: 37
    if p8.anchor == nil then
        return nil
    end

    p8.anchor = nil
    p8.maid:DoCleaning()
    p8.onRelease()
end

function self.follow(p9, p10) -- line: 46
    if not p10:IsA("BasePart") or p10 == p9.anchor then
        return nil
    end

    p9:release()
    p9.anchor = p10
    p9.maid:GiveTask(p10.AncestryChanged:Connect(function() -- line: 52
        -- upvalues: p9 (copy), p10 (copy)
        if p10 == p9.anchor and not p10:IsDescendantOf(game) then
            p9:release()
        end
    end))
    p9.onBind(p10, p9.maid)
end

return {
    WinterCrownAnchorWatch = self
}
