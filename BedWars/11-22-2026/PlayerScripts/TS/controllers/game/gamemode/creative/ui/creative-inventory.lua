-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, AutoSizedText, DarkBackground, ScaleComponent = out.AutoCanvasScrollingFrame, out.AutoSizedText, out.DarkBackground, out.ScaleComponent
local SlideIn, TabsComponent, TooltipContainer, WidgetComponent = out.SlideIn, out.TabsComponent, out.TooltipContainer, out.WidgetComponent
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local AutoCompleteSearchbar = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "auto-complete-searchbar").AutoCompleteSearchbar
local ItemToolTip = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "item-tool-tip").ItemToolTip
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local items = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").items
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local v2 = v1.entries(items)

local function v3(p1, p2) -- line: 25
    local _ = p2[1]
    local v4 = p2[2]

    if not v4.removeFromCustoms then
        table.insert(p1, v4.displayName)
    end

    return p1
end

local t1 = {}

for i = 1, #v2 do
    local v5 = v2[i]
    local _ = i - 1
    local _ = v5[1]
    local v6 = v5[2]

    if not v6.removeFromCustoms then
        table.insert(t1, v6.displayName)
    end
end

local t2 = {}
local self = setmetatable({}, {
    __index = t2
})

self.ALL = "All"
t2.All = "ALL"
self.BLOCKS = "Blocks"
t2.Blocks = "BLOCKS"
self.COMBAT = "Combat"
t2.Combat = "COMBAT"
self.CONSUMABLES = "Consumables"
t2.Consumables = "CONSUMABLES"
self.TOOLS = "Tools"
t2.Tools = "TOOLS"
self.GADGETS = "Gadgets"
t2.Gadgets = "GADGETS"

