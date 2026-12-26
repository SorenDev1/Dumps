-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, TooltipContainer = out.AutoSizedText, out.ColorUtil, out.TooltipContainer
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local BedPlatingUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bed-plating", "bed-plating-util").BedPlatingUtil
local _ = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local TopBarTheme = RuntimeLib.import(script, script.Parent.Parent.Parent, "top-bar-theme").TopBarTheme

local function v1(p1, p2) -- line: 15
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), TooltipContainer (copy), src (copy), TopBarTheme (copy)
    local _, _ = p2.useState, p2.useEffect
    local v2 = ColorUtil.hexColor(p1.Team.colorHex)

    return (function() -- line: 21
        -- upvalues: p1 (copy), v2 (copy), AutoSizedText (copy), ColorUtil (copy), TooltipContainer (copy), src (copy), TopBarTheme (copy)
        local createElement = src.createElement
        local t1 = {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            Size = UDim2.fromOffset(18, 18),
            LayoutOrder = p1.LayoutOrder
        }
        local v4 = src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 3)
        })
        local v5 = src.createElement("UIStroke", {
            Thickness = 2,
            Color = if p1.IsLocalTeam then ColorUtil.WHITE else ColorUtil.darken(v2, 0.7)
        })
        local v6 = src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextSize = 16,
            TextStrokeTransparency = 0,
            ZIndex = 100,
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Text = tostring(p1.ActiveTeamMembers),
            FontFace = TopBarTheme.fontFace,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextStrokeColor3 = ColorUtil.BLACK
        })
        local createElement4 = src.createElement
        local t4 = {
            BorderSizePixel = 0,
            ZIndex = 99,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = v2
        }
        local v7 = if p1.IsBedAlive then 0 else 0.9
        local t5 = {}

        t5[1] = v4
        t5[2] = v5
        t5.NumTeamMembers = v6
        t4.BackgroundTransparency = v7

        local v8 = createElement4("Frame", t4, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 3)
            })
        })
        local createElement5 = src.createElement
        local t6 = {}
        local t7 = {
            src.createElement(AutoSizedText, {
                TextSize = 14,
                Text = string.upper(p1.Team.displayName) .. " BED",
                Font = Enum.Font.SourceSansBold,
                TextColor3 = v2,
                Limits = Vector2.new(300, 60)
            })
        }

        return createElement("Frame", t1, {
            [1] = v4,
            [2] = v5,
            NumTeamMembers = v6,
            t5[1],
            t5[2],
            v8,
            createElement5(TooltipContainer, t6, t7)
        })
    end)()
end

local v9 = src2.new(src)(v1)

return {
    HudTeamBox = src3.connect(function(p3, p4) -- line: 105
        -- upvalues: KnitClient (copy), Players (copy), BedPlatingUtil (copy)
        local t8 = {
            BedPlatingUtil.BedStatus.BED_PLATING_ACTIVE,
            BedPlatingUtil.BedStatus.BED_ALIVE
        }
        local v10 = p3.Bedwars.teamBedStatus[p4.Team.id]
        local v11 = table.find(t8, v10) ~= nil
        local v12 = KnitClient.Controllers.TeamController:getTeam(p4.Team.id)

        if v12 ~= nil then
            v12 = v12.members
        end

        local v13

        if v12 then
            local t9 = {}
            local v14 = #t9

            for v15, v16 in v12 do
                v14 += 1
                t9[v14] = { v15, v16 }
            end

            local v17 = #t9

            v13 = 0

            for i = 1, v17 do
                local v18 = t9[i]
                local _ = i - 1
                local v19 = v18[1]
                local _ = v18[2]
                local v20 = p3.Bedwars.finalDeaths[v19]
                local v21 = not Players:GetPlayerByUserId(v19)

                if not (v20 or v21) then
                    v13 += 1
                end
            end
        else
            v13 = 0
        end

        local t10 = {}

        for v22, v23 in p4 do
            t10[v22] = v23
        end

        t10.IsBedAlive = v11
        t10.ActiveTeamMembers = v13

        return t10
    end)(v9)
}
