-- https://lua.expert

local t1 = {
    profileData = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "afk-area", "afk-profile-utils").AfkProfileUtil.makeStarterAfkData()
}

return {
    AfkReducer = function(p1, p2) -- AfkReducer | line: 7
        -- upvalues: t1 (copy)
        local v1 = if p1 == nil then t1 else p1

        if p2.type == "SetAfkDataAll" then
            local t2 = {}

            for v2, v3 in v1 do
                t2[v2] = v3
            end

            t2.profileData = p2.afkData

            return t2
        end

        if p2.type == "SetAfkDataSome" then
            local t3 = {}

            for v4, v5 in v1 do
                t3[v4] = v5
            end

            local t4 = {}

            for v6, v7 in v1.profileData do
                t4[v6] = v7
            end

            for v8, v9 in p2.afkData do
                t4[v8] = v9
            end

            t3.profileData = t4

            return t3
        end

        if p2.type ~= "SetAfkPartial" then
            return v1
        end

        local t5 = {}

        for v10, v11 in v1 do
            t5[v10] = v11
        end

        for v12, v13 in p2.afkdata do
            t5[v12] = v13
        end

        return t5
    end
}
