-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local StatefulEntityTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity-tags").StatefulEntityTag
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local t1 = {
    [StatefulEntityTag.DIAMOND_GUARDIAN] = BedwarsImageId.DIAMOND_GUARD_HEADSHOT,
    [StatefulEntityTag.GOLEM_BOSS] = BedwarsImageId.TITANS_BLESSING,
    [StatefulEntityTag.BHAA] = BedwarsImageId.BHAA_HEADSHOT,
    [StatefulEntityTag.GOOSE_BOSS] = images.match_mechanics.golden_goose.goose_boss,
    [StatefulEntityTag.VOID_CRATE] = images.ui.rewards.void_crate,
    ["Diamond Guardian"] = BedwarsImageId.DIAMOND_GUARD_HEADSHOT,
    ["Golem Boss"] = BedwarsImageId.TITANS_BLESSING,
    Titan = BedwarsImageId.TITANS_BLESSING,
    Monarch = images.match_mechanics.golden_goose.goose_boss,
    ["Void Crate"] = images.ui.rewards.void_crate
}
local t2 = {}

t2.getIconFromTag = function(p1) -- line: 21
    -- upvalues: t1 (copy)
    return t1[p1]
end

t2.getIconFromName = function(p2) -- line: 25
    -- upvalues: t1 (copy)
    return t1[p2]
end

return {
    MonsterIcons = t1,
    MonsterIconUtil = t2
}
