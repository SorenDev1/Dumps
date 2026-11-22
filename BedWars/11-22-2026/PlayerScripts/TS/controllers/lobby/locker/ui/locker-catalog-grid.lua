-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CatalogSectionDivider = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "catalog-section-divider").CatalogSectionDivider

return {
    createLockerCatalogGridSlots = function(p1, p2, p3, p4) -- createLockerCatalogGridSlots | line: 5
        if p4 then
            local t1 = {}
            local n1 = 0

            for v1, v2 in p1 do
                if p2(v2, v1 - 1, p1) == true then
                    n1 += 1
                    t1[n1] = v2
                end
            end

            local t2 = {}
            local n2 = 0

            for v3, v4 in p1 do
                local _ = v3 - 1

                if not p2(v4) == true then
                    n2 += 1
                    t2[n2] = v4
                end
            end

            if #t1 == 0 or #t2 == 0 then
                local function v5(p5) -- line: 52
                    return {
                        kind = "item",
                        item = p5
                    }
                end

                local v6 = table.create(#p1)

                for v7, v8 in p1 do
                    local _ = v7 - 1

                    v6[v7] = {
                        kind = "item",
                        item = v8
                    }
                end

                return v6
            end

            local function v9(p6) -- line: 66
                return {
                    kind = "item",
                    item = p6
                }
            end

            local v10 = table.create(#t1)

            for v11, v12 in t1 do
                local _ = v11 - 1

                v10[v11] = {
                    kind = "item",
                    item = v12
                }
            end

            while #v10 % p3 ~= 0 do
                table.insert(v10, {
                    kind = "spacer"
                })
            end

            table.insert(v10, {
                kind = "divider"
            })

            local v13 = false
            local n3 = 1

            while true do
                if v13 then
                    n3 += 1
                else
                    v13 = true
                end

                if n3 < p3 then
                    table.insert(v10, {
                        kind = "spacer"
                    })
                    continue
                end

                break
            end

            for v14, v15 in t2 do
                local _ = v14 - 1

                table.insert(v10, {
                    kind = "item",
                    item = v15
                })

                local _ = #v10
            end

            return v10
        end

        local function v16(p7) -- line: 8
            return {
                kind = "item",
                item = p7
            }
        end

        local v17 = table.create(#p1)

        for v18, v19 in p1 do
            local _ = v18 - 1

            v17[v18] = {
                kind = "item",
                item = v19
            }
        end

        return v17
    end,
    LockerCatalogGridPlaceholder = function(p8) -- LockerCatalogGridPlaceholder | line: 117
        -- upvalues: src (copy), CatalogSectionDivider (copy)
        local v20 = p8.ColumnCount ~= nil

        if v20 then
            local t7 = {
                Text = "ITEMS TO BE UNLOCKED"
            }
            local ColumnCount = p8.ColumnCount
            local v21 = p8.ColumnCount - 1
            local CellPadding = p8.CellPadding

            if CellPadding == nil then
                CellPadding = 8
            end

            t7.Size = UDim2.new(ColumnCount, v21 * CellPadding, 0, 28)
            t7.Position = UDim2.fromScale(0, 0.5)
            t7.AnchorPoint = Vector2.new(0, 0.5)
            v20 = src.createElement(CatalogSectionDivider, t7)
        end

        local t8 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.fromOffset(0, 0),
            LayoutOrder = p8.Index
        }
        local t9 = {}
        local v22 = #t9

        if v20 then
            t9[v22 + 1] = v20
        end

        return src.createElement("Frame", t8, t9)
    end
}
