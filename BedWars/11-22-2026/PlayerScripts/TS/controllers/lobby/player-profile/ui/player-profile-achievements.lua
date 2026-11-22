-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local AchievementsCore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "achievements", "ui", "achievements-core").AchievementsCore
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local PlayerProfileEmpty = RuntimeLib.import(script, script.Parent, "player-profile-empty").PlayerProfileEmpty

local function v1(p1, p2) -- line: 8
    -- upvalues: src (copy), AchievementsCore (copy), Theme (copy), PlayerProfileEmpty (copy)
    local _ = p2.useState
    local n1 = 0

    for _, v2 in p1.ProfileData.achievements do
        if v2.achieved then
            n1 += 1
        end
    end

    local t1 = {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.95, 0.98),
        BackgroundColor3 = Theme.backgroundPrimary,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.5, 0.02)
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v3, v4 in FrameProps do
            t1[v3] = v4
        end
    end

    local t2 = {}
    local v5 = #t2
    local v6 = n1 <= 0 and src.createElement(PlayerProfileEmpty, {
        Text = "No achievements yet!",
        Size = UDim2.fromScale(1, 1)
    })

    if v6 then
        t2[v5 + 1] = v6
    end

    local v7 = #t2
    local v8 = n1 > 0 and src.createElement(AchievementsCore, {
        ViewingAsLocalPlayer = false,
        ViewingOnProfile = true,
        ProfileData = p1.ProfileData
    })

    if v8 then
        t2[v7 + 1] = v8
    end

    return src.createElement("Frame", t1, t2)
end

return {
    PlayerProfileAchievements = src2.new(src)(v1)
}
