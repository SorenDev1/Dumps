-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local RandomUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").RandomUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local armorTrimUnlockDefinition = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-unlock-definition").armorTrimUnlockDefinition
local ArmorTrimUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-util").ArmorTrimUtil
local ArmorTrimProgressUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "progress", "armor-trim-progress-util").ArmorTrimProgressUtil
local t1 = {}

function t1.getNextUnlock(p1, p2) -- line: 11
    -- upvalues: RandomUtil (copy), v1 (copy), armorTrimUnlockDefinition (copy), ArmorTrimUtil (copy), ArmorTrimProgressUtil (copy)
    if #p1 >= #v1.keys(armorTrimUnlockDefinition) then
        return {
            isSuccess = false,
            errorReason = "All Armor Trims unlocked."
        }
    end

    local function v2(p3) -- line: 21
        -- upvalues: ArmorTrimProgressUtil (copy)
        return ArmorTrimProgressUtil.isNextArmorTrimUnlockable(p3.xpEarned)
    end

    local v3 = true

    for v4, v5 in p1 do
        local _ = v4 - 1

        if not ArmorTrimProgressUtil.isNextArmorTrimUnlockable(v5.xpEarned) then
            v3 = false
            break
        end
    end

    if not v3 then
        return {
            isSuccess = false,
            errorReason = "Player has an armor trim that isn't at the max tier."
        }
    end

    local v6 = ArmorTrimUtil.getUnlockableArmorTrims(p1, p2)

    if #v6 == 0 then
        return {
            isSuccess = false,
            errorReason = "No Armor Trims to unlock."
        }
    end

    local function v7(p4) -- line: 52
        -- upvalues: armorTrimUnlockDefinition (copy)
        local _math = math
        local v8 = armorTrimUnlockDefinition[p4]

        if v8 ~= nil then
            v8 = v8.unlockWeight
        end

        if v8 == nil then
            v8 = 0
        end

        local v9 = _math.floor(v8)
        local v10 = if v9 == 0 then v9 elseif v9 == v9 then v9 and v9 > 1 else v9

        return if v10 ~= 0 and v10 == v10 and v10 then {
            trim = p4,
            count = v9 - 1
        } else nil
    end

    local t2 = {}
    local n1 = 0

    for v11, v12 in v6 do
        local v13 = v7(v12, v11 - 1, v6)

        if v13 ~= nil then
            n1 += 1
            t2[n1] = v13
        end
    end

    local function v14(p5) -- line: 84
        -- upvalues: v6 (copy)
        local n2 = 0
        local v15 = false

        while true do
            if v15 then
                n2 += 1
            else
                v15 = true
            end

            if n2 < math.floor(p5.count) then
                table.insert(v6, p5.trim)
                continue
            end

            break
        end
    end

    for v16, v17 in t2 do
        v14(v17, v16 - 1, t2)
    end

    return {
        isSuccess = true,
        trim = RandomUtil.fromList(unpack(v6))
    }
end

return {
    ArmorTrimUnlock = t1
}
