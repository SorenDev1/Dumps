-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, Empty = out.Button, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")

local function v1(p1, p2) -- line: 9
    -- upvalues: Button (copy), Empty (copy), src (copy)
    local _ = p2.useState
    local t1 = {
        Size = UDim2.new(1, 0, 0, 24)
    }
    local t3 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 6)
        }),
        src.createElement(Button, {
            Text = "<b>Players In Server</b>",
            Size = UDim2.fromScale(0.25, 1),
            BackgroundColor3 = Color3.fromRGB(32, 33, 62),
            BackgroundTransparency = p1.subTab == 0 and 0 or 0.3,
            OnClick = function() -- OnClick | line: 25
                -- upvalues: p1 (copy)
                p1.setSubTab(0)
            end
        })
    }
    local v3 = #t3
    local t4 = {
        Size = UDim2.fromScale(0.25, 1),
        BackgroundColor3 = Color3.fromRGB(32, 33, 62),
        BackgroundTransparency = p1.subTab == 1 and 0 or 0.3
    }
    local OutgoingInvites = p1.OutgoingInvites

    if OutgoingInvites ~= nil then
        local n1 = 0

        for _ in OutgoingInvites do
            n1 += 1
        end

        OutgoingInvites = n1
    end

    t4.Text = "<b>Outgoing Invites (" .. tostring(OutgoingInvites) .. ")</b>"

    t4.OnClick = function() -- line: 47
        -- upvalues: p1 (copy)
        p1.setSubTab(1)
    end

    t3[v3 + 1] = src.createElement(Button, t4)

    return src.createElement(Empty, t1, t3)
end

local v4 = src2.new(src)(v1)

return {
    ClanProfileInviteTabs = src3.connect(function(p3, p4) -- line: 54
        local t5 = {}

        for v5, v6 in p4 do
            t5[v5] = v6
        end

        local myClan = p3.Clans.myClan

        if myClan ~= nil then
            myClan = myClan.invites

            if myClan ~= nil then
                myClan = myClan.outgoing
            end
        end

        t5.OutgoingInvites = myClan

        return t5
    end)(v4)
}
