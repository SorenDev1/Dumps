-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, _) -- line: 5
    -- upvalues: src (copy)
    local v2

    if p1.AllElements then
        local t1 = {}
        local v3 = #t1

        for v4, v5 in p1.AllElements do
            v3 += 1
            t1[v3] = { v4, v5 }
        end

        local t2 = {}
        local n1 = 0

        for v6, v7 in t1 do
            local _ = v6 - 1
            local _ = v7[1]
            local v8 = v7[2]
            local children = p1.ColumnData.children
            local id = v8.props.Team.id

            if table.find(children, id) ~= nil == true then
                n1 += 1
                t2[n1] = v7
            end
        end

        local function v9(p3) -- line: 34
            local _ = p3[1]

            return p3[2]
        end

        v2 = table.create(#t2)

        for v10, v11 in t2 do
            local _ = v10 - 1
            local _ = v11[1]

            v2[v10] = v11[2]
        end
    end

    local t3 = {
        AutomaticSize = "Y",
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1 / p1.Columns, 1),
        LayoutOrder = p1.ColumnData.columnId
    }
    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 0)
        })
    }
    local v12 = #t4

    if v2 then
        for v13, v14 in v2 do
            t4[v12 + v13] = v14
        end
    end

    return src.createElement("Frame", t3, t4)
end

return {
    TabListColumn = src2.new(src)(v1)
}
