-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local ChatTagColorDefinition = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-chat-tag-color").ChatTagColorDefinition

local function v1(p1, p2) -- line: 7
    -- upvalues: src (copy), ChatTagColorDefinition (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2 = ChatTagColorDefinition[p1.ClanTagChatColor]
    local Transparency = p1.Transparency

    if Transparency == nil then
        Transparency = 0
    end

    local myClan = p1.store.Clans.myClan

    if myClan ~= nil then
        myClan = myClan.tag
    end

    if myClan == nil then
        myClan = "CLAN"
    end

    local v3, v4 = useState(myClan)

    local function v5() -- line: 25
        -- upvalues: p1 (copy), v4 (copy)
        local myClan = p1.store.Clans.myClan

        if myClan ~= nil then
            myClan = myClan.tag
        end

        if myClan == nil then
            myClan = "CLAN"
        end

        v4(myClan)
    end

    local myClan2 = p1.store.Clans.myClan

    if myClan2 ~= nil then
        myClan2 = myClan2.tag
    end

    useEffect(v5, { myClan2 })

    local t1 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        ZIndex = p1.ZIndex
    }
    local t2 = {}
    local v6 = #t2
    local t3 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0.32),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 4)
        })
    }
    local v7 = #t4
    local v8 = v2.kind == "Gradient"

    if v8 then
        local t5 = {
            Color = v2.gradient
        }
        local rotation = v2.rotation

        t5.Rotation = if rotation == nil then 0 else rotation
        v8 = src.createElement("UIGradient", t5)
    end

    local t6 = {
        BackgroundTransparency = 1,
        TextSize = 20,
        LayoutOrder = 1,
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.new(0, 0, 1, 0),
        Text = "[" .. v3 .. "]",
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        TextTransparency = Transparency,
        TextColor3 = if v2.kind == "Color" then v2.color else Color3.fromRGB(255, 255, 255),
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center,
        ZIndex = p1.ZIndex
    }
    local t7 = {}
    local v9 = #t7

    if v8 then
        t7[v9 + 1] = v8
    end

    t4[v7 + 1] = src.createElement("TextLabel", t6, t7)
    t2[v6 + 1] = src.createElement("Frame", t3, t4)

    return src.createElement("Frame", t1, t2)
end

local v10 = src2.new(src)(v1)

return {
    ClanTagChatColorShowcase = src3.connect(function(p3, p4) -- line: 100
        local t8 = {
            store = p3
        }

        for v11, v12 in p4 do
            t8[v11] = v12
        end

        return t8
    end)(v10)
}
