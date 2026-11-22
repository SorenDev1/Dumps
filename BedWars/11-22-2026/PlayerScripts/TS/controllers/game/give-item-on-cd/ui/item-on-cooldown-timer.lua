-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, Empty, TooltipContainer = out.AutoSizedText, out.ColorUtil, out.Empty, out.TooltipContainer
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, Workspace = services.Players, services.Workspace
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta

local function v1(p1, p2) -- line: 17
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), Empty (copy), TooltipContainer (copy), Maid (copy), src (copy), Players (copy), Workspace (copy), BedwarsImageId (copy), InventoryUtil (copy), getItemMeta (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2 = "Next" .. p1.itemType .. "ReceiveTime"
    local Attribute = Players.LocalPlayer:GetAttribute(v2)

    if Attribute == nil then
        Attribute = 0
    end

    local v3, v4 = useState(Attribute)
    local v5, v6 = useState(0)
    local v7, v8 = useState(false)

    useEffect(function() -- line: 29
        -- upvalues: v2 (copy), v4 (copy), Maid (copy), Players (copy)
        local v9 = Maid.new()

        v9:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal(v2):Connect(function() -- line: 31
            -- upvalues: v2 (copy), v4 (copy), Players (copy)
            local Attribute = Players.LocalPlayer:GetAttribute(v2)

            if Attribute ~= 0 and Attribute == Attribute and Attribute then
                v4(Attribute)
            end
        end))

        return function() -- line: 37
            -- upvalues: v9 (copy)
            v9:DoCleaning()
        end
    end)
    useEffect(function() -- line: 41
        -- upvalues: p1 (copy), v3 (copy), v6 (copy), v8 (copy), Players (copy), Workspace (copy), InventoryUtil (copy)
        local v10 = true
        local v11

        v11 = function() -- line: 44
            -- upvalues: v11 (ref), v10 (ref), p1 (copy), v3 (copy), v6 (copy), v8 (copy), Players (copy), Workspace (copy), InventoryUtil (copy)
            task.delay(1, function() -- line: 45
                -- upvalues: v11 (ref), v10 (ref), p1 (copy), v3 (copy), v6 (copy), v8 (copy), Players (copy), Workspace (copy), InventoryUtil (copy)
                if not v10 then
                    return nil
                end

                if InventoryUtil.getAmount(Players.LocalPlayer, p1.itemType) >= p1.maxAmount then
                    v8(true)
                else
                    v8(false)
                end

                v6((math.clamp(1 - math.round(v3 - Workspace:GetServerTimeNow()) / p1.interval, 0, 1)))
                v11()
            end)
        end

        v11()

        return function() -- line: 62
            -- upvalues: v10 (ref)
            v10 = false
        end
    end, { v3 })

    local displayName = getItemMeta(p1.itemType).displayName
    local t1 = {
        BackgroundTransparency = 0.6,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.1, 1),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    }
    local t4 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(2)
        }),
        src.createElement(TooltipContainer, {}, {
            src.createElement(AutoSizedText, {
                TextSize = 16,
                Text = displayName .. " Item Timer",
                Font = Enum.Font.SourceSansBold,
                Limits = Vector2.new(300, 60)
            }),
            src.createElement(AutoSizedText, {
                TextSize = 14,
                Text = "When the bar fills up you will receive another " .. displayName,
                Font = Enum.Font.SourceSans,
                TextColor3 = Color3.fromRGB(191, 191, 191),
                TextXAlignment = Enum.TextXAlignment.Left,
                Limits = Vector2.new(300, 60)
            }),
            src.createElement(AutoSizedText, {
                TextSize = 14,
                RichText = true,
                Text = "Max " .. displayName .. "s: " .. tostring(p1.maxAmount),
                Font = Enum.Font.SourceSans,
                TextColor3 = Color3.fromRGB(191, 191, 191),
                TextXAlignment = Enum.TextXAlignment.Left,
                Limits = Vector2.new(300, 60)
            })
        })
    }
    local _ = #t4
    local t5 = {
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
                Size = UDim2.fromScale(1, (math.clamp(v5, 0, 1)))
            }, {
                src.createElement("UIGradient", {
                    Rotation = 60,
                    Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, ColorUtil.brighten(Color3.fromRGB(209, 135, 64), 0.9)),
                        ColorSequenceKeypoint.new(1, ColorUtil.darken(Color3.fromRGB(209, 135, 64), 0.9))
                    })
                }),
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(4)
                })
            })
        })
    }
    local v18 = #t6
    local t7 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.5, 1)
    }
    local image = getItemMeta(p1.itemType).image

    t7.Image = if image == nil then BedwarsImageId.WORLD_EDIT_ROTATE else image
    t7.BackgroundTransparency = 1
    t6[v18 + 1] = src.createElement("ImageLabel", t7)

    local v19 = v7 and src.createElement(AutoSizedText, {
        Text = "MAX",
        TextSize = 14,
        Font = Enum.Font.SourceSansBold,
        TextColor3 = Color3.fromRGB(255, 89, 89),
        TextYAlignment = Enum.TextYAlignment.Center
    })

    if v19 then
        t6[v18 + 2] = v19
    end

    t4.Container = src.createElement(Empty, t5, t6)

    return src.createFragment({
        [p1.itemType .. "Timer"] = src.createElement("Frame", t1, t4)
    })
end

return {
    GiveItemOnCooldownApp = src2.new(src)(v1)
}
