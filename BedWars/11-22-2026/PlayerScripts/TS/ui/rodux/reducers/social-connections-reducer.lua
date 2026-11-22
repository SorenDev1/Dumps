-- https://lua.expert

local v1 = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local t1 = {
    supportTasks = {
        joinedGroup = false
    },
    connections = {
        discord = {
            verificationCode = "",
            validated = false,
            legacyDiscordVerification = false
        }
    }
}

return {
    SocialConnectionsReducer = function(p1, p2) -- SocialConnectionsReducer | line: 16
        -- upvalues: v1 (copy), t1 (copy)
        local v2 = if p1 == nil then t1 else p1
        local t2 = {}

        for v3, v4 in v2 do
            t2[v3] = v4
        end

        local type = p2.type

        if type == "SocialConnectionsSetAll" then
            t2.supportTasks = p2.supportTasks
            t2.connections = p2.connections
        elseif type == "SetAllSupportTasks" then
            t2.supportTasks = p2.supportTasks
        elseif type == "SetAllConnections" then
            t2.connections = p2.connections
        elseif type == "SetSomeSupportTasks" then
            for _, v5 in v1.keys(p2.supportTasks) do
                t2.supportTasks[v5] = p2.supportTasks[v5]
            end
        elseif type == "SetSomeConnections" then
            for _, v6 in v1.keys(p2.connections) do
                t2.connections[v6] = p2.connections[v6]
            end
        elseif type == "SetDiscordValidated" then
            t2.connections.discord.validated = p2.validated
        end

        return t2
    end
}
