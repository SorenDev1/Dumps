-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local PiggyBankUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "piggy-bank", "piggy-bank-util").PiggyBankUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId

local function v1(p1, p2) -- line: 7
    -- upvalues: src (copy), PiggyBankUtil (copy), BedwarsImageId (copy)
    local _ = p2.useState
    local t1 = {}
    local v2 = PiggyBankUtil:getStageFromCoins(p1.coins)
    local n1 = 0
    local v3 = false

    while true do
        if v3 then
            n1 += 1
        else
            v3 = true
        end

        if n1 < v2 then
            table.insert(t1, (src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Image = BedwarsImageId.STAR_SOLID
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            })))
            continue
        end

        break
    end

    local t2 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t3 = {}
    local v5 = #t3
    local t4 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0.5),
        Position = UDim2.fromScale(0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0)
    }
    local t5 = {
        src.createElement("UIGridLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Center",
            CellSize = UDim2.fromScale(0.18, 0.9),
            CellPadding = UDim2.fromScale(0.02)
        })
    }
    local v6 = #t5

    for v7, v8 in t1 do
        t5[v6 + v7] = v8
    end

    t3[v5 + 1] = src.createElement("Frame", t4, t5)
    t3[v5 + 2] = src.createElement("TextLabel", {
        Font = "LuckiestGuy",
        TextScaled = true,
        BackgroundTransparency = 1,
        Text = tostring(p1.coins) .. " Candy",
        TextColor3 = p1.color,
        Size = UDim2.fromScale(0.95, 0.3),
        Position = UDim2.fromScale(0.5, 0.8),
        AnchorPoint = Vector2.new(0.5, 1)
    }, {
        src.createElement("UIStroke", {
            Thickness = 2
        })
    })

    return src.createElement("Frame", t2, t3)
end

return {
    PiggyBankTitle = src2.new(src)(v1)
}