local function v8(p3, p4) -- line: 63
    -- upvalues: Flamework (copy), AutoCanvasScrollingFrame (copy), AutoSizedText (copy), DarkBackground (copy), ScaleComponent (copy), SlideIn (copy), TabsComponent (copy), TooltipContainer (copy), WidgetComponent (copy), KnitClient (copy), v1 (copy), src (copy), AutoCompleteSearchbar (copy), ItemToolTip (copy), BedwarsAppIds (copy), BedwarsImageId (copy), items (copy), Theme (copy), t1 (copy), self (copy)
    local useState, useEffect = p4.useState, p4.useEffect
    local v9, v10 = useState(self.ALL)
    local _, v11 = useState({})
    local v12, v13 = useState({})
    local v14, v15 = useState("")

    useEffect(function() -- line: 70
        -- upvalues: v9 (copy), v11 (copy), v13 (copy), v15 (copy), v1 (copy), items (copy), self (copy)
        local t5 = {}

        if v9 == self.BLOCKS then
            local v16 = v1.entries(items)

            local function v17(p5) -- line: 74
                local _ = p5[1]
                local v18 = p5[2]

                return v18.block ~= nil and not v18.removeFromCustoms
            end

            t5 = {}

            local n1 = 0

            for v19, v20 in v16 do
                local _ = v19 - 1
                local _ = v20[1]
                local v21 = v20[2]

                if (v21.block ~= nil and not v21.removeFromCustoms) == true then
                    n1 += 1
                    t5[n1] = v20
                end
            end
        elseif v9 == self.COMBAT then
            local v22 = v1.entries(items)

            local function v23(p6) -- line: 92
                local _ = p6[1]
                local v24 = p6[2]

                return (v24.sword or v24.projectileSource) ~= nil and not v24.removeFromCustoms
            end

            t5 = {}

            local n2 = 0

            for v25, v26 in v22 do
                local _ = v25 - 1
                local _ = v26[1]
                local v27 = v26[2]

                if ((v27.sword or v27.projectileSource) ~= nil and not v27.removeFromCustoms) == true then
                    n2 += 1
                    t5[n2] = v26
                end
            end
        elseif v9 == self.CONSUMABLES then
            local v28 = v1.entries(items)

            local function v29(p7) -- line: 110
                local _ = p7[1]
                local v30 = p7[2]

                return v30.consumable ~= nil and not v30.removeFromCustoms
            end

            t5 = {}

            local n3 = 0

            for v31, v32 in v28 do
                local _ = v31 - 1
                local _ = v32[1]
                local v33 = v32[2]

                if (v33.consumable ~= nil and not v33.removeFromCustoms) == true then
                    n3 += 1
                    t5[n3] = v32
                end
            end
        elseif v9 == self.TOOLS then
            local v34 = v1.entries(items)

            local function v35(p8) -- line: 128
                local _ = p8[1]
                local v36 = p8[2]

                return v36.breakBlock ~= nil and not v36.removeFromCustoms
            end

            t5 = {}

            local n4 = 0

            for v37, v38 in v34 do
                local _ = v37 - 1
                local _ = v38[1]
                local v39 = v38[2]

                if (v39.breakBlock ~= nil and not v39.removeFromCustoms) == true then
                    n4 += 1
                    t5[n4] = v38
                end
            end
        elseif v9 == self.GADGETS then
            local v40 = v1.entries(items)

            local function v41(p9) -- line: 146
                local _ = p9[1]
                local v42 = p9[2]

                if v42.gadget == true then
                    return not v42.removeFromCustoms
                end

                return false
            end

            t5 = {}

            local n5 = 0

            for v43, v44 in v40 do
                local _ = v43 - 1
                local _ = v44[1]
                local v45 = v44[2]

                if (v45.gadget == true and not v45.removeFromCustoms) == true then
                    n5 += 1
                    t5[n5] = v44
                end
            end
        elseif v9 == self.ALL then
            local v46 = v1.entries(items)

            local function v47(p10) -- line: 164
                local _ = p10[1]

                return not p10[2].removeFromCustoms
            end

            t5 = {}

            local n6 = 0

            for v48, v49 in v46 do
                local _ = v48 - 1
                local _ = v49[1]

                if not v49[2].removeFromCustoms == true then
                    n6 += 1
                    t5[n6] = v49
                end
            end
        end

        local function v50(p11, p12) -- line: 182
            return p11[2].displayName < p12[2].displayName
        end

        table.sort(t5, v50)
        v15("")
        v11(t5)
        v13(t5)
    end, { v9 })

    local function v51(p13, p14) -- line: 190
        -- upvalues: v10 (copy), v13 (copy), v15 (copy), v1 (copy), items (copy), self (copy)
        v10(self.ALL)

        local v52 = v1.entries(items)
        local t6 = {}
        local n7 = 0

        for v53, v54 in v52 do
            local _ = v53 - 1
            local _ = v54[1]
            local displayName = v54[2].displayName

            if table.find(p14, displayName) ~= nil == true then
                n7 += 1
                t6[n7] = v54
            end
        end

        v13(t6)
        v15(p13)
    end

    local t7 = {
        ResetOnSpawn = false
    }
    local t8 = {
        src.createElement(DarkBackground, {
            AppId = p3.AppId
        })
    }
    local v55 = #t8
    local t9 = {}
    local v56 = #t9
    local t10 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(640, 440)
    }
    local t11 = {
        src.createElement(ScaleComponent, {
            MaximumSize = Vector2.new(704, 484.00000000000006),
            ScreenPadding = Vector2.new(24, 24)
        })
    }
    local v57 = #t11
    local t12 = {
        ClipsDescendents = false,
        Title = "Creative Inventory",
        AppId = p3.AppId,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        OnClose = function() -- OnClose | line: 244
            -- upvalues: p3 (copy), Flamework (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p3.AppId)
        end
    }
    local t13 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 8)
        })
    }
    local v58 = #t13
    local t14 = {
        Value = v9
    }
    local v59 = v1.values(self)

    local function v60(p15) -- line: 260
        return {
            value = p15,
            text = p15
        }
    end

    local v61 = table.create(#v59)

    for v62, v63 in v59 do
        local _ = v62 - 1

        v61[v62] = {
            value = v63,
            text = v63
        }
    end

    t14.Tabs = v61

    t14.OnChange = function(p16) -- line: 273
        -- upvalues: v10 (copy)
        v10(p16.value)
    end

    t14.FrameProps = {
        LayoutOrder = 1
    }
    t13[v58 + 1] = src.createElement(TabsComponent, t14)

    local t15 = {
        Size = UDim2.new(1, 0, 0, 30)
    }

    local function v64(p17) -- line: 283
        return {
            key = p17
        }
    end

    local v65 = table.create(#t1)

    for v66, v67 in t1 do
        local _ = v66 - 1

        v65[v66] = {
            key = v67
        }
    end

    t15.Items = v65
    t15.InputText = v14
    t15.OnTextChange = v51
    t15.PlaceHolderText = "Search All Items"
    t15.LayoutOrder = 2
    t13[v58 + 2] = src.createElement(AutoCompleteSearchbar, t15)

    local function v68(p18) -- line: 300
        -- upvalues: KnitClient (copy), src (copy), ItemToolTip (copy), Theme (copy)
        local v69 = p18[1]
        local v70 = p18[2]

        return src.createFragment({
            ItemFrame = src.createElement("ImageButton", {
                Size = UDim2.fromScale(1, 1),
                BackgroundTransparency = 1,
                [src.Event.Activated] = function() -- line: 307
                    -- upvalues: v69 (copy), KnitClient (copy)
                    KnitClient.Controllers.GamemodeController:requestCreativeItem(v69)
                end
            }, {
                src.createElement("UIStroke", {
                    Thickness = 2,
                    Transparency = 0.3,
                    Color = Theme.textPrimary
                }),
                src.createElement("ImageLabel", {
                    ScaleType = "Fit",
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(0.75, 0.75),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Image = v70.image
                }),
                src.createElement(ItemToolTip, {
                    showTechnicalName = true,
                    item = v69
                })
            })
        })
    end

    local v71 = table.create(#v12)

    for v72, v73 in v12 do
        v71[v72] = v68(v73, v72 - 1, v12)
    end

    local t18 = {
        AdditionalSpace = 10,
        ScrollingFrameProps = {
            LayoutOrder = 3,
            Size = UDim2.new(1, 0, 1, -60)
        }
    }
    local t19 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 4)
        }),
        src.createElement("UIGridLayout", {
            FillDirection = "Horizontal",
            FillDirectionMaxCells = 10,
            HorizontalAlignment = "Center",
            CellSize = UDim2.new(0, 48, 0, 48),
            CellPadding = UDim2.new(0, 8, 0, 8)
        })
    }
    local v74 = #t19

    for v75, v76 in v71 do
        t19[v74 + v75] = v76
    end

    t13.CreativeInventory = src.createElement(AutoCanvasScrollingFrame, t18, t19)
    t11[v57 + 1] = src.createElement(WidgetComponent, t12, t13)
    t11.OpenPlayerInventoryBtn = src.createElement("ImageButton", {
        Size = UDim2.fromScale(0.1, 0.1),
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, 0, 1, 6),
        Image = BedwarsImageId.ELLIPSIS,
        ScaleType = "Fit",
        BackgroundColor3 = Color3.fromHex("6b6fbf"),
        BorderSizePixel = 0,
        Active = true,
        [src.Event.Activated] = function() -- line: 371
            -- upvalues: Flamework (copy), KnitClient (copy), BedwarsAppIds (copy)
            KnitClient.Controllers.GamemodeController:toggleCreativeInventory()

            local v77 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")

            if v77:isAppOpen(BedwarsAppIds.INVENTORY) then
                v77:closeApp(BedwarsAppIds.INVENTORY)
            else
                v77:openApp(BedwarsAppIds.INVENTORY, {})
            end
        end
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.1, 0)
        }),
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        }),
        src.createElement(TooltipContainer, {}, {
            src.createElement(AutoSizedText, {
                Text = "Open Player Inventory",
                TextSize = 16,
                Font = Enum.Font.SourceSansBold,
                Limits = Vector2.new(300, 60)
            })
        })
    })
    t9[v56 + 1] = src.createElement("Frame", t10, t11)
    t8[v55 + 1] = src.createElement(SlideIn, {}, t9)

    return src.createFragment({
        CreativeInventory = src.createElement("ScreenGui", t7, t8)
    })
end

local v78 = src2.new(src)(v8)

return {
    CreativeInventory = src3.connect(function(_, p20) -- line: 403
        local t20 = {}

        for v79, v80 in p20 do
            t20[v79] = v80
        end

        return t20
    end)(v78)
}
