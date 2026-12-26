-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, Empty, TooltipContainer = out.AutoSizedText, out.ColorUtil, out.Empty, out.TooltipContainer
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, Workspace = services.CollectionService, services.Players, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local JellyfishBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit", "jellyfish", "jellyfish-kit-util").JellyfishBalance
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(_, p2) -- line: 20
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), Empty (copy), TooltipContainer (copy), Maid (copy), src (copy), CollectionService (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), InventoryUtil (copy), ItemType (copy), JellyfishBalance (copy), images (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local NextJellyfishReceiveTime = Players.LocalPlayer:GetAttribute("NextJellyfishReceiveTime")

    if NextJellyfishReceiveTime == nil then
        NextJellyfishReceiveTime = 0
    end

    local v2, v3 = useState(NextJellyfishReceiveTime)
    local v4, v5 = useState(0)
    local v6, v7 = useState(false)

    useEffect(function() -- line: 31
        -- upvalues: v3 (copy), Maid (copy), Players (copy)
        local v8 = Maid.new()

        v8:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("NextJellyfishReceiveTime"):Connect(function() -- line: 33
            -- upvalues: v3 (copy), Players (copy)
            local NextJellyfishReceiveTime = Players.LocalPlayer:GetAttribute("NextJellyfishReceiveTime")

            if NextJellyfishReceiveTime ~= 0 and NextJellyfishReceiveTime == NextJellyfishReceiveTime and NextJellyfishReceiveTime then
                v3(NextJellyfishReceiveTime)
            end
        end))

        return function() -- line: 39
            -- upvalues: v8 (copy)
            v8:DoCleaning()
        end
    end)
    useEffect(function() -- line: 43
        -- upvalues: v2 (copy), v5 (copy), v7 (copy), CollectionService (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), InventoryUtil (copy), ItemType (copy), JellyfishBalance (copy)
        local v9 = true
        local v10

        v10 = function() -- line: 46
            -- upvalues: v10 (ref), v9 (ref), v2 (copy), v5 (copy), v7 (copy), CollectionService (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), InventoryUtil (copy), ItemType (copy), JellyfishBalance (copy)
            task.delay(1, function() -- line: 47
                -- upvalues: v10 (ref), v9 (ref), v2 (copy), v5 (copy), v7 (copy), CollectionService (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), InventoryUtil (copy), ItemType (copy), JellyfishBalance (copy)
                if not v9 then
                    return nil
                end

                local jellyfish = CollectionService:GetTagged("jellyfish")

                local function v11(p3) -- line: 52
                    -- upvalues: Players (copy)
                    return p3:GetAttribute("PlacedByUserId") == Players.LocalPlayer.UserId
                end

                local t1 = {}
                local n1 = 0

                for v12, v13 in jellyfish do
                    local _ = v12 - 1

                    if v13:GetAttribute("PlacedByUserId") == Players.LocalPlayer.UserId == true then
                        n1 += 1
                        t1[n1] = v13
                    end
                end

                if #t1 + InventoryUtil.getAmount(Players.LocalPlayer, ItemType.JELLYFISH) >= JellyfishBalance.MaxJellyfishOwned then
                    v7(true)
                else
                    v7(false)
                end

                v5((math.clamp(1 - math.round(v2 - Workspace:GetServerTimeNow()) / ClientSyncEvents.AbilityCooldownModifierCheck:fire(JellyfishBalance.GetJellyfishTime).cooldown, 0, 1)))
                v10()
            end)
        end

        v10()

        return function() -- line: 80
            -- upvalues: v9 (ref)
            v9 = false
        end
    end, { v2 })

    local t2 = {
        BackgroundTransparency = 0.6,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.1, 1),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    }
    local t5 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(2)
        }),
        src.createElement(TooltipContainer, {}, {
            src.createElement(AutoSizedText, {
                Text = "Jellyfish Spawn Timer",
                TextSize = 16,
                Font = Enum.Font.SourceSansBold,
                Limits = Vector2.new(300, 60)
            }),
            src.createElement(AutoSizedText, {
                Text = "When the bar fills up you will receive another jellyfish",
                TextSize = 14,
                Font = Enum.Font.SourceSans,
                TextColor3 = Color3.fromRGB(191, 191, 191),
                TextXAlignment = Enum.TextXAlignment.Left,
                Limits = Vector2.new(300, 60)
            }),
            src.createElement(AutoSizedText, {
                TextSize = 14,
                RichText = true,
                Text = "Max Jellyfish: <b><font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 74, 74)) .. "\">" .. tostring(JellyfishBalance.MaxJellyfishOwned) .. "</font></b> jellyfishes placed and/or in inventory",
                Font = Enum.Font.SourceSans,
                TextColor3 = Color3.fromRGB(191, 191, 191),
                TextXAlignment = Enum.TextXAlignment.Left,
                Limits = Vector2.new(300, 60)
            })
        })
    }
    local _ = #t5
    local t6 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t7 = {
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
                Size = UDim2.fromScale(1, (math.clamp(v4, 0, 1)))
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
            Image = images.kits.jellyfish.kill_feed_icon
        })
    }
    local v21 = #t7
    local v22 = v6 and src.createElement(AutoSizedText, {
        Text = "MAX",
        TextSize = 14,
        Font = Enum.Font.SourceSansBold,
        TextColor3 = Color3.fromRGB(255, 89, 89),
        TextYAlignment = Enum.TextYAlignment.Center
    })

    if v22 then
        t7[v21 + 1] = v22
    end

    t5.Container = src.createElement(Empty, t6, t7)

    return src.createFragment({
        JellyfishTimer = src.createElement("Frame", t2, t5)
    })
end

return {
    JellyfishItemTimerApp = src2.new(src)(v1)
}
