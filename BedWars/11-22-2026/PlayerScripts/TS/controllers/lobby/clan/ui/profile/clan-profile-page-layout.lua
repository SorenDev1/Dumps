-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 7
    -- upvalues: Empty (copy), src (copy), Theme (copy)
    local _ = p2.useState
    local v2 = p1.Title ~= nil or p1.RightTitleElement ~= nil

    if v2 then
        local t1 = {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0, 10)
            })
        }
        local v3 = #t1
        local t2 = {
            Size = UDim2.new(1, 0, 0, 20)
        }
        local t3 = {}
        local v4 = #t3
        local v5 = p1.Title ~= nil and src.createElement("TextLabel", {
            AutomaticSize = "Y",
            SizeConstraint = "RelativeXX",
            TextScaled = true,
            RichText = true,
            Font = "Roboto",
            TextXAlignment = "Left",
            TextYAlignment = "Center",
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0),
            Text = "<b>" .. p1.Title .. "</b>",
            TextColor3 = Theme.textPrimary
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 20
            })
        })

        if v5 then
            t3[v4 + 1] = v5
        end

        local v6 = #t3
        local v7 = p1.RightTitleElement and src.createElement(Empty, {
            Size = UDim2.new(0.5, 0, 0, 20),
            Position = UDim2.fromScale(1, 0.5),
            AnchorPoint = Vector2.new(1, 0.5)
        }, { p1.RightTitleElement })

        if v7 then
            t3[v6 + 1] = v7
        end

        t1[v3 + 1] = src.createElement(Empty, t2, t3)
        v2 = src.createFragment(t1)
    end

    local t4 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t5 = {}
    local v8 = #t5

    if v2 then
        t5[v8 + 1] = v2
    end

    local v9 = #t5
    local t6 = {
        Size = if p1.Title ~= nil or p1.RightTitleElement ~= nil then UDim2.new(1, 0, 1, -36) else UDim2.fromScale(1, 1)
    }
    local t7 = {}
    local v10 = #t7
    local v11 = p1.PaddingBottom and src.createElement("UIPadding", {
        PaddingBottom = UDim.new(0, 15)
    })

    if v11 then
        t7[v10 + 1] = v11
    end

    local v12 = #t7
    local v13 = p1[src.Children]

    if v13 then
        for v14, v15 in v13 do
            if type(v14) == "number" then
                t7[v12 + v14] = v15
            else
                t7[v14] = v15
            end
        end
    end

    t5[v9 + 1] = src.createElement(Empty, t6, t7)

    return src.createElement(Empty, t4, t5)
end

return {
    ClanProfilePageLayout = src2.new(src)(v1)
}
