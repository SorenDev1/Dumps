-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local RandomUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").RandomUtil
local EncodeJSON = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src", "Knit", "Util", "TableUtil").EncodeJSON
local ClanWarUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-war", "clan-war").ClanWarUtils
local ClanWarMission = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-war", "missions", "clan-war-mission").ClanWarMission
local CLAN_WAR_MISSIONS = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-war", "missions", "clan-war-missions").CLAN_WAR_MISSIONS
local t1 = {
    TWO_MEMBER_MISSION_COUNT = 2,
    MANY_MEMBER_MISSION_COUNT = 1
}
local t2 = {}

function t1.getFullClanWarMissionPool(p1, p2) -- line: 29
    -- upvalues: MapUtil (copy), CLAN_WAR_MISSIONS (copy), t1 (copy), t2 (copy)
    local v1 = t2[p1]

    if v1 ~= nil then
        v1 = v1[p2]
    end

    if v1 then
        return v1
    end

    local function v2(p3) -- line: 41
        return p3.clanMembersRequired == 2
    end

    local t3 = {}
    local n1 = 0

    for v3, v4 in CLAN_WAR_MISSIONS do
        local _ = v3 - 1

        if v4.clanMembersRequired == 2 == true then
            n1 += 1
            t3[n1] = v4
        end
    end

    local function v5(p4) -- line: 55
        return p4.clanMembersRequired > 2
    end

    local t4 = {}
    local n2 = 0

    for v6, v7 in CLAN_WAR_MISSIONS do
        local _ = v6 - 1

        if v7.clanMembersRequired > 2 == true then
            n2 += 1
            t4[n2] = v7
        end
    end

    local v8 = t1.getClanWarMissionPool(p1, p2, 2, t3)
    local v9 = t1.getClanWarMissionPool(p1, p2, 1, t4)
    local t5 = {}
    local v10 = #t5
    local v11 = #v8

    table.move(v8, 1, v11, v10 + 1, t5)

    local v12 = v10 + v11

    table.move(v9, 1, #v9, v12 + 1, t5)

    local v13 = MapUtil.getOrCreate(t2, p1, {})

    v13[p2] = t5
    t2[p1] = v13

    return t5
end

local missionPoolSeedHash

function t1.getClanWarMissionPool(p5, p6, p7, p8) -- line: 100
    -- upvalues: RandomUtil (copy), ClanWarUtils (copy), ClanWarMission (copy), missionPoolSeedHash (ref)
    local t6 = {}

    if ClanWarUtils.areClanWarsDisabled() or p5 == "" or not p5 then
        return t6
    end

    local v14 = missionPoolSeedHash(p5, p6, p8)
    local v15 = Random.new(v14)
    local v16 = RandomUtil.shuffleArray(p8, v15)
    local n3 = 0
    local v17 = false

    while true do
        if v17 then
            n3 += 1
        else
            v17 = true
        end

        if n3 < p7 and n3 < #v16 then
            local v18 = v16[n3 + 1]

            table.insert(t6, (ClanWarMission.new(v18)))
            continue
        end

        break
    end

    return t6
end

function missionPoolSeedHash(p9, p10, p11) -- line: 137
    -- upvalues: EncodeJSON (copy)
    local v20 = p11[1]
    local v21 = p9 .. tostring(p10) .. EncodeJSON(v20)
    local t7 = { string.byte(v21, 0, #v21) }

    local function v23(p12, p13) -- line: 142
        return p12 + p13
    end

    local n4 = 0

    for i = 1, #t7 do
        local v25 = t7[i]
        local _ = i - 1

        n4 += v25
    end

    return n4 % 2147483648
end

return {
    ClanWarMissionPoolFactory = t1
}
