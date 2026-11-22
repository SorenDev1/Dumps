-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DropdownComponent, Empty = out.DropdownComponent, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Searchbar = RuntimeLib.import(script, script.Parent, "searchbar").Searchbar

local function v1(p1, p2) -- line: 9
    -- upvalues: DropdownComponent (copy), Empty (copy), src (copy), Searchbar (copy)
    local v2, v3 = p2.useState(p1.DropdownItems[1].value)
    local t1 = {
        Size = p1.Size or UDim2.fromScale(1, 1)
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v4, v5 in FrameProps do
            t1[v4] = v5
        end
    end

    local t2 = {}
    local v6 = #t2
    local t3 = {
        MaxItemsPerDisplay = 8,
        Size = UDim2.fromScale(0.2, 1),
        Position = UDim2.fromOffset(0, 0),
        DefaultItem = p1.DropdownItems[1],
        BackgroundColor3 = Color3.fromRGB(21, 21, 38),
        Items = p1.DropdownItems,
        OnItemSelected = function(p3) -- OnItemSelected | line: 29
            -- upvalues: p1 (copy), v3 (copy)
            v3(p3)

            local OnDropdownValueChange = p1.OnDropdownValueChange

            if OnDropdownValueChange ~= nil then
                OnDropdownValueChange(p3)
            end
        end
    }
    local DropdownProps = p1.DropdownProps

    if DropdownProps then
        for v7, v8 in DropdownProps do
            t3[v7] = v8
        end
    end

    t2[v6 + 1] = src.createElement(DropdownComponent, t3)

    local t4 = {
        PlaceHolderText = "SEARCH"
    }
    local Searchbar2 = p1.Searchbar

    if Searchbar2 ~= nil then
        Searchbar2 = Searchbar2.Size
    end

    t4.Position = UDim2.new(if Searchbar2 then 1 - p1.Searchbar.Size.X.Scale else 0.2, 0, 0, 0)

    t4.OnFocusLost = function(p4, p5, p6) -- line: 53
        -- upvalues: p1 (copy), v2 (copy)
        p1.OnFocusLost(p4, p5, v2, p6)
    end

    local Searchbar3 = p1.Searchbar

    if Searchbar3 then
        for v9, v10 in Searchbar3 do
            t4[v9] = v10
        end
    end

    t2[v6 + 2] = src.createElement(Searchbar, t4)

    return src.createFragment({
        DropdownSearchbar = src.createElement(Empty, t1, t2)
    })
end

return {
    DropdownSearchbar = src2.new(src)(v1)
}
