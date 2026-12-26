-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DropdownComponent = out.ColorUtil, out.DropdownComponent
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local AchievementId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "achievement", "achievement-id").AchievementId
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default

local function v2(p1, p2) -- line: 14
    -- upvalues: ColorUtil (copy), DropdownComponent (copy), v1 (copy), src (copy), AchievementId (copy), BedwarsKit (copy), getBedwarsKitMeta (copy), default (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3, v4 = useState({})
    local t1 = {}
    local t2 = {}
    local t3 = {
        text = "N/A",
        value = "na"
    }
    local v5 = v1.values(BedwarsKit)

    local function v6(p3, p4) -- line: 26
        -- upvalues: getBedwarsKitMeta (copy)
        return getBedwarsKitMeta(p3).name < getBedwarsKitMeta(p4).name
    end

    table.sort(v5, v6)

    local function v7(p5) -- line: 30
        -- upvalues: v3 (copy), t1 (copy), t2 (copy), getBedwarsKitMeta (copy)
        local v8 = getBedwarsKitMeta(p5)

        if v8.kitClass == nil then
            return nil
        end

        local v9 = v3

        if v3 ~= nil then
            v9 = v3[p5]

            if v9 ~= nil then
                v9 = v9.wins
            end
        end

        if v9 == nil then
            v9 = false
        end

        if v9 ~= 0 and v9 == v9 and v9 then
            table.insert(t1, {
                text = v8.name,
                value = p5
            })
        else
            table.insert(t2, {
                text = v8.name,
                value = p5
            })
        end
    end

    for v10, v11 in v5 do
        v7(v11, v10 - 1, v5)
    end

    useEffect(function() -- line: 64
        -- upvalues: v4 (copy), default (copy)
        task.spawn(function() -- line: 65
            -- upvalues: v4 (copy), default (copy)
            default.Client:Get("RequestKitStats"):CallServerAsync():andThen(function(p6) -- line: 66
                -- upvalues: v4 (copy)
                if p6 then
                    v4(p6)
                end
            end)
        end)
    end, {})

    local t6 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 30)
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v12, v13 in FrameProps do
            t6[v12] = v13
        end
    end

    local t7 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Bottom
        })
    }
    local v14 = #t7
    local t8 = {
        LayoutOrder = 0,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.5, 1)
    }
    local t9 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            Padding = UDim.new(0, 5)
        })
    }
    local v15 = #t9
    local t10 = {
        TextScaled = true,
        Size = UDim2.fromScale(1, 1)
    }
    local v16 = p1.ProfileData.achievementProgressValues[AchievementId.KIT_VARIETY_1]

    if v16 == nil then
        v16 = 0
    end

    t10.Text = "Completed (" .. tostring(v16) .. ")"
    t10.FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular)
    t10.TextColor3 = ColorUtil.WHITE
    t10.TextTransparency = 0.3
    t10.BackgroundTransparency = 1
    t9[v15 + 1] = src.createElement("TextLabel", t10, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 24
        })
    })

    local t11 = {
        Size = UDim2.fromScale(0.95, 1)
    }
    local t12 = {}
    local v17 = #t12

    table.move(t1, 1, #t1, v17 + 1, t12)
    t11.Items = t12
    t11.DefaultItem = t1[1] or t3

    t11.OnItemSelected = function() -- line: 133
    end

    t11.LayoutOrder = 4
    t9[v15 + 2] = src.createElement(DropdownComponent, t11)
    t7[v14 + 1] = src.createElement("Frame", t8, t9)

    local t13 = {
        LayoutOrder = 1,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.5, 1)
    }
    local t14 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            Padding = UDim.new(0, 5)
        }),
        src.createElement("TextLabel", {
            TextScaled = true,
            Text = "Incomplete",
            TextTransparency = 0.3,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular),
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 24
            })
        })
    }
    local v18 = #t14
    local t15 = {
        Size = UDim2.fromScale(0.95, 1)
    }
    local t16 = {}
    local v19 = #t16

    table.move(t2, 1, #t2, v19 + 1, t16)
    t15.Items = t16
    t15.DefaultItem = t2[1] or t3

    t15.OnItemSelected = function() -- line: 171
    end

    t15.LayoutOrder = 4
    t14[v18 + 1] = src.createElement(DropdownComponent, t15)
    t7[v14 + 2] = src.createElement("Frame", t13, t14)

    return src.createElement("Frame", t6, t7)
end

local v20 = src2.new(src)(v2)

return {
    KitVarietyProgress = src3.connect(function(p7, p8) -- line: 178
        local t17 = {}

        for v21, v22 in p8 do
            t17[v21] = v22
        end

        t17.store = p7

        return t17
    end)(v20)
}
