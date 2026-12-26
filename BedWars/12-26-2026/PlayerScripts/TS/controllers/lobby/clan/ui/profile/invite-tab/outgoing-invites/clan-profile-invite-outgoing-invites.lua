-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AutoCanvasScrollingFrame = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AutoCanvasScrollingFrame
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local ClanProfileInviteOutgoingInvite = RuntimeLib.import(script, script.Parent, "clan-profile-invite-outgoing-invite").ClanProfileInviteOutgoingInvite

local function v2(p1, p2) -- line: 10
    -- upvalues: AutoCanvasScrollingFrame (copy), v1 (copy), src (copy), Theme (copy), ClanProfileInviteOutgoingInvite (copy)
    local _ = p2.useState
    local v3

    if not p1.OutgoingInvites or next(p1.OutgoingInvites) == nil then
        v3 = src.createElement("TextLabel", {
            Text = "<b>No players in your current server to invite.</b>",
            TextXAlignment = "Center",
            TextYAlignment = "Center",
            BackgroundTransparency = 1,
            TextTransparency = 0,
            BorderSizePixel = 0,
            TextScaled = true,
            RichText = true,
            Font = "Roboto",
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.8),
            TextColor3 = Theme.textPrimary
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 24
            })
        })
    else
        local v4 = v1.values(p1.OutgoingInvites)

        local function v5(p3) -- line: 15
            -- upvalues: src (copy), ClanProfileInviteOutgoingInvite (copy)
            return src.createElement(ClanProfileInviteOutgoingInvite, {
                ClanInvite = p3,
                LayoutOrder = -p3.time
            })
        end

        v3 = table.create(#v4)

        for v7, v8 in v4 do
            local _ = v7 - 1

            v3[v7] = src.createElement(ClanProfileInviteOutgoingInvite, {
                ClanInvite = v8,
                LayoutOrder = -v8.time
            })
        end
    end

    local t1 = {
        AdditionalSpace = 20,
        ScrollingFrameProps = {
            LayoutOrder = 2,
            Size = UDim2.new(1, 0, 1, 0)
        }
    }
    local t2 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 10)
        })
    }
    local v9 = #t2

    if v3.elements ~= nil or v3.props ~= nil and v3.component ~= nil then
        t2[v9 + 1] = v3

        return src.createElement(AutoCanvasScrollingFrame, t1, t2)
    end

    for v10, v11 in v3 do
        t2[v9 + v10] = v11
    end

    return src.createElement(AutoCanvasScrollingFrame, t1, t2)
end

local v12 = src2.new(src)(v2)

return {
    ClanProfileInviteOutgoingInvites = src3.connect(function(p4, p5) -- line: 73
        local t3 = {}

        for v13, v14 in p5 do
            t3[v13] = v14
        end

        local myClan = p4.Clans.myClan

        if myClan ~= nil then
            myClan = myClan.invites

            if myClan ~= nil then
                myClan = myClan.outgoing
            end
        end

        t3.OutgoingInvites = myClan

        return t3
    end)(v12)
}
