-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local TournamentOutgoingInvite = RuntimeLib.import(script, script.Parent, "tournament-outbound-invite").TournamentOutgoingInvite

local function v1(p1, _) -- line: 7
    -- upvalues: src (copy), Theme (copy), TournamentOutgoingInvite (copy)
    local v2

    if #p1.OutboundInvites == 0 then
        v2 = src.createElement("TextLabel", {
            Text = "<b>No outbound invites.</b>",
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
        local OutboundInvites = p1.OutboundInvites

        local function v3(p3, p4) -- line: 11
            -- upvalues: src (copy), TournamentOutgoingInvite (copy)
            return src.createElement(TournamentOutgoingInvite, {
                InvitedPlayer = p3,
                LayoutOrder = p4
            })
        end

        v2 = table.create(#OutboundInvites)

        for v5, v6 in OutboundInvites do
            local v7 = v5 - 1

            v2[v5] = src.createElement(TournamentOutgoingInvite, {
                InvitedPlayer = v6,
                LayoutOrder = v7
            })
        end
    end

    local t1 = {}
    local v8 = #t1

    if v2.elements ~= nil or v2.props ~= nil and v2.component ~= nil then
        t1[v8 + 1] = v2

        return src.createFragment(t1)
    end

    for v9, v10 in v2 do
        t1[v8 + v9] = v10
    end

    return src.createFragment(t1)
end

return {
    TournamentOutgoingInvites = src2.new(src)(v1)
}
