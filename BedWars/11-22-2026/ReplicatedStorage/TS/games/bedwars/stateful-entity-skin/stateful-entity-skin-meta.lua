-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local StatefulEntitySkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "stateful-entity-skin", "stateful-entity-skin").StatefulEntitySkin
local StatefulEntityType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "stateful-entity-skin", "stateful-entity-type").StatefulEntityType
local t1 = {
    [StatefulEntitySkin.DIAMOND_GUARDIAN] = {
        name = "Diamond Guardian",
        statefulEntityType = StatefulEntityType.DIAMOND_GUARDIAN,
        model = ReplicatedStorage.Assets.Misc.DiamondGuardian
    },
    [StatefulEntitySkin.GOLEM_BOSS] = {
        name = "Golem Boss",
        statefulEntityType = StatefulEntityType.GOLEM_BOSS,
        model = ReplicatedStorage.Assets.Misc.GolemBoss
    },
    [StatefulEntitySkin.SPIRIT_GOLEM_BOSS] = {
        name = "Spirit Golem Boss",
        statefulEntityType = StatefulEntityType.SPIRIT_GOLEM_BOSS,
        model = ReplicatedStorage.Assets.Misc.SpiritGolemBoss
    },
    [StatefulEntitySkin.VOID_GOLEM_BOSS] = {
        name = "Void Golem Boss",
        statefulEntityType = StatefulEntityType.VOID_GOLEM_BOSS,
        model = ReplicatedStorage.Assets.Misc.VoidGolemBoss
    },
    [StatefulEntitySkin.CHRISTMAS_DIAMOND_GUARDIAN] = {
        name = "Christmas Diamond Guardian",
        statefulEntityType = StatefulEntityType.DIAMOND_GUARDIAN,
        model = ReplicatedStorage.Assets.Misc.ChristmasDiamondGuardian
    },
    [StatefulEntitySkin.CHRISTMAS_GOLEM_BOSS] = {
        name = "Christmas Golem Boss",
        statefulEntityType = StatefulEntityType.GOLEM_BOSS,
        model = ReplicatedStorage.Assets.Misc.ChristmasGolemBoss
    }
}

return {
    getEntitySkinMeta = function(p1) -- getEntitySkinMeta | line: 38
        -- upvalues: t1 (copy)
        return t1[p1]
    end,
    StatefulEntitySkinMeta = t1
}
