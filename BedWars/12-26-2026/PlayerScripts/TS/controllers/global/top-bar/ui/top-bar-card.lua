-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local TopBarTheme = RuntimeLib.import(script, script.Parent, "top-bar-theme").TopBarTheme

return {
    TopBarCard = function(p1) -- TopBarCard | line: 5
        -- upvalues: src (copy), TopBarTheme (copy)
        local Inline, Gap = p1.Inline, p1.Gap
        local t1 = {}

        for v1, v2 in p1 do
            t1[v1] = v2
        end

        t1.Inline = nil
        t1.Gap = nil
        t1[src.Children] = nil

        local t2 = {
            BorderSizePixel = 0,
            Size = UDim2.fromOffset(0, TopBarTheme.height),
            AutomaticSize = Enum.AutomaticSize.X,
            BackgroundColor3 = TopBarTheme.backgroundColor,
            BackgroundTransparency = if Inline then 1 else TopBarTheme.backgroundTransparency
        }

        for v3, v4 in t1 do
            t2[v3] = v4
        end

        local t3 = {}
        local v5 = #t3
        local t4 = {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        }

        if Gap == nil then
            Gap = 6
        end

        t4.Padding = UDim.new(0, Gap)
        t3[v5 + 1] = src.createElement("UIListLayout", t4)

        local v6 = not Inline and src.createFragment({
            src.createElement("UICorner", {
                CornerRadius = TopBarTheme.cornerRadius
            }),
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0, 8),
                PaddingBottom = UDim.new(0, 8),
                PaddingLeft = UDim.new(0, TopBarTheme.padding),
                PaddingRight = UDim.new(0, TopBarTheme.padding)
            })
        })

        if v6 then
            t3[v5 + 2] = v6
        end

        local v7 = #t3
        local v8 = p1[src.Children]

        if v8 then
            for v9, v10 in v8 do
                if type(v9) == "number" then
                    t3[v7 + v9] = v10
                else
                    t3[v9] = v10
                end
            end
        end

        return src.createElement("Frame", t2, t3)
    end
}
