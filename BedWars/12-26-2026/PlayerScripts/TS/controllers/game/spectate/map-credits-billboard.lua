-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 6
    -- upvalues: Empty (copy), src (copy)
    local _ = p2.useState
    local t1 = {
        MapCreditsBillboardTitle = src.createFragment({
            MapCreditsBillboardTitle = src.createElement("BillboardGui", {
                Brightness = 2.5,
                MaxDistance = 100,
                StudsOffset = Vector3.new(0, 6.25, 0),
                Size = UDim2.new(15, 0, 2, 0)
            }, {
                Title = src.createElement("TextLabel", {
                    Text = "MAP CREDITS",
                    TextScaled = true,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 1),
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                    TextColor3 = Color3.fromRGB(255, 204, 0)
                })
            })
        })
    }
    local _ = #t1
    local t2 = {
        Brightness = 1.25,
        MaxDistance = 100,
        StudsOffset = Vector3.new(0, 1.5, 0),
        Size = UDim2.new(15, 0, 7, 0)
    }
    local t3 = {}
    local v2 = #t3
    local t4 = {
        BackgroundTransparency = 0.8,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    }
    local t5 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 12)
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.1, 0),
            PaddingBottom = UDim.new(0.1, 0),
            PaddingLeft = UDim.new(0.1, 0),
            PaddingRight = UDim.new(0.1, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 4)
        })
    }
    local v3 = #t5
    local v4 = p1.Image ~= nil and src.createFragment({
        MapName = src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 0.4),
            Image = "rbxassetid://" .. p1.Image
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        })
    })

    if v4 then
        t5[v3 + 1] = v4
    end

    local _ = #t5

    t5.MapName = src.createElement("TextLabel", {
        TextScaled = true,
        BackgroundTransparency = 1,
        LayoutOrder = 3,
        Size = UDim2.fromScale(1, 0.25),
        Text = p1.MapName,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        TextColor3 = Color3.fromRGB(255, 255, 255)
    })

    local Creators = p1.Creators

    local function v5(p3, p4) -- line: 86
        -- upvalues: p1 (copy), src (copy)
        local t6 = {
            Size = UDim2.new(1, 0, 1 / #p1.Creators, 0)
        }
        local v6 = (if p4 == 0 then "By " else "") .. p3.displayName
        local username = p3.username

        t6.Text = v6 .. (if username == "" or not username then "" else " (@" .. p3.username .. ")")
        t6.TextScaled = true
        t6.FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        t6.TextColor3 = Color3.fromRGB(253, 253, 32)
        t6.BackgroundTransparency = 1
        t6.LayoutOrder = 4

        return src.createFragment({
            CreatorName = src.createElement("TextLabel", t6)
        })
    end

    local v8 = table.create(#Creators)

    for v9, v10 in Creators do
        v8[v9] = v5(v10, v9 - 1, Creators)
    end

    local t7 = {
        LayoutOrder = 4,
        Size = UDim2.fromScale(1, p1.Image == nil and 0.6 or 0.2)
    }
    local t8 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 4)
        })
    }
    local v11 = #t8

    for v12, v13 in v8 do
        t8[v11 + v12] = v13
    end

    t5.CreatorsList = src.createElement(Empty, t7, t8)
    t3[v2 + 1] = src.createElement("Frame", t4, t5)
    t1.MapCreditsBillboardBody = src.createFragment({
        MapCreditsBillboardBody = src.createElement("BillboardGui", t2, t3)
    })

    return src.createFragment(t1)
end

return {
    MapCreditsBillboard = src2.new(src)(v1)
}
