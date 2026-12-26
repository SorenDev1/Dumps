-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local HotbarPartyMember = RuntimeLib.import(script, script.Parent, "hotbar-party-member").HotbarPartyMember
local HotbarPartyMemberList = src.Component:extend("HotbarPartyMemberList")

function HotbarPartyMemberList.init(_) -- line: 9
end

function HotbarPartyMemberList.render(p2) -- line: 11
    -- upvalues: Empty (copy), src (copy), HotbarPartyMember (copy)
    local t1 = {
        p2.props.store.Party.leader
    }
    local v1 = #t1
    local members = p2.props.store.Party.members

    table.move(members, 1, #members, v1 + 1, t1)

    if #t1 == 1 then
        return src.createElement(Empty, {
            Size = UDim2.fromScale(0.1, 0)
        })
    end

    local function v2(p3, p4) -- line: 22
        -- upvalues: src (copy), HotbarPartyMember (copy)
        return src.createElement(HotbarPartyMember, {
            Member = p3,
            LayoutOrder = p4
        })
    end

    local v4 = table.create(#t1)

    for v5, v6 in t1 do
        local v7 = v5 - 1

        v4[v5] = src.createElement(HotbarPartyMember, {
            Member = v6,
            LayoutOrder = v7
        })
    end

    local t2 = {
        SizeConstraint = "RelativeXX",
        BackgroundTransparency = 1,
        BorderSizePixel = 1,
        AnchorPoint = p2.props.AnchorPoint,
        Position = p2.props.Position,
        Size = UDim2.fromScale(0.1, 0.1),
        LayoutOrder = p2.props.LayoutOrder
    }
    local t3 = {
        src.createElement("UIGridLayout", {
            FillDirection = "Horizontal",
            FillDirectionMaxCells = 2,
            StartCorner = "BottomRight",
            VerticalAlignment = "Bottom",
            CellSize = UDim2.fromScale(0.45, 0.45),
            CellPadding = UDim2.fromScale(0.05, 0.05)
        })
    }
    local v8 = #t3

    for v9, v10 in v4 do
        t3[v8 + v9] = v10
    end

    return src.createElement("Frame", t2, t3)
end

return {
    HotbarPartyMemberList = HotbarPartyMemberList
}
