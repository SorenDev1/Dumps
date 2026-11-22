-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BloodUpgrade = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "blood-assassin", "blood-upgrade").BloodUpgrade
local BloodUpgradeMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "blood-assassin", "blood-upgrade-meta").BloodUpgradeMeta

local function v2(p1, p2) -- line: 9
    -- upvalues: ColorUtil (copy), v1 (copy), src (copy), BloodUpgrade (copy), BloodUpgradeMeta (copy)
    local _ = p2.useState
    local t1 = {}
    local n1 = 1
    local v3 = false

    while true do
        if v3 then
            n1 += 1
        else
            v3 = true
        end

        if not (n1 <= #v1.values(BloodUpgrade)) then
            break
        end

        local v4 = p1.bloodUpgrades[n1]

        if v4 == nil then
            v4 = 0
        end

        if v4 ~= 0 then
            local v5 = BloodUpgradeMeta[n1]

            table.insert(t1, {
                title = v5.display,
                valueString = if v5.summarize then v5.summarize(if v4 > 10 then math.round(v4) else v4) elseif v5.perk then "KNOWN" else tostring(if v4 > 10 then math.round(v4) else v4),
                color = if v5.perk then ColorSequence.new(ColorUtil.hexColor(15360512), ColorUtil.hexColor(16766464)) else nil
            })
        end
    end

    local t3 = {}
    local v7 = #t3

    local function v8(p3, p4) -- line: 44
        -- upvalues: ColorUtil (copy), src (copy)
        local t4 = {
            BackgroundTransparency = 1,
            TextScaled = true,
            Text = string.upper(p3.title),
            LayoutOrder = p4,
            Size = UDim2.fromScale(1, 0.08816705336426914),
            TextXAlignment = Enum.TextXAlignment.Left,
            Font = Enum.Font.ArialBold,
            TextColor3 = if p3.color then ColorUtil.WHITE else ColorUtil.hexColor(13158600)
        }
        local t5 = {}
        local v9 = #t5
        local v10 = p3.color ~= nil and src.createElement("UIGradient", {
            Rotation = -88,
            Color = p3.color
        })

        if v10 then
            t5[v9 + 1] = v10
        end

        return src.createElement("TextLabel", t4, t5)
    end

    local v11 = table.create(#t1)

    for v12, v13 in t1 do
        v11[v12] = v8(v13, v12 - 1, t1)
    end

    local t6 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.6666666666666666, 0.9526881720430107),
        Position = UDim2.fromScale(0.02631578947368421, 0.03225806451612903)
    }
    local t7 = {
        src.createElement("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            FillDirection = Enum.FillDirection.Vertical,
            Padding = UDim.new(0.02320185614849188, 0)
        })
    }
    local v14 = #t7

    for v15, v16 in v11 do
        t7[v14 + v15] = v16
    end

    t3[v7 + 1] = src.createElement("Frame", t6, t7)

    local function v17(p5, p6) -- line: 89
        -- upvalues: ColorUtil (copy), src (copy)
        return src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextScaled = true,
            Text = p5.valueString,
            LayoutOrder = p6,
            Size = UDim2.fromScale(1, 0.08816705336426914),
            TextXAlignment = Enum.TextXAlignment.Right,
            Font = Enum.Font.ArialBold,
            TextColor3 = ColorUtil.hexColor(16731983)
        })
    end

    local v18 = table.create(#t1)

    for v19, v20 in t1 do
        v18[v19] = v17(v20, v19 - 1, t1)
    end

    local t8 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.26842105263157895, 0.9526881720430107),
        Position = UDim2.fromScale(0.9736842105263158, 0.03225806451612903),
        AnchorPoint = Vector2.new(1, 0)
    }
    local t9 = {
        src.createElement("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            FillDirection = Enum.FillDirection.Vertical,
            Padding = UDim.new(0.02320185614849188, 0)
        })
    }
    local v21 = #t9

    for v22, v23 in v18 do
        t9[v21 + v22] = v23
    end

    t3[v7 + 2] = src.createElement("Frame", t8, t9)

    return src.createFragment(t3)
end

return {
    BloodAssassinLearningList = src2.new(src)(v2)
}
