-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, Empty = out.DeviceUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local HonorPlayerCardGUI = RuntimeLib.import(script, script.Parent, "honor-player-card-gui").HonorPlayerCardGUI
local HonorTeamHeaderGUI = RuntimeLib.import(script, script.Parent, "honor-team-header-gui").HonorTeamHeaderGUI

local function v1(p1, p2) -- line: 11
    -- upvalues: DeviceUtil (copy), Empty (copy), src (copy), Players (copy), HonorPlayerCardGUI (copy), HonorTeamHeaderGUI (copy)
    local _ = p2.useState
    local t1 = {
        AutomaticSize = "Y",
        BorderSizePixel = 4,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0),
        LayoutOrder = p1.LayoutOrder
    }
    local t2 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 8)
        }),
        src.createElement(HonorTeamHeaderGUI, {
            Team = p1.Team
        })
    }
    local _ = #t2
    local t3 = {}
    local v2 = #t3
    local Players2 = p1.Players

    table.move(Players2, 1, #Players2, v2 + 1, t3)

    local function v3(p3, p4) -- line: 37
        -- upvalues: p1 (copy), DeviceUtil (copy), src (copy), Players (copy), HonorPlayerCardGUI (copy)
        if not DeviceUtil.isHoarceKat() and Players.LocalPlayer.UserId == p3.userId then
            return nil
        end

        local HonoredPlayers = p1.HonoredPlayers
        local userId = p3.userId
        local v4 = table.find(HonoredPlayers, userId) ~= nil

        return src.createElement(HonorPlayerCardGUI, {
            DisableAnimation = true,
            Player = p3,
            Index = p4,
            IsHonored = v4,
            Disabled = p1.Disabled
        })
    end

    local t4 = {}
    local n1 = 0

    for v5, v6 in t3 do
        local v7 = v3(v6, v5 - 1, t3)

        if v7 ~= nil then
            n1 += 1
            t4[n1] = v7
        end
    end

    local t5 = {
        AutomaticSize = "Y",
        Size = UDim2.fromScale(1, 0)
    }
    local t6 = {
        src.createElement("UIGridLayout", {
            FillDirectionMaxCells = 10,
            CellPadding = UDim2.new(0, 8, 0, 8),
            CellSize = UDim2.new(0, 90, 0, 120),
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v8 = #t6

    for v9, v10 in t4 do
        t6[v8 + v9] = v10
    end

    t2["HonorPlayerListGUI_" .. p1.Team.id] = src.createElement(Empty, t5, t6)

    return src.createFragment({
        ["HonorTeamGUI_" .. p1.Team.id] = src.createElement("Frame", t1, t2)
    })
end

return {
    HonorTeamGUI = src2.new(src)(v1)
}
