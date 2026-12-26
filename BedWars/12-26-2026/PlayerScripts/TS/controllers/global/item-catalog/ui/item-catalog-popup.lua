-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty, GamepadUIUtil = out.ColorUtil, out.DeviceUtil, out.Empty, out.GamepadUIUtil
local ProgressBar, SlideIn, AudioManager = out.ProgressBar, out.SlideIn, out.AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContextActionService, RunService = services.ContextActionService, services.RunService
local ItemCatalogCollection = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item-catalog", "item-catalog-collection").ItemCatalogCollection
local ItemCatalogMetaCollectionMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item-catalog", "item-catalog-collection-meta").ItemCatalogMetaCollectionMeta
local ItemCatalogUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item-catalog", "item-catalog-util").ItemCatalogUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1, p2) -- line: 27
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), GamepadUIUtil (copy), ProgressBar (copy), SlideIn (copy), AudioManager (copy), Maid (copy), src (copy), ContextActionService (copy), RunService (copy), ItemCatalogCollection (copy), ItemCatalogMetaCollectionMeta (copy), ItemCatalogUtil (copy), getItemMeta (copy), GameSound (copy), images (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()
    local v3, v4 = useState(32)
    local v5, v6 = useState(0)

    useEffect(function() -- line: 33
        -- upvalues: p1 (copy), v2 (copy), v4 (copy), v6 (copy), Maid (copy), ContextActionService (copy), RunService (copy)
        local v7 = Maid.new()
        local v8 = v2:getValue()

        if v8 then
            v7:GiveTask(v8:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- line: 38
                -- upvalues: v8 (copy), v4 (copy)
                v4((math.round(v8.AbsoluteSize.Y / 544 * 32)))
            end))
        end

        v7:GiveTask(RunService.Heartbeat:Connect(function(p3) -- line: 44
            -- upvalues: v6 (copy)
            v6(function(p4) -- line: 45
                -- upvalues: p3 (copy)
                return p4 + p3
            end)
        end))

        local v11 = true

        v7:GiveTask(function() -- line: 50
            -- upvalues: v11 (ref)
            v11 = false
        end)
        task.delay(15, function() -- line: 53
            -- upvalues: v11 (ref), p1 (copy)
            if not v11 then
                return nil
            end

            p1.closeMenu()
        end)
        ContextActionService:BindAction("close-item-catalog-popup", function(_, p6, _) -- line: 61
            -- upvalues: p1 (copy)
            if p6 ~= Enum.UserInputState.Begin then
                return nil
            end

            p1.closeMenu()
        end, false, Enum.KeyCode.ButtonB)
        v7:GiveTask(function() -- line: 67
            -- upvalues: ContextActionService (copy)
            ContextActionService:UnbindAction("close-item-catalog-popup")
        end)

        return function() -- line: 70
            -- upvalues: v7 (copy)
            v7:DoCleaning()
        end
    end, {})

    local v12 = getItemMeta(p1.itemType)
    local itemCatalog = v12.itemCatalog
    local v13 = if itemCatalog == nil then itemCatalog else itemCatalog.summary

    if v13 == nil then
        v13 = v12.description

        if v13 == nil then
            v13 = ""
        end
    end

    if itemCatalog ~= nil then
        itemCatalog = itemCatalog.collection
    end

    if itemCatalog == nil then
        itemCatalog = ItemCatalogCollection.DEFAULT
    end

    local v14 = ItemCatalogMetaCollectionMeta[itemCatalog]
    local n1 = 0

    for _ in ItemCatalogUtil:getAllCollectionElements(itemCatalog) do
        n1 += 1
    end

    local t1 = {}
    local v15 = #t1
    local t2 = {
        StartPosition = UDim2.fromScale(0.1, 0)
    }
    local t3 = {}
    local v16 = #t3
    local t4 = {
        Size = UDim2.fromScale(0.25751421608448416, 0.35393623942745606),
        Position = UDim2.fromScale(0.9853777416734363, 0.5),
        AnchorPoint = Vector2.new(1, 0.5),
        Image = images.ui.shop.item_catalog_panel_background,
        ImageTransparency = 0.8,
        BackgroundTransparency = 0.25,
        BackgroundColor3 = ColorUtil.BLACK,
        ScaleType = Enum.ScaleType.Crop,
        [src.Ref] = v2
    }
    local t5 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1.1654411764705883
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.04, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.007886435331230283, 0)
        }),
        src.createElement(Empty, {
            LayoutOrder = 0
        }),
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Image = images.ui.shop.item_catalog_panel_title,
            Size = UDim2.fromScale(0.7586750788643533, 0.17463235294117646)
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 5.063157894736842
            }),
            src.createElement("TextLabel", {
                TextScaled = true,
                BackgroundTransparency = 1,
                Text = "Item Catalog",
                Size = UDim2.fromScale(0.5446985446985447, 0.5789473684210527),
                TextColor3 = ColorUtil.hexColor(16771765),
                Font = Enum.Font.ArialBold,
                Position = UDim2.fromScale(0.5, 0.05263157894736842),
                AnchorPoint = Vector2.new(0.5, 0)
            })
        })
    }
    local v17 = #t5
    local t6 = {
        LayoutOrder = 2,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0.3602941176470588)
    }
    local t7 = {}
    local v18 = #t7
    local t8 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.7760252365930599, 0.8520408163265306),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t9 = {
        src.createElement("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.026813880126182965),
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center
        }),
        src.createElement("Frame", {
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(0.3394308943089431, 1),
            Position = UDim2.fromScale(0, 0.5),
            AnchorPoint = Vector2.new(0, 0.5)
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            }),
            src.createElement("Frame", {
                BackgroundTransparency = 0.85,
                Size = UDim2.fromScale(0.718562874251497, 0.718562874251497),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundColor3 = ColorUtil.BLACK
            }, {
                src.createElement("UIStroke", {
                    Thickness = 1,
                    Color = ColorUtil.hexColor(16758784)
                })
            }),
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                ImageTransparency = 0.5,
                Image = v12.image,
                Size = UDim2.fromScale(1, 1),
                Position = UDim2.fromScale(0.02, 0.02),
                ImageColor3 = ColorUtil.BLACK
            }),
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                Image = v12.image,
                Size = UDim2.fromScale(1, 1)
            })
        })
    }
    local v19 = #t9
    local t10 = {
        LayoutOrder = 2,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.7032520325203252, 0.718562874251497)
    }
    local t11 = {
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextScaled = true,
            Text = v12.displayName,
            TextXAlignment = Enum.TextXAlignment.Left,
            Size = UDim2.fromScale(1, 0.2833333333333333),
            TextColor3 = ColorUtil.hexColor(16318462),
            Font = Enum.Font.ArialBold
        })
    }
    local v20 = #t11
    local displayLabel = v14.displayLabel

    displayLabel = displayLabel and src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextScaled = true,
        Text = v14.displayLabel.name .. " (" .. tostring((math.round(100 * (p1.collectionProgress / n1)))) .. "%)",
        TextXAlignment = Enum.TextXAlignment.Left,
        Size = UDim2.fromScale(1, 0.2),
        TextColor3 = v14.displayLabel.color,
        Font = Enum.Font.ArialBold,
        Position = UDim2.fromScale(0, 1),
        AnchorPoint = Vector2.new(0, 1)
    })

    if displayLabel then
        t11[v20 + 1] = displayLabel
    end

    t9[v19 + 1] = src.createElement("Frame", t10, t11)
    t7[v18 + 1] = src.createElement("Frame", t8, t9)
    t5[v17 + 1] = src.createElement("Frame", t6, t7)
    t5[v17 + 2] = src.createElement("TextLabel", {
        LayoutOrder = 3,
        TextWrap = true,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.9353312302839116, 0.3088235294117647),
        TextSize = v3,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Top,
        TextColor3 = ColorUtil.hexColor(16318462),
        Text = v13,
        Font = Enum.Font.Arial
    })

    local t13 = {
        LayoutOrder = 3,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0.07352941176470588)
    }
    local t14 = {
        src.createElement("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            Padding = UDim.new(0.02050473186119874)
        })
    }
    local v23 = #t14
    local t15 = {
        Size = UDim2.fromScale(0.1719242902208202, 1),
        LayoutOrder = 1,
        BackgroundTransparency = 1,
        TextTransparency = 0.7,
        TextColor3 = ColorUtil.hexColor(16318462),
        Text = "CLOSE",
        TextScaled = true,
        [src.Event.Activated] = function() -- line: 288
            -- upvalues: p1 (copy), AudioManager (copy), GameSound (copy)
            p1.closeMenu()
            AudioManager:playAudio(GameSound.UI_CLOSE_2)
        end
    }
    local t16 = {}
    local v24 = #t16
    local v25 = v5 > 5 and src.createElement(ProgressBar, {
        AcceptZero = true,
        BarColor = ColorUtil.hexColor(5329233),
        BarBackgroundColor = ColorUtil.hexColor(2630435),
        Progress = math.clamp(1 - math.max(v5 - 5, 0) / 10, 0, 1),
        Size = UDim2.fromScale(1, 0.08823529411764706),
        Position = UDim2.fromScale(0.5, 1.02),
        AnchorPoint = Vector2.new(0.5, 0)
    })

    if v25 then
        t16[v24 + 1] = v25
    end

    t14[v23 + 1] = src.createElement("TextButton", t15, t16)

    local v28 = DeviceUtil.isGamepadControls() and src.createElement("ImageLabel", {
        LayoutOrder = 1,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.08990536277602523, 1),
        Image = GamepadUIUtil:getIconForKeycode(Enum.KeyCode.ButtonB)
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })

    if v28 then
        t14[v23 + 2] = v28
    end

    t5[v17 + 3] = src.createElement("Frame", t13, t14)
    t3[v16 + 1] = src.createElement("ImageLabel", t4, t5)
    t1[v15 + 1] = src.createElement(SlideIn, t2, t3)

    return src.createElement("ScreenGui", {}, t1)
end

local v29 = src2.new(src)(v1)

return {
    ItemCatalogPopup = src3.connect(function(_, p9) -- line: 327
        local t18 = {}

        for v30, v31 in p9 do
            t18[v30] = v31
        end

        return t18
    end)(v29)
}
