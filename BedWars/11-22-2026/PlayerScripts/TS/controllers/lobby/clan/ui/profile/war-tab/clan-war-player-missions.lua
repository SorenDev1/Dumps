-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, ColorUtil = out.AutoCanvasScrollingFrame, out.ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local ClanWarPlayerMissionDescription = RuntimeLib.import(script, script.Parent, "clan-war-player-mission-description").ClanWarPlayerMissionDescription

local function v1(p1, _) -- line: 10
    -- upvalues: AutoCanvasScrollingFrame (copy), ColorUtil (copy), src (copy), Theme (copy), ClanWarPlayerMissionDescription (copy)
    local t1 = {
        BorderSizePixel = 0,
        LayoutOrder = 4,
        Size = UDim2.fromScale(1, 0.8),
        BackgroundColor3 = Theme.backgroundSecondary
    }
    local t2 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 12)
        })
    }
    local v2 = #t2
    local clanWarMissionsData = p1.store.Lobby.clanWarMissionsData

    local function v3(p3, p4) -- line: 24
        -- upvalues: src (copy), ClanWarPlayerMissionDescription (copy)
        return src.createFragment({
            ["mission" .. tostring(p4)] = src.createElement(ClanWarPlayerMissionDescription, {
                mission = p3,
                missionIndex = p4
            })
        })
    end

    local v4 = table.create(#clanWarMissionsData)

    for v5, v6 in clanWarMissionsData do
        v4[v5] = v3(v6, v5 - 1, clanWarMissionsData)
    end

    local t3 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            Padding = UDim.new(0, 8),
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 5),
            PaddingLeft = UDim.new(0, 5)
        })
    }
    local v7 = #t3

    for v8, v9 in v4 do
        t3[v7 + v8] = v9
    end

    local v10 = #t3
    local v11 = #p1.store.Lobby.clanWarMissionsData == 0 and src.createElement("TextLabel", {
        Text = "<b>No missions (you might be too new to the clan). Check back next week.</b>",
        TextScaled = true,
        RichText = true,
        Font = "Roboto",
        TextXAlignment = "Left",
        TextYAlignment = "Center",
        BackgroundTransparency = 1,
        SizeConstraint = "RelativeYY",
        Size = UDim2.fromScale(1, 0.25),
        TextColor3 = ColorUtil.WHITE,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5)
    })

    if v11 then
        t3[v10 + 1] = v11
    end

    t2[v2 + 1] = src.createElement(AutoCanvasScrollingFrame, {}, t3)

    return src.createFragment({
        Missions = src.createElement("Frame", t1, t2)
    })
end

return {
    ClanWarPlayerMissions = src2.new(src)(v1)
}
