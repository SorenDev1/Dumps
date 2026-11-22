-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local MathExtras = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").MathExtras
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local GlickoRatings = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "glicko-rating-tables").GlickoRatings
local RankCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-category").RankCategory
local RankDivision = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-division").RankDivision
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "RankDistribution"
    end
})

self.__index = self

function self.new(...) -- line: 16
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 20
end

function self.migrateGlicko(p2, p3, p4) -- line: 22
    -- upvalues: MathExtras (copy), v1 (copy)
    local v4 = v1.entries(p4)
    local glickoRating = p2.glickoRating

    local function v5(p5, p6) -- line: 25
        return p5[2] < p6[2]
    end

    table.sort(v4, v5)

    local n1 = 0
    local v6 = false

    while true do
        if v6 then
            n1 += 1
        else
            v6 = true
        end

        if n1 < #v4 - 1 then
            local v7 = v4[n1 + 1]
            local v8 = v7[1]
            local v9 = v7[2]
            local v10 = v4[n1 + 1 + 1]
            local v11 = v10[1]
            local v12 = v10[2]

            if not (v9 <= p3 and p3 < v12) then
                continue
            end

            local v13 = (p3 - v9) / (v12 - v9)

            return MathExtras:lerp(glickoRating[v8], glickoRating[v11], v13)
        end

        break
    end

    local v16 = v4[#v4 - 1 + 1][1]

    if p4[v16] <= p3 then
        return p2.glickoRating[v16]
    end

    local v17 = v4[1][1]

    return p2.glickoRating[v17]
end

function self.estimateGlickoFromRankPoints(p7, p8) -- line: 67
    -- upvalues: RankDivision (copy)
    local v18 = p7:getDivisionFromRankPoints(p8, 0)

    if v18 == RankDivision.NIGHTMARE_1 then
        local v19 = p8 - v18 * 100

        return p7.glickoRating[v18] + v19
    end

    local v20 = v18 + 1
    local v21 = p7.glickoRating[v18]
    local v22 = p7.glickoRating[v20]
    local v24 = math.clamp((p8 - v18 * 100) / 100, 0, 1)

    return v21 + (v22 - v21) * v24
end

function self.getDivisionFromGlickoRating(p9, p10) -- line: 80
    -- upvalues: v1 (copy), RankDivision (copy)
    local n2 = 0
    local v25 = false

    while true do
        if v25 then
            n2 += 1
        else
            v25 = true
        end

        if n2 < #v1.values(RankDivision) then
            if p10 <= p9.glickoRating[n2] then
                if n2 == 0 then
                    return n2
                end

                return n2 - 1
            end

            continue
        end

        break
    end

    return RankDivision.NIGHTMARE_1
end

function self.getDivisionFromRankPoints(_, p12, p13) -- line: 105
    -- upvalues: v1 (copy), RankDivision (copy), self (copy)
    if p13 ~= -1 and p13 < self.NIGHTMARE_USER_LIMIT and RankDivision.NIGHTMARE_1 * 100 < p12 then
        return RankDivision.NIGHTMARE_1
    end

    local v28 = math.max(0, (math.floor(p12 / 100)))

    if v28 < #v1.values(RankDivision) - 1 then
        return v28
    end

    return RankDivision.NIGHTMARE_1 - 1
end

function self.getDisplayedRank(p14, p15, p16) -- line: 116
    local v29 = p14:getDivisionFromRankPoints(p15, p16)

    return {
        division = v29,
        rankPoints = p15 - v29 * 100
    }
end

function self.getLegacyDivisionFromRankPoints(_, p18, _) -- line: 124
    -- upvalues: v1 (copy), RankDivision (copy)
    local v31 = math.floor(p18 / 100)

    if v31 < #v1.values(RankDivision) then
        return v31
    end

    return RankDivision.NIGHTMARE_1
end

function self.getRankPointsFromDivision(_, p21) -- line: 132
    return p21 * 100
end

function self.getExpectedGlickoRatingForDivision(p22, p23) -- line: 135
    return p22.glickoRating[p23]
end

self.NIGHTMARE_USER_LIMIT = 200
self.glickoRating = GlickoRatings.getRatingTable(RankCategory.RANKED_S17)

return {
    RankDistribution = self
}
