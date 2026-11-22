-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, Button, ColorUtil, DeviceUtil = out.AudioCategory, out.Button, out.ColorUtil, out.DeviceUtil
local Empty, AudioManager = out.Empty, out.AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, Workspace = services.Players, services.Workspace
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local teamBuffMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "snake-shrine-buff", "team-buff-meta").teamBuffMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local SnakeShrineUpgradeDescription = RuntimeLib.import(script, script.Parent, "snake-shrine-upgrade-description").SnakeShrineUpgradeDescription

local function v1(p1, p2) -- line: 26
    -- upvalues: AudioCategory (copy), Button (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), AudioManager (copy), Maid (copy), src (copy), Players (copy), Workspace (copy), ClientStore (copy), teamBuffMeta (copy), BedwarsImageId (copy), InventoryUtil (copy), ItemType (copy), default (copy), GameSound (copy), Theme (copy), SnakeShrineUpgradeDescription (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2 = Maid.new()
    local v3 = teamBuffMeta[p1.SelectedTeamBuff]
    local v4 = DeviceUtil.isSmallScreen()
    local _ = (if v4 then 12 else 14) * 0.6 * #v3.displayName
    local v5, v6 = useState(0)
    local v7, v8 = useState(false)
    local baseCost = v3.baseCost
    local _math = math
    local v9 = ClientStore:getState().SnakeShrine.costMultipliers[p1.SelectedTeamBuff]

    if v9 == nil then
        v9 = 1
    end

    local v10 = baseCost * v9
    local v11, v12 = useState((_math.ceil(v10)))

    local function v13(p3) -- line: 47
        -- upvalues: DeviceUtil (copy), Players (copy), InventoryUtil (copy), ItemType (copy)
        if DeviceUtil.isHoarceKat() then
            return true
        end

        return (InventoryUtil.hasEnough(Players.LocalPlayer, ItemType.DIAMOND, p3))
    end

    local v14, v15 = useState(if DeviceUtil.isHoarceKat() then true else InventoryUtil.hasEnough(Players.LocalPlayer, ItemType.DIAMOND, v11))

    local function v16(p4) -- line: 51
        -- upvalues: ColorUtil (copy)
        if p4 then
            return (Color3.fromRGB(138, 242, 245))
        end

        return (ColorUtil.darken(Color3.fromRGB(138, 242, 245), 0.2))
    end

    local v17, v18 = useState(if v14 then Color3.fromRGB(138, 242, 245) else ColorUtil.darken(Color3.fromRGB(138, 242, 245), 0.2))

    local function v19() -- line: 55
        -- upvalues: p1 (copy), v3 (copy), ClientStore (copy)
        local purchaseLimit = v3.purchaseLimit

        if purchaseLimit ~= nil then
            purchaseLimit = purchaseLimit.activeCountLimit
        end

        local v20 = purchaseLimit ~= nil

        if v20 then
            local activeCountLimit = v3.purchaseLimit.activeCountLimit
            local v21 = ClientStore:getState().SnakeShrine.activeBuffCounts[p1.SelectedTeamBuff]

            if v21 == nil then
                v21 = 0
            end

            v20 = activeCountLimit <= v21
        end

        local purchaseLimit2 = v3.purchaseLimit

        if purchaseLimit2 ~= nil then
            purchaseLimit2 = purchaseLimit2.totalCountLimit
        end

        local v22 = purchaseLimit2 ~= nil

        if v22 then
            local totalCountLimit = v3.purchaseLimit.totalCountLimit
            local v23 = ClientStore:getState().SnakeShrine.buffCounts[p1.SelectedTeamBuff]

            if v23 == nil then
                v23 = 0
            end

            v22 = totalCountLimit <= v23
        end

        return v20 or v22
    end

    useEffect(function() -- line: 104
        -- upvalues: p1 (copy), v2 (copy), v8 (copy), v12 (copy), v15 (copy), v18 (copy), v19 (copy), ColorUtil (copy), DeviceUtil (copy), Players (copy), ClientStore (copy), teamBuffMeta (copy), InventoryUtil (copy), ItemType (copy)
        v2:DoCleaning()

        local v24 = ClientStore.changed:connect(function(p5, p6) -- line: 106
            -- upvalues: p1 (copy), v8 (copy), v12 (copy), v15 (copy), v18 (copy), v19 (copy), ColorUtil (copy), DeviceUtil (copy), Players (copy), ClientStore (copy), teamBuffMeta (copy), InventoryUtil (copy), ItemType (copy)
            if p5.SnakeShrine.costMultipliers[p1.SelectedTeamBuff] == p6.SnakeShrine.costMultipliers[p1.SelectedTeamBuff] then
                return
            end

            local baseCost = teamBuffMeta[p1.SelectedTeamBuff].baseCost
            local _math = math
            local v25 = ClientStore:getState().SnakeShrine.costMultipliers[p1.SelectedTeamBuff]

            if v25 == nil then
                v25 = 1
            end

            local v26 = baseCost * v25
            local v27 = _math.ceil(v26)
            local v28 = if DeviceUtil.isHoarceKat() then true else InventoryUtil.hasEnough(Players.LocalPlayer, ItemType.DIAMOND, v27)
            local v29 = if v28 then Color3.fromRGB(138, 242, 245) else ColorUtil.darken(Color3.fromRGB(138, 242, 245), 0.2)
            local v30 = v19()

            v12(v27)
            v15(v28)
            v18(v29)
            v8(v30)
        end)

        v2:GiveTask(function() -- line: 124
            -- upvalues: v24 (copy)
            return v24:disconnect()
        end)

        local baseCost = teamBuffMeta[p1.SelectedTeamBuff].baseCost
        local _math = math
        local v31 = ClientStore:getState().SnakeShrine.costMultipliers[p1.SelectedTeamBuff]

        if v31 == nil then
            v31 = 1
        end

        local v32 = baseCost * v31
        local v33 = _math.ceil(v32)
        local v34 = if DeviceUtil.isHoarceKat() then true else InventoryUtil.hasEnough(Players.LocalPlayer, ItemType.DIAMOND, v33)
        local v35 = if v34 then Color3.fromRGB(138, 242, 245) else ColorUtil.darken(Color3.fromRGB(138, 242, 245), 0.2)
        local v36 = v19()

        v12(v33)
        v15(v34)
        v18(v35)
        v8(v36)

        return function() -- line: 135
            -- upvalues: v2 (copy)
            return v2:DoCleaning()
        end
    end, { p1.SelectedTeamBuff })

    local v37 = if v4 then UDim2.fromOffset(300, 135) else UDim2.fromOffset(400, 180)
    local t1 = {
        BackgroundTransparency = 0.3,
        AnchorPoint = Vector2.new(0, 0),
        Position = if v4 then UDim2.fromScale(0.5, 0.6) else UDim2.fromScale(0.5, 0.65),
        Size = v37,
        BackgroundColor3 = ColorUtil.BLACK
    }

    for v38, v39 in p1.FrameProps do
        t1[v38] = v39
    end

    local t2 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }),
        src.createElement("UIStroke", {
            Thickness = 2,
            Color = Color3.fromHex("#89f692")
        })
    }
    local v40 = #t2
    local t3 = {
        Position = UDim2.fromScale(-0.05, -0.28)
    }
    local image = v3.image

    t3.Image = if image == nil then BedwarsImageId.SNAKE_ICON else image
    t3.BackgroundTransparency = 1
    t3.BackgroundColor3 = ColorUtil.BLACK
    t3.BorderSizePixel = 0
    t3.Size = UDim2.fromScale(0.35, 0.35)
    t3.SizeConstraint = Enum.SizeConstraint.RelativeXY
    t3.ScaleType = Enum.ScaleType.Fit
    t3.LayoutOrder = 1
    t2.BlessingIcon = src.createElement("ImageLabel", t3, {
        src.createElement("UIScale", {
            Scale = 1
        })
    })

    local t4 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.925, 0.925)
    }
    local v41 = src.createElement("UIListLayout", {
        FillDirection = Enum.FillDirection.Vertical,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        VerticalAlignment = Enum.VerticalAlignment.Top,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 10)
    })
    local createElement = src.createElement
    local t5 = {
        AnchorPoint = Vector2.new(0, 0),
        Position = UDim2.fromScale(0, 0),
        Size = UDim2.fromScale(1, 0.2)
    }
    local t6 = {
        (src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        }))
    }
    local createElement2 = src.createElement
    local t7 = {
        BackgroundTransparency = 1,
        TextScaled = true,
        LayoutOrder = 1,
        AnchorPoint = Vector2.new(0, 0),
        Position = UDim2.fromScale(0, 0),
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        TextColor3 = Color3.fromHex("#89f692")
    }
    local displayName = v3.displayName
    local v42 = ClientStore:getState().SnakeShrine.activeBuffCounts[p1.SelectedTeamBuff]

    if v42 == nil then
        v42 = 0
    end

    if v42 >= 1 then
        displayName ..= " (Lv. " .. tostring(v42 + 1) .. ")"
    end

    t7.Text = displayName
    t7.TextXAlignment = Enum.TextXAlignment.Left
    t7.TextYAlignment = Enum.TextYAlignment.Center
    t7.FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
    t6.TeamBuffName = createElement2("TextLabel", t7, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = v4 and 18 or 24
        })
    })

    local t9 = {
        v41,
        createElement(Empty, t5, t6)
    }
    local v44 = #t9
    local description = v3.description

    if description == nil then
        description = ""
    end

    local t10 = {
        Description = description,
        LayoutOrder = 4
    }

    t9[v44 + 1] = src.createElement(SnakeShrineUpgradeDescription, t10)
    t2.UseableArea = src.createElement("Frame", t4, t9)

    local t11 = {
        AnchorPoint = Vector2.new(1, 1),
        Size = UDim2.fromScale(0.45, 0.167),
        Position = UDim2.fromScale(0.965, 0.9),
        Text = "<b>" .. (if v7 then "Limit Reached" else tostring(v11) .. " DIAMONDS") .. "</b>",
        OnClick = function() -- OnClick | line: 248
            -- upvalues: p1 (copy), v5 (copy), v6 (copy), v14 (copy), AudioCategory (copy), AudioManager (copy), Workspace (copy), default (copy), GameSound (copy), Theme (copy)
            if not (Workspace:GetServerTimeNow() > v5 + 0.5) then
                return
            end

            v6(Workspace:GetServerTimeNow())

            if v14 then
                default.Client:Get("PurchaseSnakeShrineBuff"):SendToServer({
                    teamBuff = p1.SelectedTeamBuff
                })
            end

            AudioManager:playAudio(if v14 then GameSound.UI_CLICK else Theme.sound.uiDisabled, {
                category = AudioCategory.UI
            })
        end,
        BackgroundColor3 = v17
    }
    local t12 = {}
    local v46 = #t12
    local v47 = v14 and src.createElement("UIGradient", {
        Rotation = 90,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, ColorUtil.brighten(v17, 0.9)),
            ColorSequenceKeypoint.new(1, ColorUtil.darken(v17, 0.9))
        }),
        Transparency = NumberSequence.new(0.15)
    })

    if v47 then
        t12[v46 + 1] = v47
    end

    t12[#t12 + 1] = src.createElement("UIStroke", {
        Thickness = 2,
        Color = ColorUtil.brighten(v17, 0.1)
    })
    t2[v40 + 1] = src.createElement(Button, t11, t12)

    return src.createFragment({
        TeamBuffDescription = src.createElement("Frame", t1, t2)
    })
end

return {
    SnakeShrineUpgradeDescriptions = src2.new(src)(v1)
}
