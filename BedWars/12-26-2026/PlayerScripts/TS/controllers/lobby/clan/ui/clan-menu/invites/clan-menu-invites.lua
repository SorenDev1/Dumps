-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, Empty = out.AutoCanvasScrollingFrame, out.Empty
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local ClanMenuInviteCard = RuntimeLib.import(script, script.Parent, "clan-menu-invite-card").ClanMenuInviteCard

local function v2(p1, p2) -- line: 12
    -- upvalues: AutoCanvasScrollingFrame (copy), Empty (copy), v1 (copy), src (copy), Theme (copy), ClanMenuInviteCard (copy)
    local _ = p2.useState
    local v3

    if next(p1.ClanInvites) ~= nil then
        local ClanInvites = p1.ClanInvites

        if ClanInvites then
            local v4 = v1.entries(p1.ClanInvites)

            local function v5(p3) -- line: 19
                -- upvalues: src (copy), ClanMenuInviteCard (copy)
                local _ = p3[1]
                local v6 = p3[2]

                return src.createElement(ClanMenuInviteCard, {
                    ClanInvite = v6
                })
            end

            ClanInvites = table.create(#v4)

            for v8, v9 in v4 do
                local _ = v8 - 1
                local _ = v9[1]
                local v10 = v9[2]

                ClanInvites[v8] = src.createElement(ClanMenuInviteCard, {
                    ClanInvite = v10
                })
            end
        end

        local t1 = {
            AdditionalSpace = 80,
            ScrollingFrameProps = {
                LayoutOrder = 2,
                Size = UDim2.fromScale(1, 0.9)
            }
        }
        local t2 = {
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0, 1)
            }),
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0, 10)
            })
        }
        local v11 = #t2

        for v12, v13 in ClanInvites do
            t2[v11 + v12] = v13
        end

        v3 = src.createElement(AutoCanvasScrollingFrame, t1, t2)
    else
        v3 = src.createElement("TextLabel", {
            Text = "<b>No incoming clan invites.\n Would you like to create one instead?</b>",
            TextXAlignment = "Center",
            TextYAlignment = "Center",
            BackgroundTransparency = 1,
            TextTransparency = 0,
            BorderSizePixel = 0,
            TextScaled = true,
            RichText = true,
            Font = "Roboto",
            LayoutOrder = 1,
            AutoLocalize = false,
            Size = UDim2.fromScale(1, 0.9),
            TextColor3 = Theme.textPrimary
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 24
            })
        })
    end

    local t3 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t4 = {}

    t4[#t4 + 1] = v3

    return src.createFragment({
        ClanMenuInvitesTab = src.createElement(Empty, t3, t4)
    })
end

local v14 = src2.new(src)(v2)

return {
    ClanMenuInvites = src3.connect(function(p4, p5) -- line: 88
        local t5 = {}

        for v15, v16 in p5 do
            t5[v15] = v16
        end

        t5.ClanInvites = p4.Clans.incomingClanInvites

        return t5
    end)(v14)
}
