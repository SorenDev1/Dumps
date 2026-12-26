-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 6
    -- upvalues: ColorUtil (copy), src (copy)
    local _ = p2.useState
    local t1 = {
        BackgroundTransparency = 1,
        LayoutOrder = 0,
        Size = UDim2.fromScale(1, 0.02)
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v2, v3 in FrameProps do
            t1[v2] = v3
        end
    end

    local t2 = {}
    local _ = #t2
    local t3 = {
        Size = UDim2.fromScale(1, 1)
    }
    local v4, v5

    if p1.DateAchieved ~= nil then
        if p1.Achieved then
            local DateAchieved = p1.DateAchieved

            v4 = if DateAchieved == "" then "" elseif DateAchieved then p1.DateAchieved else ""
            v5 = false
        else
            v5 = true
        end
    else
        v5 = true
    end

    t3.Text = if v5 then "Not yet achieved" else "Achieved " .. v4
    t3.TextScaled = true
    t3.Font = Enum.Font.Roboto
    t3.TextColor3 = ColorUtil.WHITE
    t3.BackgroundTransparency = 1
    t3.TextXAlignment = Enum.TextXAlignment.Right
    t3.LayoutOrder = 0
    t3.ZIndex = 10
    t2.AchievementDate = src.createElement("TextLabel", t3)

    return src.createFragment({
        SidebarTop = src.createElement("Frame", t1, t2)
    })
end

return {
    AchievementsSidebarTop = src2.new(src)(v1)
}
