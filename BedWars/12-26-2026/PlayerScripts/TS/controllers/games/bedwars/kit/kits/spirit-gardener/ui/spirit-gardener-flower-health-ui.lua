-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local BlockHealthType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out", "shared", "block", "block-meta").BlockHealthType
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ProgressBar, StringUtil = out.ProgressBar, out.StringUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local SpiritGardenerKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spirit-gardener", "spirit-gardener-balance").SpiritGardenerKitBalance

local function v1(p1, p2) -- line: 12
    -- upvalues: BlockEngine (copy), BlockHealthType (copy), ProgressBar (copy), StringUtil (copy), src (copy), Players (copy), SpiritGardenerKitBalance (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2 = BlockEngine:getBlockPosition(p1.spiritGardenerFlower.Position)
    local v3 = BlockEngine:getHandlerRegistry():getHandler(p1.spiritGardenerFlower.Name)

    if v3 ~= nil then
        v3 = v3:getBlockMeta()
    end

    local v4 = ""

    if (if v3 == nil then v3 else v3.healthType) == BlockHealthType.GLOBAL then
        v4 = "Health"
    elseif (if v3 == nil then v3 else v3.healthType) == BlockHealthType.PERSONAL then
        if Players.LocalPlayer.Name .. "_Health" == "" then
        end
    else
        v4 = tostring(BlockEngine:getDefaultHealthKey())
    end

    local MaxHealth = p1.spiritGardenerFlower:GetAttribute("MaxHealth")
    local v5, v6 = useState(0)

    local function v7(p3) -- line: 42
        -- upvalues: StringUtil (copy), SpiritGardenerKitBalance (copy)
        local v9 = math.max(0, (p3 - SpiritGardenerKitBalance.FLOWER_DAMAGED_THRESHOLD) / SpiritGardenerKitBalance.FLOWER_DECAY_PER_SECOND)

        return (StringUtil.formatCountdownTime(v9, {
            hours = false,
            days = false,
            seperator = ":"
        }))
    end

    local v11 = math.max(0, (1 - SpiritGardenerKitBalance.FLOWER_DAMAGED_THRESHOLD) / SpiritGardenerKitBalance.FLOWER_DECAY_PER_SECOND)
    local v12, v13 = useState((StringUtil.formatCountdownTime(v11, {
        hours = false,
        days = false,
        seperator = ":"
    })))
    local v14, v15 = useState(p1.spiritGardenerFlower:GetAttribute("FlowerDamaged") == true)
    local v16, v17 = useState(p1.spiritGardenerFlower:GetAttribute("HasFullyGrown") == true)

    useEffect(function() -- line: 55
        -- upvalues: p1 (copy), v2 (copy), v4 (ref), MaxHealth (copy), v6 (copy), v13 (copy), v15 (copy), v17 (copy), BlockEngine (copy), StringUtil (copy), SpiritGardenerKitBalance (copy)
        local connection = p1.spiritGardenerFlower:GetAttributeChangedSignal("FlowerDamaged"):Connect(function() -- line: 56
            -- upvalues: p1 (copy), v15 (copy)
            local FlowerDamaged = p1.spiritGardenerFlower:GetAttribute("FlowerDamaged")

            if FlowerDamaged ~= 0 and FlowerDamaged == FlowerDamaged and FlowerDamaged ~= "" and FlowerDamaged then
                v15(true)
            else
                v15(false)
            end
        end)
        local connection2 = p1.spiritGardenerFlower:GetAttributeChangedSignal("HasFullyGrown"):Connect(function() -- line: 64
            -- upvalues: p1 (copy), v17 (copy)
            local HasFullyGrown = p1.spiritGardenerFlower:GetAttribute("HasFullyGrown")

            if HasFullyGrown ~= 0 and HasFullyGrown == HasFullyGrown and HasFullyGrown ~= "" and HasFullyGrown then
                v17(true)
            else
                v17(false)
            end
        end)
        local connection3
        local v18 = task.spawn(function() -- line: 74
            -- upvalues: connection3 (ref), p1 (copy), v2 (copy), v4 (ref), MaxHealth (copy), v6 (copy), v13 (copy), BlockEngine (copy), StringUtil (copy), SpiritGardenerKitBalance (copy)
            local v19 = BlockEngine:getStore()
            local v20 = v19:getBlockDataFolder():WaitForChild(v19:getBlockDataName(p1.spiritGardenerFlower, v2))

            local function v21() -- line: 77
                -- upvalues: v20 (copy), v4 (ref), MaxHealth (copy), v6 (copy), v13 (copy), StringUtil (copy), SpiritGardenerKitBalance (copy)
                local Attribute = v20:GetAttribute(v4)

                if Attribute == nil then
                    return nil
                end

                v6((Attribute - SpiritGardenerKitBalance.FLOWER_DAMAGED_THRESHOLD) / (MaxHealth - SpiritGardenerKitBalance.FLOWER_DAMAGED_THRESHOLD))

                local v23 = math.max(0, (Attribute - SpiritGardenerKitBalance.FLOWER_DAMAGED_THRESHOLD) / SpiritGardenerKitBalance.FLOWER_DECAY_PER_SECOND)

                v13((StringUtil.formatCountdownTime(v23, {
                    hours = false,
                    days = false,
                    seperator = ":"
                })))
            end

            local Attribute = v20:GetAttribute(v4)

            if Attribute ~= nil then
                v6((Attribute - SpiritGardenerKitBalance.FLOWER_DAMAGED_THRESHOLD) / (MaxHealth - SpiritGardenerKitBalance.FLOWER_DAMAGED_THRESHOLD))

                local v25 = math.max(0, (Attribute - SpiritGardenerKitBalance.FLOWER_DAMAGED_THRESHOLD) / SpiritGardenerKitBalance.FLOWER_DECAY_PER_SECOND)

                v13((StringUtil.formatCountdownTime(v25, {
                    hours = false,
                    days = false,
                    seperator = ":"
                })))
            end

            connection3 = v20:GetAttributeChangedSignal(v4):Connect(v21)
        end)

        return function() -- line: 89
            -- upvalues: connection (copy), connection2 (copy), connection3 (ref), v18 (copy)
            task.cancel(v18)

            local connection4 = connection3

            if connection4 ~= nil then
                connection4:Disconnect()
            end

            connection:Disconnect()
            connection2:Disconnect()
        end
    end, {})

    local t1 = {
        StudsOffset = Vector3.new(0, 2.5, 0),
        MaxDistance = 33,
        AlwaysOnTop = true,
        Adornee = p1.billboardPart,
        Size = UDim2.fromScale(4, 0.45)
    }
    local t2 = {}
    local v26 = #t2
    local v27 = not v16 and src.createElement("TextLabel", {
        Text = "NEEDS ENERGY",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        TextScaled = true,
        TextXAlignment = "Center",
        TextYAlignment = "Center",
        TextStrokeTransparency = 0,
        ZIndex = 60,
        Size = UDim2.fromScale(0.8, 0.8),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        FontFace = Font.fromName("RobotoMono", Enum.FontWeight.Bold),
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    })

    if v27 then
        t2[v26 + 1] = v27
    end

    local v28 = #t2

    v16 = v16 and not v14 and src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        TextScaled = true,
        TextXAlignment = "Center",
        TextYAlignment = "Center",
        TextStrokeTransparency = 0,
        ZIndex = 60,
        Text = tostring(v12),
        Size = UDim2.fromScale(1, 1),
        FontFace = Font.fromName("RobotoMono", Enum.FontWeight.Bold),
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    })

    if v16 then
        t2[v28 + 1] = v16
    end

    local v29 = #t2
    local v30 = v14 and src.createElement("TextLabel", {
        Text = "WITHERED",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        TextScaled = true,
        TextXAlignment = "Center",
        TextYAlignment = "Center",
        TextStrokeTransparency = 0,
        ZIndex = 60,
        Size = UDim2.fromScale(0.8, 0.8),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        FontFace = Font.fromName("RobotoMono", Enum.FontWeight.Bold),
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    })

    if v30 then
        t2[v29 + 1] = v30
    end

    t2[#t2 + 1] = src.createElement(ProgressBar, {
        AcceptZero = true,
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0, 0),
        AnchorPoint = Vector2.new(0, 0),
        Progress = v5,
        ChangingBarColor = {
            MinBarColor = Color3.fromRGB(255, 0, 0),
            MaxBarColor = Color3.fromRGB(0, 255, 0)
        },
        BarCornerRadius = UDim.new(0.2)
    })

    return src.createElement("BillboardGui", t1, t2)
end

return {
    SpiritGardenerFlowerHealthUi = src2.new(src)(v1)
}
