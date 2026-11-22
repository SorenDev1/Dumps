-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local RewardShowcase = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "reward", "ui", "reward-showcase").RewardShowcase

local function v1(p1, _) -- line: 6
    -- upvalues: src (copy), RewardShowcase (copy)
    if p1.Reward.comingSoon then
        return src.createFragment({
            RewardShowcase = src.createElement("Frame", {
                BackgroundTransparency = 1,
                Size = p1.Size,
                LayoutOrder = p1.LayoutOrder
            })
        })
    end

    local t1 = {}

    for v2, v3 in p1 do
        t1[v2] = v3
    end

    t1.Reward = nil

    local t2 = {
        Reward = p1.Reward
    }

    for v4, v5 in t1 do
        t2[v4] = v5
    end

    return src.createElement(RewardShowcase, t2)
end

return {
    BattlePassRewardShowcase = src2.new(src)(v1)
}
