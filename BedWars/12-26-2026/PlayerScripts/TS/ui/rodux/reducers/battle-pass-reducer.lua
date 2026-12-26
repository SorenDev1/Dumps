-- https://lua.expert

local BattlePassUtils = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-utils").BattlePassUtils
local t1 = {
    experience = 0,
    paid = false,
    level = 1
}

return {
    BattlePassReducer = function(p1, p2) -- BattlePassReducer | line: 9
        -- upvalues: BattlePassUtils (copy), t1 (copy)
        local v1 = if p1 == nil then t1 else p1

        if p2.type == "BattlePassUpdateAll" then
            local v2 = BattlePassUtils.getLevelFromExperience(p2.battlePass.experience)
            local t2 = {}

            for v3, v4 in v1 do
                t2[v3] = v4
            end

            for v5, v6 in p2.battlePass do
                t2[v5] = v6
            end

            t2.level = v2

            return t2
        end

        if p2.type == "BattlePassSetXP" then
            local v7 = BattlePassUtils.getLevelFromExperience(p2.experience)
            local t3 = {}

            for v8, v9 in v1 do
                t3[v8] = v9
            end

            t3.experience = p2.experience
            t3.level = v7

            return t3
        end

        if p2.type ~= "BattlePassSetPaid" then
            return v1
        end

        local t4 = {}

        for v10, v11 in v1 do
            t4[v10] = v11
        end

        t4.paid = p2.paid

        return t4
    end
}
