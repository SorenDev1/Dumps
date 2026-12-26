-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 6
    -- upvalues: Empty (copy), src (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(p1.Value)
    local v4, v5 = useState({})

    useEffect(function() -- line: 11
        -- upvalues: p1 (copy), v2 (copy), v3 (copy), v5 (copy), src (copy)
        local t1 = {}
        local v6 = p1[src.Children]

        if v6 ~= nil then
            local function v7(p3) -- line: 15
                -- upvalues: t1 (copy), p1 (copy), v2 (copy), v3 (copy), src (copy)
                local props = p3.props
                local t2 = {}
                local FrameProps = props.FrameProps

                if type(FrameProps) == "table" then
                    for v8, v9 in FrameProps do
                        t2[v8] = v9
                    end
                end

                local _UDim2 = UDim2
                local v10 = p1[src.Children]

                if v10 ~= nil then
                    local n1 = 0

                    for _ in v10 do
                        n1 += 1
                    end

                    v10 = n1
                end

                if v10 == nil then
                    v10 = 2
                end

                t2.Size = _UDim2.fromScale(1 / v10, 1)
                props.FrameProps = t2

                props.SetValue = function(p4) -- line: 43
                    -- upvalues: p1 (copy), v3 (copy)
                    v3(p4)
                    p1.OnChange(p4)
                end

                props.Active = v2 == props.Value
                table.insert(t1, (src.createElement(p3.component, props)))
            end

            for v12, v13 in v6 do
                v7(v13, v12, v6)
            end
        end

        v5(t1)
    end, {
        p1[src.Children],
        v2
    })
    useEffect(function() -- line: 58
        -- upvalues: p1 (copy), v3 (copy)
        v3(p1.Value)
    end, { p1.Value })

    local t3 = {
        Size = UDim2.fromScale(1, 1)
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v14, v15 in FrameProps do
            t3[v14] = v15
        end
    end

    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Center",
            SortOrder = "LayoutOrder"
        })
    }
    local v16 = #t4

    for v17, v18 in v4 do
        t4[v16 + v17] = v18
    end

    return src.createElement(Empty, t3, t4)
end

return {
    ToggleButtonGroup = src2.new(src)(v1)
}
