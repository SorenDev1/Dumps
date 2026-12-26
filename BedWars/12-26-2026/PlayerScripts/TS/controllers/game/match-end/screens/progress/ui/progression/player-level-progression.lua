-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out", "shared", "util", "color-util").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local PlayerLevelUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player-level", "player-level-util").PlayerLevelUtil
local MatchExpProgressionCore = RuntimeLib.import(script, script.Parent, "match-exp-progression-core").MatchExpProgressionCore

local function v1(p1, _) -- line: 8
    -- upvalues: ColorUtil (copy), src (copy), PlayerLevelUtil (copy), MatchExpProgressionCore (copy)
    return src.createElement(MatchExpProgressionCore, {
        Title = "PLAYER LEVEL",
        DisableSound = true,
        MatchExperienceEarned = p1.MatchExperienceEarned,
        Size = p1.Size,
        LayoutOrder = p1.LayoutOrder,
        Color = ColorUtil.hexColor(10419264),
        InitialExpProgress = PlayerLevelUtil.levelSystem:getCurrExperienceProgression(p1.MatchExperienceEarned.startingExperience, PlayerLevelUtil.levelSystem:getLevelFromExperience(p1.MatchExperienceEarned.startingExperience)),
        LevelBeforeExp = PlayerLevelUtil.levelSystem:getLevelFromExperience(p1.MatchExperienceEarned.startingExperience),
        LevelAfterExp = PlayerLevelUtil.levelSystem:getLevelFromExperience(p1.MatchExperienceEarned.startingExperience + p1.MatchExperienceEarned.totalExperienceEarned),
        GetExpForLevel = function(p3, p4) -- GetExpForLevel | line: 18
            -- upvalues: PlayerLevelUtil (copy)
            if p4 then
                return PlayerLevelUtil.levelSystem:getTotalExperienceForLevel(p3)
            end

            return PlayerLevelUtil.levelSystem.getExperienceForLevel(p3)
        end,
        DisableAnimation = p1.DisableAnimation
    })
end

return {
    PlayerLevelProgression = src2.new(src)(v1)
}
