-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Empty, RandomUtil = out.Empty, out.RandomUtil
local RegionValues = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "lobby", "out").RegionValues
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local getMapMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "map", "map-meta").getMapMeta
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local TournamentQueueUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "tournament", "tournament-queue-util").TournamentQueueUtil

local function v2(_, p2) -- line: 13
    -- upvalues: Empty (copy), RandomUtil (copy), RegionValues (copy), v1 (copy), src (copy), getMapMeta (copy), getQueueMeta (copy), TournamentQueueUtil (copy)
    local _ = p2.useState

    TournamentQueueUtil.isTournamentQueueOpen(RegionValues.NA)

    local maps = getQueueMeta(TournamentQueueUtil.ActiveQueue).maps

    local function v3(p3) -- line: 18
        return p3.mapName
    end

    local v5 = table.create(#maps)

    for v6, v7 in maps do
        local _ = v6 - 1

        v5[v6] = v7.mapName
    end

    table.sort(v5)

    local function v8(p4) -- line: 30
        -- upvalues: getMapMeta (copy)
        local v9 = string.split(p4, "_")[1]
        local v10 = getMapMeta(p4)

        if v10 ~= nil then
            v10 = v10.mapImage
        end

        local v11 = if v9 == "" then v9 else v9 and v10

        return if v11 ~= "" and v11 then v10[v9] else nil
    end

    local t1 = {}
    local n1 = 0

    for v12, v13 in v5 do
        local _ = v12 - 1
        local v14 = string.split(v13, "_")[1]
        local v15 = getMapMeta(v13)

        if v15 ~= nil then
            v15 = v15.mapImage
        end

        local v16 = if v14 == "" then v14 else v14 and v15
        local v17 = if v16 ~= "" and v16 then v15[v14] else nil

        if v17 ~= nil then
            n1 += 1
            t1[n1] = v17
        end
    end

    local t2 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.4, 1)
    }
    local t3 = {}
    local _ = #t3
    local t4 = {
        LayoutOrder = 2,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromHex("6467A7")
    }
    local t5 = {}
    local _ = #t5
    local v18 = v1.values(RegionValues)

    local function v19(p5, p6) -- line: 74
        -- upvalues: Empty (copy), src (copy), TournamentQueueUtil (copy)
        return src.createFragment({
            [tostring(p5) .. " Schedule"] = src.createElement(Empty, {
                Size = UDim2.fromScale(1, 0.12),
                LayoutOrder = 3 + p6
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Vertical",
                    SortOrder = "LayoutOrder"
                }),
                [tostring(p5) .. " Schedule Title"] = src.createElement("TextLabel", {
                    TextScaled = true,
                    RichText = true,
                    Font = "Roboto",
                    TextXAlignment = "Left",
                    TextYAlignment = "Center",
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(1, 0.4),
                    Text = "<b>Next Tournament (" .. TournamentQueueUtil.convertRegionToText(p5) .. ")</b>",
                    TextColor3 = Color3.fromRGB(255, 255, 255)
                }),
                [tostring(p5) .. " Schedule Content"] = src.createElement("TextLabel", {
                    TextScaled = true,
                    RichText = true,
                    Font = "Roboto",
                    TextXAlignment = "Left",
                    TextYAlignment = "Center",
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    Size = UDim2.fromScale(1, 0.6),
                    Text = TournamentQueueUtil.getTournamentTimeRangesFormatted(p5),
                    TextColor3 = Color3.fromRGB(255, 255, 255)
                })
            })
        })
    end

    local v22 = table.create(#v18)

    for v23, v24 in v18 do
        v22[v23] = v19(v24, v23 - 1, v18)
    end

    local t9 = {
        Size = UDim2.fromScale(0.9, 0.95),
        Position = UDim2.fromScale(0.05, 0.025)
    }
    local t10 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            HorizontalAlignment = "Center",
            Padding = UDim.new(0.02, 0)
        }),
        MapImage = src.createElement("ImageLabel", {
            AutomaticSize = "Y",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = 1,
            Image = RandomUtil.fromList(unpack(t1)),
            Size = UDim2.fromScale(1, 0.3),
            ScaleType = Enum.ScaleType.Fit
        }),
        Title = src.createElement("TextLabel", {
            Text = "<b>Tournament BETA</b>",
            TextScaled = true,
            RichText = true,
            Font = "Roboto",
            TextXAlignment = "Left",
            TextYAlignment = "Center",
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 0.07),
            TextColor3 = Color3.fromRGB(255, 255, 255)
        })
    }
    local v25 = #t10

    for v26, v27 in v22 do
        t10[v25 + v26] = v27
    end

    local _ = #t10

    t10.Spacer1 = src.createElement(Empty, {
        Size = UDim2.fromScale(1, 0.03),
        LayoutOrder = #v1.values(RegionValues) + 3
    })
    t10.QueueMatchesText = src.createElement(Empty, {
        Size = UDim2.fromScale(1, 0.09),
        LayoutOrder = #v1.values(RegionValues) + 4
    }, {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.1, 0)
        }),
        ["Queue Text"] = src.createElement(Empty, {
            LayoutOrder = 1,
            Size = UDim2.fromScale(0.5, 1)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                SortOrder = "LayoutOrder"
            }),
            ["Queue Title"] = src.createElement("TextLabel", {
                Text = "<b>Queue</b>",
                TextScaled = true,
                RichText = true,
                Font = "Roboto",
                TextXAlignment = "Left",
                TextYAlignment = "Center",
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 0.5),
                TextColor3 = Color3.fromRGB(255, 255, 255)
            }),
            ["Queue Content"] = src.createElement("TextLabel", {
                TextScaled = true,
                RichText = true,
                Font = "Roboto",
                TextXAlignment = "Left",
                TextYAlignment = "Center",
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Size = UDim2.fromScale(1, 0.5),
                Text = getQueueMeta(TournamentQueueUtil.ActiveQueue).title,
                TextColor3 = Color3.fromRGB(255, 255, 255)
            })
        }),
        ["Matches Text"] = src.createElement(Empty, {
            LayoutOrder = 2,
            Size = UDim2.fromScale(0.4, 1)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                SortOrder = "LayoutOrder"
            }),
            ["Matches Title"] = src.createElement("TextLabel", {
                Text = "<b>Matches</b>",
                TextScaled = true,
                RichText = true,
                Font = "Roboto",
                TextXAlignment = "Left",
                TextYAlignment = "Center",
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 0.5),
                TextColor3 = Color3.fromRGB(255, 255, 255)
            }),
            ["Matches Content"] = src.createElement("TextLabel", {
                TextScaled = true,
                RichText = true,
                Font = "Roboto",
                TextXAlignment = "Left",
                TextYAlignment = "Center",
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Size = UDim2.fromScale(1, 0.5),
                Text = tostring(TournamentQueueUtil.TotalMatchesForBracket),
                TextColor3 = Color3.fromRGB(255, 255, 255)
            })
        })
    })
    t5.Content = src.createElement(Empty, t9, t10)
    t3.TournamentScheduleBG = src.createElement("Frame", t4, t5)

    return src.createFragment({
        ["Right Side - Tournament Schedule"] = src.createElement(Empty, t2, t3)
    })
end

return {
    TournamentFullSchedule = src2.new(src)(v2)
}
