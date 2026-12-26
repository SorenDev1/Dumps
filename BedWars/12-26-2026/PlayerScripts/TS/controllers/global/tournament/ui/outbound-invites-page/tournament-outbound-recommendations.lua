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

            local v6 = table.create(#friends)

            for v7, v8 in friends do
                local _ = v7 - 1

                v6[v7] = v8.userId
            end

            local t1 = {}
            local v9 = #t1

            p3 = p3 or {}

            local v11 = #p3

            table.move(p3, 1, v11, v9 + 1, t1)

            local v12 = v9 + v11

            table.move(v6, 1, #v6, v12 + 1, t1)

            local function v13(p5) -- line: 34
                -- upvalues: ClientStore (copy)
                local v14 = ClientStore:getState().Tournament.myTeamMembers or {}

                return table.find(v14, p5) == nil
            end

            local t2 = {}
            local n1 = 0

            for v15, v16 in t1 do
                local _ = v15 - 1
                local v17 = ClientStore:getState().Tournament.myTeamMembers or {}

                if table.find(v17, v16) == nil == true then
                    n1 += 1
                    t2[n1] = v16
                end
            end

            OfflinePlayerUtil.getOfflinePlayersByUserIds(t2):andThen(function(p6) -- line: 50
                -- upvalues: v3 (copy)
                v3(p6)
            end)
        end)
    end, {})

    local v18

    if #v2 == 0 then
        v18 = src.createElement("TextLabel", {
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
        local function v19(p7, p8) -- line: 57
            -- upvalues: src (copy), TorunamentTeamRecommendedPlayer (copy)
            return src.createElement(TorunamentTeamRecommendedPlayer, {
                DisplayPlayer = p7,
                LayoutOrder = p8
            })
        end

        v18 = table.create(#v2)

        for v21, v22 in v2 do
            local v23 = v21 - 1

            v18[v21] = src.createElement(TorunamentTeamRecommendedPlayer, {
                DisplayPlayer = v22,
                LayoutOrder = v23
            })
        end
    end

    local t3 = {}
    local v24 = #t3

    if v18.elements ~= nil or v18.props ~= nil and v18.component ~= nil then
        t3[v24 + 1] = v18

        return src.createFragment(t3)
    end

    for v25, v26 in v18 do
        t3[v24 + v25] = v26
    end

    return src.createFragment(t3)
end

return {
    TournamentOutboundRecommendations = src2.new(src)(v1)
}
