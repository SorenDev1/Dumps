-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local SocialConnectionsCore = RuntimeLib.import(script, script.Parent, "social-connections-core").SocialConnectionsCore

return function(p1) -- line: 7
    -- upvalues: src (copy), CreateRoduxApp (copy), ClientStore (copy), SocialConnectionsCore (copy)
    ClientStore:dispatch({
        type = "SocialConnectionsSetAll",
        supportTasks = {
            joinedGroup = false
        },
        connections = {
            discord = {
                verificationCode = "A3K4LL1",
                validated = false,
                legacyDiscordVerification = false
            }
        }
    })

    local v1 = CreateRoduxApp("SocialConnectionsApp", SocialConnectionsCore, {}, {}, {
        Parent = p1
    })

    return function() -- line: 24
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
