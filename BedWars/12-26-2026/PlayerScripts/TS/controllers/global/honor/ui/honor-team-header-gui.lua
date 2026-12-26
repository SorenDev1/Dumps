-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, Empty = out.DeviceUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local tabListLayout = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "tab-list", "tab-list-config").tabListLayout

local function v1(p1, p2) -- line: 11
    -- upvalues: DeviceUtil (copy), Empty (copy), src (copy), tabListLayout (copy)
    local _ = p2.useState
    local v2 = p1.Team.name .. " Team"

    return src.createFragment({
        ["HonorTeamHeaderGUI_" .. p1.Team.id] = src.createElement(Empty, {
            LayoutOrder = -1,
            Size = UDim2.new(1, 0, 0, DeviceUtil.isSmallScreen() and 26 or 30)
        }, {
            src.createElement("Frame", {
                BorderSizePixel = 0,
                Size = UDim2.fromScale(DeviceUtil.isSmallScreen() and 0.6 or 0.3, 1),
                BackgroundColor3 = p1.Team.color,
                BackgroundTransparency = tabListLayout.bgTransparency.cardHeader,
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5)
            }, {
                src.createElement("UIPadding", {
                    PaddingTop = UDim.new(0.1, 0),
                    PaddingBottom = UDim.new(0.1, 0),
                    PaddingLeft = UDim.new(0.05, 0),
                    PaddingRight = UDim.new(0.05, 0)
                }),
                TeamName = src.createElement("TextLabel", {
                    AutomaticSize = "X",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    TextXAlignment = "Center",
                    TextSize = 32,
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(0, 1),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Text = v2,
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                    TextColor3 = p1.Team.color
                })
            })
        })
    })
end

local v4 = src2.new(src)(v1)

return {
    HonorTeamHeaderGUI = src3.connect(function(p3, p4) -- line: 52
        -- upvalues: getQueueMeta (copy)
        local t5 = {}
        local v5 = #t5

        for v6, v7 in p4.Team.members do
            v5 += 1
            t5[v5] = { v6, v7 }
        end

        local n1 = 0

        for i = 1, #t5 do
            local v9 = t5[i]
            local _ = i - 1
            local _ = v9[1]
            local v10 = v9[2]

            if not p3.Bedwars.finalDeaths[v10.userId] then
                n1 += 1
            end
        end

        local queueType = p3.Game.queueType

        if queueType and not getQueueMeta(queueType).disableTablistStats then
            local n2 = 0

            for i = 1, #t5 do
                local v12 = t5[i]
                local _ = i - 1
                local _ = v12[1]
                local v13 = v12[2]
                local v14 = p3.Bedwars.kills[v13.userId]

                if v14 ~= 0 and v14 == v14 and v14 then
                    n2 += v14
                end
            end
        end

        local t6 = {}

        for v15, v16 in p4 do
            t6[v15] = v16
        end

        t6.NumActiveMembers = n1

        return t6
    end)(v4)
}
