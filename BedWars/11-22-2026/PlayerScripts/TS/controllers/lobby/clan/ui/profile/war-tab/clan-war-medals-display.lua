-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local getClanWarMedalMetadata = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-war", "clan-war-medals").getClanWarMedalMetadata

local function v2(p1) -- line: 10
    -- upvalues: ColorUtil (copy), Empty (copy), v1 (copy), src (copy), getClanWarMedalMetadata (copy)
    local t1 = {
        Size = UDim2.fromScale(1, 1)
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v3, v4 in FrameProps do
            t1[v3] = v4
        end
    end

    local v5 = v1.entries(p1.Medals)

    local function v6(p2, p3) -- line: 21
        -- upvalues: getClanWarMedalMetadata (copy)
        return getClanWarMedalMetadata(p2[1]).points > getClanWarMedalMetadata(p3[1]).points
    end

    table.sort(v5, v6)

    local function v7(p4, p5) -- line: 25
        -- upvalues: p1 (copy), ColorUtil (copy), src (copy), getClanWarMedalMetadata (copy)
        local v8 = p4[1]
        local v9 = p4[2]
        local v10 = getClanWarMedalMetadata(v8)
        local t2 = {
            SizeConstraint = "RelativeYY",
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0.85),
            Image = v10.icon,
            ScaleType = Enum.ScaleType.Fit,
            LayoutOrder = 3 + p5
        }
        local FrameProps = p1.FrameProps

        if FrameProps ~= nil then
            FrameProps = FrameProps.ZIndex
        end

        if FrameProps == nil then
            FrameProps = 0
        end

        t2.ZIndex = FrameProps + 1

        local t3 = {}
        local _ = #t3
        local t4 = {
            TextXAlignment = "Right",
            TextYAlignment = "Bottom",
            TextSize = 10,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Position = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(1, 1),
            Text = "x" .. tostring(v9),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        }
        local FrameProps2 = p1.FrameProps

        if FrameProps2 ~= nil then
            FrameProps2 = FrameProps2.ZIndex
        end

        if FrameProps2 == nil then
            FrameProps2 = 0
        end

        t4.ZIndex = FrameProps2 + 1
        t3.Score = src.createElement("TextLabel", t4, {
            src.createElement("UIStroke", {
                Color = ColorUtil.BLACK
            })
        })

        return src.createFragment({
            MedalIcon = src.createElement("ImageLabel", t2, t3)
        })
    end

    local v11 = table.create(#v5)

    for v12, v13 in v5 do
        v11[v12] = v7(v13, v12 - 1, v5)
    end

    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Right",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 3)
        })
    }
    local v14 = #t5

    for v15, v16 in v11 do
        t5[v14 + v15] = v16
    end

    return src.createFragment({
        ClanWarMedalsDisplay = src.createElement(Empty, t1, t5)
    })
end

return {
    ClanWarMedalsDisplay = src2.new(src)(v2)
}
