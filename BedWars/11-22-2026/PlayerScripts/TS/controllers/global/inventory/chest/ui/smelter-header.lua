-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, Button, Empty, ProgressBar = out.AutoSizedText, out.Button, out.Empty, out.ProgressBar
local TooltipContainer = out.TooltipContainer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local LuckyBlockSmelterUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "lucky-block-smelter", "lucky-block-smelter-util").LuckyBlockSmelterUtil
local LuckyBlockRarity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "lucky-block", "lucky-block-drop-enums").LuckyBlockRarity
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local SmelterHeader = src.Component:extend("SmelterHeader")

function SmelterHeader.init(_, _) -- line: 18
end

function SmelterHeader.didMount(_) -- line: 20
end

function SmelterHeader.willUnmount(_) -- line: 22
end

function SmelterHeader.render(p5) -- line: 24
    -- upvalues: RuntimeLib (copy), AutoSizedText (copy), Button (copy), Empty (copy), ProgressBar (copy), TooltipContainer (copy), src (copy), Players (copy), LuckyBlockSmelterUtil (copy), LuckyBlockRarity (copy), default (copy), Theme (copy)
    local v2 = math.min(p5.props.SmeltPoints / 0.8, 1)
    local v3 = p5.props.SmeltPoints >= 0.03
    local v4 = RuntimeLib.async(function() -- line: 27
        -- upvalues: v3 (copy), RuntimeLib (copy), Players (copy), default (copy)
        if not v3 then
            return nil
        end

        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character:FindFirstChild("ObservedChestFolder")
        end

        local v5 = RuntimeLib.await(Character)

        if if v5 == nil then v5 else v5.Value then
            default.Client:Get("SmeltChestContentsRequested"):SendToServer({
                chestFolder = v5.Value
            })
        end
    end)
    local v6 = LuckyBlockSmelterUtil.getGuaranteedLowestRarityFromSmeltPoints(p5.props.SmeltPoints)
    local v7 = if v6 ~= 0 and v6 == v6 and v6 then LuckyBlockSmelterUtil.RarityEffectColors[v6] else LuckyBlockSmelterUtil.RarityEffectColors[LuckyBlockRarity.COMMON]
    local v8 = if v6 ~= 0 and v6 == v6 and v6 then LuckyBlockSmelterUtil.guaranteedRarityToWeightedSelect[v6] else nil

    if p5.props.Compact then
        local v9 = if v8 == nil then v8 else v8:getCumulativeWeight()

        if v9 == nil then
            v9 = 1
        end

        if v8 ~= nil then
            local v10 = v8:getObjects()
            local v11 = v9

            local function v12(p6) -- line: 70
                -- upvalues: v11 (copy), LuckyBlockRarity (copy)
                local v13 = LuckyBlockRarity[p6.luckyBlockRarity]
                local v14 = p6.weight / v11 * 100

                return {
                    full = v13 .. ": " .. tostring(v14) .. "%",
                    compact = string.sub(v13, 1, 1) .. " " .. tostring(math.round(v14 * 10) / 10) .. "%"
                }
            end

            v8 = table.create(#v10)

            for v18, v19 in v10 do
                v8[v18] = v12(v19, v18 - 1, v10)
            end
        end

        if v8 == nil then
            v8 = {}
        end

        local t2 = {
            Size = p5.props.Size or UDim2.new(1, 0, 0, 40)
        }
        local t3 = {}
        local v20 = #t3
        local t4 = {
            Size = UDim2.new(1, -104, 0, 18)
        }

        if #v8 > 0 then
            local function v21(p7) -- line: 101
                return p7.compact
            end

            local v22 = table.create(#v8)

            for v23, v24 in v8 do
                local _ = v23 - 1

                v22[v23] = v24.compact
            end

            t4.Text = table.concat(v22, " • ")
        else
            t4.Text = "Min. rarity: COMMON"
        end

        t4.TextScaled = true
        t4.Font = "Roboto"
        t4.TextColor3 = Color3.fromRGB(255, 255, 255)
        t4.TextXAlignment = "Left"
        t4.BackgroundTransparency = 1

        local t5 = {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 14
            })
        }
        local v25 = #t5

        local function v26(p8) -- line: 126
            -- upvalues: AutoSizedText (copy), src (copy)
            return src.createElement(AutoSizedText, {
                TextSize = 14,
                Text = p8.full,
                Font = Enum.Font.Roboto,
                Limits = Vector2.new(300, 60)
            })
        end

        local v27 = table.create(#v8)

        for v28, v29 in v8 do
            v27[v28] = v26(v29, v28 - 1, v8)
        end

        local t6 = {}
        local v30 = #t6

        for v31, v32 in v27 do
            t6[v30 + v31] = v32
        end

        t5[v25 + 1] = src.createElement(TooltipContainer, {}, t6)
        t3[v20 + 1] = src.createElement("TextLabel", t4, t5)
        t3[v20 + 2] = src.createElement(Empty, {
            Size = UDim2.new(1, -104, 0, 16),
            Position = UDim2.fromOffset(0, 24)
        }, {
            src.createElement(ProgressBar, {
                Size = UDim2.fromScale(1, 1),
                Progress = v2,
                BarColor = v7,
                BarBackgroundColor = Theme.backgroundTertiary
            })
        })
        t3[v20 + 3] = src.createElement(Button, {
            Text = "<b>SMELT</b>",
            Size = UDim2.fromOffset(96, 40),
            Position = UDim2.fromScale(1, 0),
            AnchorPoint = Vector2.new(1, 0),
            BackgroundColor3 = if v3 then Theme.backgroundSuccess else Theme.backgroundError,
            OnClick = v4
        })

        return src.createElement(Empty, t2, t3)
    end

    local t8 = {}

    if v8 then
        local v34 = v8:getCumulativeWeight()
        local v35 = v8:getObjects()

        local function v36(p9) -- line: 172
            -- upvalues: t8 (copy), v34 (copy), src (copy), LuckyBlockSmelterUtil (copy), LuckyBlockRarity (copy)
            local v37 = p9.weight / v34 * 100
            local v38 = LuckyBlockSmelterUtil.RarityEffectColors[p9.luckyBlockRarity]
            local v39 = LuckyBlockRarity[p9.luckyBlockRarity]
            local t9 = {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(0, 1),
                AutomaticSize = Enum.AutomaticSize.X
            }
            local t10 = {
                src.createElement("UIListLayout", {
                    FillDirection = "Horizontal",
                    HorizontalAlignment = "Left",
                    VerticalAlignment = "Center",
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0.04, 0)
                })
            }
            local v40 = #t10
            local v41 = v38 and src.createElement("Frame", {
                BackgroundTransparency = 0,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = v38,
                SizeConstraint = Enum.SizeConstraint.RelativeYY
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(1)
                }),
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            })

            if v41 then
                t10[v40 + 1] = v41
            end

            t10[#t10 + 1] = src.createElement("TextLabel", {
                Font = "Roboto",
                RichText = true,
                TextScaled = true,
                BackgroundTransparency = 1,
                Text = v39 .. ": <b>" .. tostring(v37) .. "%</b>",
                Size = UDim2.fromScale(0, 1),
                AutomaticSize = Enum.AutomaticSize.X,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextColor3 = Color3.fromRGB(255, 255, 255)
            })
            table.insert(t8, (src.createElement("Frame", t9, t10)))
        end

        for v43, v44 in v35 do
            v36(v44, v43 - 1, v35)
        end
    end

    local t11 = {
        LayoutOrder = 0,
        Size = p5.props.Size or UDim2.fromScale(1, 0.4)
    }
    local t12 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.05, 0)
        })
    }
    local v45 = #t12
    local t13 = {
        Size = UDim2.fromScale(1, 0.1)
    }
    local t14 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Left",
            VerticalAlignment = "Center",
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.03, 0)
        })
    }
    local v46 = #t14

    for v47, v48 in t8 do
        t14[v46 + v47] = v48
    end

    t12[v45 + 1] = src.createElement(Empty, t13, t14)
    t12[v45 + 2] = src.createElement(ProgressBar, {
        LayoutOrder = 0,
        Size = UDim2.fromScale(1, 0.35),
        Progress = v2,
        BarColor = v7,
        BarBackgroundColor = Theme.backgroundTertiary
    })
    t12.SmeltButton = src.createElement(Button, {
        Text = "<b>SMELT</b>",
        LayoutOrder = 1,
        Size = UDim2.fromScale(0.3, 0.3),
        BackgroundColor3 = if v3 then Theme.backgroundSuccess else Theme.backgroundError,
        OnClick = v4
    })

    return src.createElement(Empty, t11, t12)
end

return {
    SmelterHeader = SmelterHeader
}
