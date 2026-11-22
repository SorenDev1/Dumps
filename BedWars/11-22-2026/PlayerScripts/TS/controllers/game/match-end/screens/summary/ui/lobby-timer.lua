-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BasicCountdownCard = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out", "client", "ui", "lib", "components", "basic-countdown-card").BasicCountdownCard
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta

local function v1(p1, p2) -- line: 8
    -- upvalues: BasicCountdownCard (copy), KnitClient (copy), src (copy), getQueueMeta (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(0)
    local v4, v5 = useState(0)

    useEffect(function() -- line: 13
        -- upvalues: v3 (copy), v5 (copy), KnitClient (copy), getQueueMeta (copy)
        local v6 = KnitClient.Controllers.MatchController:getCustomMatchConfig()

        if v6 ~= nil then
            v6 = v6.queueType
        end

        local v7 = if v6 then getQueueMeta(v6) else nil

        if v7 ~= nil then
            v7 = v7.lobbyDelaySecs
        end

        if v7 == nil then
            v7 = 30
        end

        v3(v7)
        v5(os.time())
    end, {})

    return src.createElement(BasicCountdownCard, {
        Text = "Returning to Lobby in {0}",
        EndTime = v4 + v2,
        Size = p1.Size or UDim2.fromScale(0.3, 1),
        Position = p1.Position or UDim2.new(0.5, 0, 0, 0),
        AnchorPoint = Vector2.new(0.5, 0)
    })
end

return {
    LobbyTimer = src2.new(src)(v1)
}
