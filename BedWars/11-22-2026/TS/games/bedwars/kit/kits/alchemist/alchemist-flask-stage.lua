-- https://lua.expert

local HttpService = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").HttpService

return {
    ALCHEMIST_FLASK_STAGE_ATTR = "AlchemistFlaskStage",
    ALCHEMIST_FLASK_BREW_SEQ_ATTR = "AlchemistFlaskBrewSeq",
    encodeAlchemistFlaskStage = function(p1) -- encodeAlchemistFlaskStage | line: 8
        -- upvalues: HttpService (copy)
        if #p1 == 0 then
            return ""
        end

        return HttpService:JSONEncode(p1)
    end,
    parseAlchemistFlaskStage = function(p2) -- parseAlchemistFlaskStage | line: 14
        -- upvalues: HttpService (copy)
        if typeof(p2) ~= "string" or p2 == "" then
            return {}
        end

        local function v1() -- line: 23
            -- upvalues: p2 (copy), HttpService (copy)
            return HttpService:JSONDecode(p2)
        end

        local ok, result = pcall(v1)

        if not ok or result == nil then
            return {}
        end

        return result
    end,
    countStagedIngredient = function(p3, p4) -- countStagedIngredient | line: 32
        local n1 = 0

        for _, v2 in p3 do
            if v2 == p4 then
                n1 += 1
            end
        end

        return n1
    end
}
