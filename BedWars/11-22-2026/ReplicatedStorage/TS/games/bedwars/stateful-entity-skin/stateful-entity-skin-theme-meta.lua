-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local StatefulEntitySkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "stateful-entity-skin", "stateful-entity-skin").StatefulEntitySkin
local getEntitySkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "stateful-entity-skin", "stateful-entity-skin-meta").getEntitySkinMeta
local StatefulEntitySkinTheme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "stateful-entity-skin", "stateful-entity-skin-theme").StatefulEntitySkinTheme
local StatefulEntityType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "stateful-entity-skin", "stateful-entity-type").StatefulEntityType
local DEFAULT = StatefulEntitySkinTheme.DEFAULT
local t1 = {
    [StatefulEntitySkinTheme.DEFAULT] = {
        [StatefulEntityType.DIAMOND_GUARDIAN] = getEntitySkinMeta(StatefulEntitySkin.DIAMOND_GUARDIAN),
        [StatefulEntityType.GOLEM_BOSS] = getEntitySkinMeta(StatefulEntitySkin.GOLEM_BOSS),
        [StatefulEntityType.SPIRIT_GOLEM_BOSS] = getEntitySkinMeta(StatefulEntitySkin.SPIRIT_GOLEM_BOSS),
        [StatefulEntityType.VOID_GOLEM_BOSS] = getEntitySkinMeta(StatefulEntitySkin.VOID_GOLEM_BOSS)
    },
    [StatefulEntitySkinTheme.CHRISTMAS] = {
        [StatefulEntityType.DIAMOND_GUARDIAN] = getEntitySkinMeta(StatefulEntitySkin.CHRISTMAS_DIAMOND_GUARDIAN),
        [StatefulEntityType.GOLEM_BOSS] = getEntitySkinMeta(StatefulEntitySkin.CHRISTMAS_GOLEM_BOSS)
    }
}
local getStatefulEntitySkinMetaByTheme

local function getCurrentStatefulEntitySkinMeta(p1) -- line: 21
    -- upvalues: DEFAULT (copy), getStatefulEntitySkinMetaByTheme (ref)
    return getStatefulEntitySkinMetaByTheme(DEFAULT, p1)
end

function getStatefulEntitySkinMetaByTheme(p2, p3) -- line: 24
    -- upvalues: StatefulEntitySkinTheme (copy), t1 (copy)
    local v1 = t1[p2]

    if v1 ~= nil then
        v1 = v1[p3]
    end

    if not v1 then
        warn("Stateful entity skin meta by theme " .. p2 .. " and entity type " .. p3 .. " not found, using default")

        local v2 = t1[StatefulEntitySkinTheme.DEFAULT]

        if v2 ~= nil then
            v2 = v2[p3]
        end

        v1 = v2
    end

    if not v1 then
        error("Stateful entity skin meta by theme " .. p2 .. " and entity type " .. p3 .. " not found")
    end

    return v1
end

return {
    getCurrentStatefulEntitySkinMeta = getCurrentStatefulEntitySkinMeta,
    getStatefulEntitySkinMetaByTheme = getStatefulEntitySkinMetaByTheme,
    CURRENT_THEME = DEFAULT,
    StatefulEntitySkinMetaByTheme = t1
}
