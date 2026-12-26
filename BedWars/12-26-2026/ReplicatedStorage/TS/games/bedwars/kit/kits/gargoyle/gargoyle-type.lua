-- https://lua.expert

local ItemType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.SMALL = "small"
t1.small = "SMALL"
self.REGULAR = "regular"
t1.regular = "REGULAR"
self.GIANT = "giant"
t1.giant = "GIANT"

local t4 = {
    [self.SMALL] = ItemType.GARGOYLE_STATUE_SWIFT,
    [self.REGULAR] = ItemType.GARGOYLE_STATUE_FIGHTER,
    [self.GIANT] = ItemType.GARGOYLE_STATUE_BREAKER
}
local t5 = {
    [self.SMALL] = "Small",
    [self.REGULAR] = "Regular",
    [self.GIANT] = "Giant"
}
local t6 = {}

for v2, v3 in pairs(t4) do
    t6[v3] = v2
end

local function getStatueLimitMessage(p1, p2) -- line: 73
    return "Gargoyle limit reached (" .. tostring(p1) .. "/" .. tostring(p2) .. "). Giant gargoyles take 2 slots."
end

local t7 = {}

function t7.getStatueItemType(p3) -- line: 80
    -- upvalues: t4 (copy)
    return t4[p3]
end

function t7.getTypeFromStatue(p4) -- line: 85
    -- upvalues: t6 (copy)
    return t6[p4]
end

function t7.getDisplayName(p5) -- line: 90
    -- upvalues: t5 (copy)
    return t5[p5]
end

function t7.getTypeOf(p6) -- line: 94
    return p6:GetAttribute("GargoyleType")
end

return {
    BODY_STATUE_OWNER_ATTRIBUTE = "BodyStatueOwnerUserId",
    GARGOYLE_STATUE_VISUAL_NAME = "GargoyleStatueVisual",
    STATUE_VISUAL_GARGOYLE_ID_ATTRIBUTE = "StatueVisualGargoyleId",
    GARGOYLE_RIG_TAG = "GargoyleRig",
    GARGOYLE_STATUE_FIGURE_TAG = "GargoyleStatueFigure",
    BODY_STATUE_FIGURE_OWNER_ATTRIBUTE = "BodyStatueFigureOwnerUserId",
    PETRIFY_START_ATTRIBUTE = "PetrifyStartTime",
    STATUE_FALL_FROM_ATTRIBUTE = "StatueFallFrom",
    AWAKEN_START_ATTRIBUTE = "AwakenStartTime",
    STATUE_POSE_LIFT_ATTRIBUTE = "StatuePoseLift",
    GARGOYLE_TYPE_ATTRIBUTE = "GargoyleType",
    GARGOYLE_NO_SPACE_MESSAGE = "Not enough space for this statue",
    GARGOYLE_NO_STATUE_SPACE_MESSAGE = "You can't turn to stone here",
    GARGOYLE_PLACE_STATUE_MESSAGE = "Gargoyles can't place statues. Return to your body first.",
    getStatueLimitMessage = getStatueLimitMessage,
    GargoyleType = self,
    GargoyleTypeUtil = t7
}
