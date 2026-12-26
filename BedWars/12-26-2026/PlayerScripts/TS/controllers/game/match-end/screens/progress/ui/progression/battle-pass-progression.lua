-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out", "shared", "util", "color-util").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BattlePassUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-utils").BattlePassUtils
local MatchExpProgressionCore = RuntimeLib.import(script, script.Parent, "match-exp-progression-core").MatchExpProgressionCore

local function v1(p1, _) -- line: 8
    -- upvalues: ColorUtil (copy), src (copy), BattlePassUtils (copy), MatchExpProgressionCore (copy)
    return src.createElement(MatchExpProgressionCore, {
        Title = "BATTLE PASS",
        MatchExperienceEarned = p1.MatchExperienceEarned,
        Size = p1.Size,
        LayoutOrder = p1.LayoutOrder,
        Color = ColorUtil.hexColor(16574016),
        InitialExpProgress = BattlePassUtils.getCurrExperienceProgression(p1.MatchExperienceEarned.startingExperience, BattlePassUtils.getLevelFromExperience(p1.MatchExperienceEarned.startingExperience)),
        LevelBeforeExp = BattlePassUtils.getLevelFromExperience(p1.MatchExperienceEarned.startingExperience),
        LevelAfterExp = BattlePassUtils.getLevelFromExperience(p1.MatchExperienceEarned.startingExperience + p1.MatchExperienceEarned.totalExperienceEarned),
        GetExpForLevel = function(p3, p4) -- GetExpForLevel | line: 18
            -- upvalues: BattlePassUtils (copy)
            if p4 then
                return BattlePassUtils.getTotalExperienceForLevel(p3)
            end

            return BattlePassUtils.getExperienceForLevel(p3)
        end,
        DisableAnimation = p1.DisableAnimation,
        DisableSound = p1.DisableAnimation
    })
end

return {
    BattlePassProgression = src2.new(src)(v1)
}
