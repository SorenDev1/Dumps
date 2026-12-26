-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, Empty, TooltipContainer = out.AutoSizedText, out.ColorUtil, out.Empty, out.TooltipContainer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local PvPArenaConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "pvp-arena-config").PvPArenaConfig
local PvPArenaStageType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "pvp-arena-types").PvPArenaStageType
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local PvPArenaRoundIcon = RuntimeLib.import(script, script.Parent, "pvp-arena-round-icon").PvPArenaRoundIcon

local function v1(p1, p2) -- line: 15
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), Empty (copy), TooltipContainer (copy), src (copy), PvPArenaConfig (copy), PvPArenaStageType (copy), BedwarsImageId (copy), Theme (copy), PvPArenaRoundIcon (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState("")

    useEffect(function() -- line: 19
        -- upvalues: p1 (copy), v3 (copy), PvPArenaConfig (copy)
        v3(PvPArenaConfig.getIconType(PvPArenaConfig.getStageType(p1.stageNumber)))
    end, { p1.stageNumber })

    local t1 = {}
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v4, v5 in FrameProps do
            t1[v4] = v5
        end
    end

    local t2 = {}
    local v6 = #t2
    local t3 = {
        iconImage = v2,
        ImageTransparency = p1.ImageTransparency,
        ImageColor3 = p1.ImageColor3,
        Position = UDim2.fromScale(0.5, 0.5)
    }
    local FrameProps2 = p1.FrameProps

    t3.ZIndex = if FrameProps2 ~= nil then FrameProps2.ZIndex else FrameProps2
    t2[v6 + 1] = src.createElement(PvPArenaRoundIcon, t3)

    local v7 = PvPArenaConfig.isIntermissionStage(p1.stageNumber)

    v7 = v7 and src.createElement(TooltipContainer, {}, {
        src.createElement(AutoSizedText, {
            RichText = true,
            Text = PvPArenaConfig.getStageType(p1.stageNumber) == PvPArenaStageType.INTERMISSON and "<u>Intermission</u>\nPurchase items from the shop with your gold." or "<u>Relic Selection</u>\nSelect your relic to become stronger.\nPurchase items from the shop with your gold.",
            TextXAlignment = Enum.TextXAlignment.Left
        })
    })

    if v7 then
        t2[v6 + 2] = v7
    end

    local v8 = #t2
    local v9 = not PvPArenaConfig.isIntermissionStage(p1.stageNumber)

    if v9 then
        local t6 = {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(1, 1)
        }
        local FrameProps = p1.FrameProps

        t6.ZIndex = if FrameProps ~= nil then FrameProps.ZIndex else FrameProps

        local v10 = PvPArenaConfig.isRewardRound(p1.roundNumber)

        if v10 then
            local t7 = {
                Size = UDim2.fromScale(0.8, 0.8),
                Position = UDim2.fromScale(1, 1),
                AnchorPoint = Vector2.new(0.75, 0.75)
            }
            local FrameProps = p1.FrameProps

            t7.ZIndex = if FrameProps ~= nil then FrameProps.ZIndex else FrameProps

            local t8 = {}
            local v11 = #t8
            local t9 = {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Image = BedwarsImageId.STAR_SOLID,
                ImageColor3 = Theme.mcGold
            }
            local FrameProps2 = p1.FrameProps

            t9.ZIndex = if FrameProps2 ~= nil then FrameProps2.ZIndex else FrameProps2
            t8[v11 + 1] = src.createElement("ImageLabel", t9, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            })

            local t10 = {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0.75, 0.75),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Image = BedwarsImageId.STAR_SOLID,
                ImageColor3 = Theme.mcYellow
            }
            local FrameProps3 = p1.FrameProps

            t10.ZIndex = if FrameProps3 ~= nil then FrameProps3.ZIndex else FrameProps3
            t8[v11 + 2] = src.createElement("ImageLabel", t10, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            })
            v10 = src.createElement(Empty, t7, t8)
        end

        local t13 = {
            src.createElement(TooltipContainer, {}, {
                src.createElement(AutoSizedText, {
                    RichText = true,
                    Text = "<u>Round: " .. tostring(p1.roundNumber) .. "</u>\n" .. (if PvPArenaConfig.isRewardRound(p1.roundNumber) then "<b>Winning Team:</b>\n\t<font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\">+" .. tostring(PvPArenaConfig.ROUND_TEAM_HEAL_AMOUNT) .. "</font> Team Health\n\t<font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\">+1</font> Reroll\n" else "") .. "<b>Losing Team:</b> <font color=\"" .. ColorUtil.richTextColor(Theme.mcRed) .. "\">-" .. tostring(PvPArenaConfig.getTeamDamage(p1.roundNumber)) .. "</font> Team Health",
                    TextXAlignment = Enum.TextXAlignment.Left
                })
            })
        }
        local v16 = #t13

        if v10 then
            t13[v16 + 1] = v10
        end

        v9 = src.createElement(Empty, t6, t13)
    end

    if v9 then
        t2[v8 + 1] = v9
    end

    return src.createElement(Empty, t1, t2)
end

return {
    PvPArenaRoundIconContainer = src2.new(src)(v1)
}
