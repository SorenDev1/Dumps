-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local OfflinePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "offline-player-util").OfflinePlayerUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local TorunamentTeamRecommendedPlayer = RuntimeLib.import(script, script.Parent, "tournament-team-recommended-player").TorunamentTeamRecommendedPlayer
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore

local function v1(_, p2) -- line: 10
    -- upvalues: src (copy), Theme (copy), OfflinePlayerUtil (copy), default (copy), TorunamentTeamRecommendedPlayer (copy), ClientStore (copy)
    local useEffect = p2.useEffect
    local v2, v3 = p2.useState({})

    useEffect(function() -- line: 14
        -- upvalues: v3 (copy), OfflinePlayerUtil (copy), default (copy), ClientStore (copy)
        default.Client:GetNamespace("Tournament"):Get("FetchRecommendedPlayersToInvite"):CallServerAsync():andThen(function(p3) -- line: 15
            -- upvalues: v3 (copy), OfflinePlayerUtil (copy), ClientStore (copy)
            local friends = ClientStore:getState().Friends.friends

            local function v4(p4) -- line: 17
                return p4.userId
            end

            local v5 = table.create(#friends)

            for v6, v7 in friends do
                local _ = v6 - 1

                v5[v6] = v7.userId
            end

            local t1 = {}
            local v8 = #t1
            local v9 = #p3

            table.move(p3, 1, v9, v8 + 1, t1)

            local v10 = v8 + v9

            table.move(v5, 1, #v5, v10 + 1, t1)

            local function v11(p5) -- line: 33
                -- upvalues: ClientStore (copy)
                local v12 = ClientStore:getState().Tournament.myTeamMembers or {}

                return table.find(v12, p5) == nil
            end

            local t2 = {}
            local n1 = 0

            for v13, v14 in t1 do
                local _ = v13 - 1
                local v15 = ClientStore:getState().Tournament.myTeamMembers or {}

                if table.find(v15, v14) == nil == true then
                    n1 += 1
                    t2[n1] = v14
                end
            end

            OfflinePlayerUtil.getOfflinePlayersByUserIds(t2):andThen(function(p6) -- line: 49
                -- upvalues: v3 (copy)
                v3(p6)
            end)
        end)
    end, {})

    local v16

    if #v2 == 0 then
        v16 = src.createElement("TextLabel", {
            Text = "<b>No recommended invites.</b>",
            BackgroundTransparency = 1,
            TextTransparency = 0,
            BorderSizePixel = 0,
            TextScaled = true,
            RichText = true,
            Font = "Roboto",
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 0.8),
            TextColor3 = Theme.textPrimary,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 24
            })
        })
    else
        local function v17(p7, p8) -- line: 56
            -- upvalues: src (copy), TorunamentTeamRecommendedPlayer (copy)
            return src.createElement(TorunamentTeamRecommendedPlayer, {
                DisplayPlayer = p7,
                LayoutOrder = p8
            })
        end

        v16 = table.create(#v2)

        for v18, v19 in v2 do
            local v20 = v18 - 1

            v16[v18] = src.createElement(TorunamentTeamRecommendedPlayer, {
                DisplayPlayer = v19,
                LayoutOrder = v20
            })
        end
    end

    local t3 = {}
    local v21 = #t3

    if v16.elements ~= nil or v16.props ~= nil and v16.component ~= nil then
        t3[v21 + 1] = v16

        return src.createFragment(t3)
    end

    for v22, v23 in v16 do
        t3[v21 + v22] = v23
    end

    return src.createFragment(t3)
end

return {
    TournamentOutboundRecommendations = src2.new(src)(v1)
}
