-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TabListColumn = RuntimeLib.import(script, script.Parent, "tab-list-column").TabListColumn

local function v2(p1, p2) -- line: 7
    -- upvalues: v1 (copy), src (copy), TabListColumn (copy)
    local _ = p2.useMemo
    local t1 = {}

    local function v3(p3) -- line: 10
        -- upvalues: t1 (copy)
        local n1 = 0
        local v4 = false

        while true do
            if v4 then
                n1 += 1
            else
                v4 = true
            end

            if n1 < p3 then
                t1[n1] = {
                    totalRows = 0,
                    columnId = n1,
                    children = {}
                }
                continue
            end

            break
        end
    end

    local Columns = p1.Columns

    if Columns == nil then
        Columns = 2
    end

    v3(Columns)

    local function v5() -- line: 39
        -- upvalues: p1 (copy), src (copy)
        local t2 = {}
        local v6 = #t2

        for v7, v8 in p1[src.Children] do
            v6 += 1
            t2[v6] = { v7, v8 }
        end

        local function v9(p4, p5) -- line: 46
            return p4[2].props.LayoutOrder < p5[2].props.LayoutOrder
        end

        table.sort(t2, v9)

        return t2
    end

    local function v10(p6) -- line: 59
        -- upvalues: v1 (copy)
        local totalRows = p6[0].totalRows
        local v11 = p6[0]

        for v12, v13 in (v1.values(p6)) do
            local _ = v12 - 1

            if v13.totalRows < totalRows then
                v11 = v13
                totalRows = v13.totalRows
            end
        end

        return v11.columnId
    end

    local function v14() -- line: 83
        -- upvalues: p1 (copy), t1 (copy), v5 (copy), v10 (copy), v1 (copy), src (copy)
        local v15 = p1[src.Children]

        if v15 ~= nil then
            local n2 = 0

            for _ in v15 do
                n2 += 1
            end

            v15 = n2
        end

        if v15 == nil then
            v15 = 0
        end

        local v16 = #v1.keys(t1)
        local v17 = v5()

        local function v18(p7, p8) -- line: 101
            -- upvalues: v15 (ref), v16 (copy), p1 (copy), t1 (copy), v10 (copy)
            if p1.MaxPerColumn ~= nil then
                local v24 = v10(t1)

                table.insert(t1[v24].children, p7[2].props.Team.id)

                local n4 = 0

                for _ in p7[2].props.Team.members do
                    n4 += 1
                end

                if n4 == nil then
                    n4 = 0
                end

                t1[v24].totalRows += n4
            else
                local v20 = math.ceil(v15 / v16)
                local v22 = math.ceil((p8 + 1) / v20) - 1

                table.insert(t1[v22].children, p7[2].props.Team.id)

                local n3 = 0

                for _ in p7[2].props.Team.members do
                    n3 += 1
                end

                if n3 == nil then
                    n3 = 0
                end

                t1[v22].totalRows += n3
            end
        end

        for v26, v27 in v17 do
            v18(v27, v26 - 1, v17)
        end

        return t1
    end

    local function v28(p9) -- line: 145
        -- upvalues: p1 (copy), v1 (copy), src (copy), TabListColumn (copy)
        local v29 = v1.values(p9)
        local v30 = table.create(#v29)

        for v31, v32 in v29 do
            local _ = v31 - 1

            v30[v31] = src.createElement(TabListColumn, {
                Columns = p1.Columns,
                ColumnData = v32,
                AllElements = p1[src.Children]
            })
        end

        return v30
    end

    local t3 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = p1.Size
    }
    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 0)
        })
    }
    local v33 = #t4

    for v34, v35 in v28((v14())) do
        t4[v33 + v34] = v35
    end

    return src.createElement("Frame", t3, t4)
end

return {
    TabListColumnLayout = src2.new(src)(v2)
}
