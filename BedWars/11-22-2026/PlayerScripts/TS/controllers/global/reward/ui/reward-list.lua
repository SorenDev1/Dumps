-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local RewardTile = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "reward-tile").RewardTile

local function v1(p1, p2) -- line: 7
    -- upvalues: Empty (copy), src (copy), RewardTile (copy)
    local _ = p2.useState

    src.createRef()

    local t1 = {
        AutomaticSize = "Y",
        Size = UDim2.fromScale(1, 0)
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v2, v3 in FrameProps do
            t1[v2] = v3
        end
    end

    local t2 = {}
    local v4 = #t2
    local t3 = {
        FillDirection = "Horizontal"
    }
    local MaxCellsInList = p1.MaxCellsInList

    t3.FillDirectionMaxCells = if MaxCellsInList == nil then 6 else MaxCellsInList
    t3.CellSize = p1.CellSize or UDim2.new(0, 48, 0, 48)
    t3.CellPadding = p1.CellPadding or UDim2.new(0, 8, 0, 8)
    t3.HorizontalAlignment = "Center"
    t3.VerticalAlignment = "Center"

    local UIGridlayoutProps = p1.UIGridlayoutProps

    if UIGridlayoutProps then
        for v5, v6 in UIGridlayoutProps do
            t3[v5] = v6
        end
    end

    t2[v4 + 1] = src.createElement("UIGridLayout", t3)

    local Rewards = p1.Rewards

    if Rewards ~= nil then
        local function v7(p3) -- line: 43
            -- upvalues: src (copy), RewardTile (copy)
            return src.createElement(RewardTile, {
                Reward = p3
            })
        end

        local v8 = table.create(#Rewards)

        for v9, v10 in Rewards do
            local _ = v9 - 1

            v8[v9] = src.createElement(RewardTile, {
                Reward = v10
            })
        end

        Rewards = v8
    end

    if Rewards then
        for v11, v12 in Rewards do
            t2[v4 + 1 + v11] = v12
        end
    end

    local v13 = #t2
    local v14 = p1[src.Children]

    if v14 then
        for v15, v16 in v14 do
            if type(v15) == "number" then
                t2[v13 + v15] = v16
            else
                t2[v15] = v16
            end
        end
    end

    return src.createElement(Empty, t1, t2)
end

return {
    RewardList = src2.new(src)(v1)
}
