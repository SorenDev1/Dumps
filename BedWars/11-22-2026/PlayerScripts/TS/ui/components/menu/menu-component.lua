-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ButtonComponent, Empty, Padding = out.ButtonComponent, out.Empty, out.Padding
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local MenuItem = RuntimeLib.import(script, script.Parent, "menu-item").MenuItem

local function v1(p1, p2) -- line: 11
    -- upvalues: ButtonComponent (copy), Empty (copy), Padding (copy), src (copy), Theme (copy), MenuItem (copy)
    local useState, _ = p2.useState, p2.useEffect
    local v2, v3 = useState(false)
    local t1 = {}

    for v4, v5 in p1 do
        t1[v4] = v5
    end

    t1.ButtonText = nil
    t1.Items = nil
    t1.OnMenuClick = nil

    local function v6() -- line: 23
        -- upvalues: p1 (copy), v2 (copy), v3 (copy)
        v3(not v2)

        local OnMenuClick = p1.OnMenuClick

        if OnMenuClick ~= nil then
            OnMenuClick()
        end
    end

    local function v7() -- line: 30
        -- upvalues: v3 (copy)
        v3(false)
    end

    local t2 = {}

    for v8, v9 in t1 do
        t2[v8] = v9
    end

    local v10

    if v2 then
        local Items = p1.Items
        local v11 = table.create(#Items)

        for v12, v13 in Items do
            local v14 = v12 - 1

            v11[v12] = src.createElement(MenuItem, {
                id = v14,
                item = v13,
                closeMenu = v7
            })
        end

        local t3 = {
            BorderSizePixel = 0,
            ZIndex = 100,
            Size = UDim2.new(2, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Position = UDim2.fromScale(0, 1.1),
            AnchorPoint = Vector2.new(0.5, 0),
            BackgroundColor3 = Theme.backgroundTertiary
        }
        local t4 = {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 3)
            }),
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                HorizontalAlignment = "Center",
                VerticalAlignment = "Center"
            }),
            src.createElement(Padding, {
                Padding = {
                    Horizontal = 5,
                    Vertical = 5
                }
            })
        }
        local v15 = #t4

        for v16, v17 in v11 do
            t4[v15 + v16] = v17
        end

        v10 = src.createFragment({
            Menu = src.createElement("Frame", t3, t4)
        })
    else
        v10 = v2
    end

    local t5 = {
        src.createElement(ButtonComponent, {
            Text = p1.ButtonText,
            Size = UDim2.new(1, 0, 1, 0),
            OnClick = v6
        })
    }
    local v18 = #t5

    if v10 then
        t5[v18 + 1] = v10
    end

    return src.createElement(Empty, t2, t5)
end

return {
    MenuComponent = src2.new(src)(v1)
}
