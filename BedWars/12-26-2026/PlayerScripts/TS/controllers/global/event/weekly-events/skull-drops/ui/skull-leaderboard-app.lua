-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local SkullLeaderboardCore = RuntimeLib.import(script, script.Parent, "skull-leaderboard-core").SkullLeaderboardCore
local SkullLeaderBoardAppBase = src.PureComponent:extend("SkullLeaderBoardAppBase")

function SkullLeaderBoardAppBase.init(_) -- line: 9
end

function SkullLeaderBoardAppBase.render(p2) -- line: 11
    -- upvalues: src (copy), SkullLeaderboardCore (copy)
    local t1 = {
        LightInfluence = 0.25,
        Face = Enum.NormalId.Front,
        SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
    }
    local t2 = {}
    local v1 = #t2
    local t3 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.new(1, -30, 1, -30)
    }
    local t4 = {}
    local v2 = #t4
    local t5 = {}

    for v3, v4 in p2.props do
        t5[v3] = v4
    end

    t4[v2 + 1] = src.createElement(SkullLeaderboardCore, t5)
    t2[v1 + 1] = src.createElement("Frame", t3, t4)

    return src.createElement("SurfaceGui", t1, t2)
end

return {
    SkullLeaderboardApp = src2.connect(function(p3, p4) -- line: 36
        local t6 = {
            store = p3
        }

        for v5, v6 in p4 do
            t6[v5] = v6
        end

        return t6
    end)(SkullLeaderBoardAppBase)
}
