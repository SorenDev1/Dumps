-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, Empty, TooltipContainer = out.AutoSizedText, out.ColorUtil, out.Empty, out.TooltipContainer
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, Workspace = services.Players, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local SpiritSummonerBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spirit-summoner", "spirit-summoner-constants").SpiritSummonerBalance
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType

local function v1(_, p2) -- line: 18
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), Empty (copy), TooltipContainer (copy), Maid (copy), src (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), SpiritSummonerBalance (copy), getItemMeta (copy), ItemType (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local NextSummonStoneReceiveTime = Players.LocalPlayer:GetAttribute("NextSummonStoneReceiveTime")

    if NextSummonStoneReceiveTime == nil then
        NextSummonStoneReceiveTime = 0
    end

    local v2, v3 = useState(0)
    local v4, v5 = useState(NextSummonStoneReceiveTime)
    local v6, v7 = useState(false)

    useEffect(function() -- line: 29
        -- upvalues: v5 (copy), Maid (copy), Players (copy)
        local v8 = Maid.new()

        v8:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("NextSummonStoneReceiveTime"):Connect(function() -- line: 31
            -- upvalues: v5 (copy), Players (copy)
            local NextSummonStoneReceiveTime = Players.LocalPlayer:GetAttribute("NextSummonStoneReceiveTime")

            if NextSummonStoneReceiveTime ~= 0 and NextSummonStoneReceiveTime == NextSummonStoneReceiveTime and NextSummonStoneReceiveTime then
                v5(NextSummonStoneReceiveTime)
            end
        end))

        return function() -- line: 37
            -- upvalues: v8 (copy)
            v8:DoCleaning()
        end
    end)
    useEffect(function() -- line: 41
        -- upvalues: v3 (copy), v4 (copy), v7 (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), SpiritSummonerBalance (copy)
        local v9 = true
        local v10

        v10 = function() -- line: 44
            -- upvalues: v10 (ref), v9 (ref), v3 (copy), v4 (copy), v7 (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), SpiritSummonerBalance (copy)
            task.delay(1, function() -- line: 45
                -- upvalues: v10 (ref), v9 (ref), v3 (copy), v4 (copy), v7 (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), SpiritSummonerBalance (copy)
                if not v9 then
                    return nil
                end

                if Players.LocalPlayer:GetAttribute("DisableSummonStonePurchase") == true then
                    v7(true)
                else
                    v7(false)
                end

                v3((math.clamp(1 - math.round(v4 - Workspace:GetServerTimeNow()) / ClientSyncEvents.ResourceSpawnDelayModifierCheck:fire(SpiritSummonerBalance.PASSIVE_RECEIVE_TIME).spawnDelay, 0, 1)))
                v10()
            end)
        end

        v10()

        return function() -- line: 62
            -- upvalues: v9 (ref)
            v9 = false
        end
    end, { v4 })

    local t1 = {
        BackgroundTransparency = 0.6,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.1, 1),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    }
    local t2 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(2)
        }),
        src.createElement(TooltipContainer, {}, {
            src.createElement(AutoSizedText, {
                Text = "Summon Stone Timer",
                TextSize = 16,
                Font = Enum.Font.SourceSansBold,
                Limits = Vector2.new(300, 60)
            }),
            src.createElement(AutoSizedText, {
                Text = "When the bar fills up you will receive another summon stone",
                TextSize = 14,
                Font = Enum.Font.SourceSans,
                TextColor3 = Color3.fromRGB(191, 191, 191),
                TextXAlignment = Enum.TextXAlignment.Left,
                Limits = Vector2.new(300, 60)
            })
        })
    }
    local _ = #t2
    local t3 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t6 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        src.createElement("Frame", {
            LayoutOrder = 1,
            BackgroundTransparency = 0.5,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(0.1, 1),
            BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(4)
            }),
            src.createElement("Frame", {
                BorderSizePixel = 0,
                BackgroundColor3 = Color3.fromRGB(80, 150, 200),
                AnchorPoint = Vector2.new(0, 1),
                Position = UDim2.fromScale(0, 1),
                Size = UDim2.fromScale(1, if v6 then 1 else math.clamp(v2, 0, 1))
            }, {
                src.createElement("UIGradient", {
                    Rotation = 60,
                    Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, ColorUtil.brighten(Color3.fromRGB(80, 150, 200), 0.9)),
                        ColorSequenceKeypoint.new(1, ColorUtil.darken(Color3.fromRGB(80, 150, 200), 0.9))
                    })
                }),
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(4)
                })
            })
        }),
        src.createElement("ImageLabel", {
            LayoutOrder = 2,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.5, 1),
            Image = getItemMeta(ItemType.SUMMON_STONE).image
        })
    }
    local v16 = #t6
    local v17 = v6 and src.createElement(AutoSizedText, {
        Text = "MAX",
        TextSize = 14,
        Font = Enum.Font.SourceSansBold,
        TextColor3 = Color3.fromRGB(255, 89, 89),
        TextYAlignment = Enum.TextYAlignment.Center
    })

    if v17 then
        t6[v16 + 1] = v17
    end

    t2.Container = src.createElement(Empty, t3, t6)

    return src.createFragment({
        SummonStoneTimer = src.createElement("Frame", t1, t2)
    })
end

return {
    SummonStoneItemTimerApp = src2.new(src)(v1)
}
