-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local BattlePassUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-utils").BattlePassUtils
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").BedwarsKitMeta
local t1 = {
    pickInterval = 3600
}
local t2 = {
    BedwarsKit.NONE,
    BedwarsKit.BUILDER,
    BedwarsKit.FISHERMAN,
    BedwarsKit.OIL_MAN,
    BedwarsKit.YETI,
    BedwarsKit.SHIELDER,
    BedwarsKit.WARRIOR,
    BedwarsKit.DISRUPTOR,
    BedwarsKit.INFECTED,
    BedwarsKit.SUPER_INFECTED,
    BedwarsKit.INFECTED_TANK,
    BedwarsKit.INFECTED_RUSH,
    BedwarsKit.INFECTED_DISRUPTOR,
    BedwarsKit.INFECTED_PROWLER
}
local v2 = v1.values(BedwarsKit)

local function v3(p1) -- line: 19
    -- upvalues: BattlePassUtils (copy), BedwarsKitMeta (copy), t2 (copy)
    if table.find(t2, p1) == nil then
        return BedwarsKitMeta[p1].battlepassSeason ~= BattlePassUtils.BATTLE_PASS_SEASON
    end

    return false
end

local t3 = {}
local n1 = 0

for v4, v5 in v2 do
    local _ = v4 - 1

    if (table.find(t2, v5) == nil and BedwarsKitMeta[v5].battlepassSeason ~= BattlePassUtils.BATTLE_PASS_SEASON) == true then
        n1 += 1
        t3[n1] = v5
    end
end

local t4 = {}

t1.getCurrTimestamp = function() -- line: 44
    return os.time() - os.time() % 3600
end

local function v6(p2, p3) -- line: 48
    -- upvalues: BedwarsKit (copy), t2 (copy), t3 (copy), t4 (copy)
    local v8 = math.max(os.time() - os.time() % 3600 - 86400, p2)
    local v9 = v8 - v8 % 3600 + 3600
    local v11 = math.floor((p3 - v8) / 3600)
    local n2 = 0
    local v12 = false

    while true do
        if v12 then
            n2 += 1
        else
            v12 = true
        end

        if n2 < v11 then
            local _ = BedwarsKit.NONE
            local t5 = {}
            local n3 = 0
            local v13 = false

            while true do
                if v13 then
                    n3 += 1
                else
                    v13 = true
                end

                if n3 < 3 then
                    table.insert(t5, v9 - n3 * 3600)
                    continue
                end

                break
            end

            local v15 = Random.new(v9)
            local v16

            repeat
                v16 = t3[v15:NextInteger(0, #t3 - #t2) + 1]

                local v18 = true

                for v19, v20 in t5 do
                    local _ = v19 - 1
                    local v21 = t4[v20]

                    if v21 ~= nil then
                        v21 = v21.kit
                    end

                    if v21 and v21 == v16 then
                        v18 = false
                        break
                    end
                end
            until v18

            t4[v9] = {
                kit = v16
            }
            v9 += 3600
            continue
        end

        break
    end
end

t1.pickRandomKit = function(p4) -- line: 128
    -- upvalues: BedwarsKit (copy), t2 (copy), t3 (copy), t4 (copy), v6 (copy)
    if next(t4) == nil then
        v6(os.time() - 86400, os.time())
    end

    local v22, v23

    if p4 == 0 then
        v23 = false
    elseif p4 == p4 and p4 then
        v22 = p4
        v23 = true
    else
        v23 = false
    end

    if not v23 then
        v22 = os.time() - os.time() % 3600
    end

    local v24 = t4[v22]

    if v24 then
        return v24.kit
    end

    local t7 = {}
    local n4 = 0
    local v25 = false

    while true do
        if v25 then
            n4 += 1
        else
            v25 = true
        end

        if n4 < 3 then
            table.insert(t7, v22 - n4 * 3600)
            continue
        end

        break
    end

    local _ = BedwarsKit.NONE
    local v27 = Random.new(v22)
    local n5 = 0
    local v28

    repeat
        v28 = t3[v27:NextInteger(0, #t3 - #t2) + 1]

        local v30 = true

        for v31, v32 in t7 do
            local _ = v31 - 1
            local v33 = t4[v32]

            if v33 ~= nil then
                v33 = v33.kit
            end

            if v33 == v28 then
                v30 = false
                break
            end
        end

        n5 += 1
    until not (n5 < 10) or v30

    t4[v22] = {
        kit = v28
    }

    return v28
end

return {
    OneForAllUtil = t1
}
