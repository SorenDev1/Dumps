-- https://lua.expert

local default = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default

return {
    ReceiveServerStateBehavior = {
        name = "Receive server state",
        priority = 100,
        event = "Heartbeat",
        init = function(p1) -- init | line: 8
            -- upvalues: default (copy)
            default.Client:GetNamespace("PirateSceneRemotes"):Get("RequestPirateSceneServerState"):CallServerAsync():andThen(function(p2) -- line: 9
                -- upvalues: p1 (copy)
                if not p2 then
                    return nil
                end

                p1:set("hannahModel", p2.hannah)
                p1:set("smokeModel", p2.smoke)
                p1:set("daveyModel", p2.davey)
            end)
            default.Client:GetNamespace("PirateSceneRemotes"):OnEvent("PirateSceneServerStateChange", function(p3) -- line: 17
                -- upvalues: p1 (copy)
                p1:set("hannahModel", p3.hannah)
                p1:set("smokeModel", p3.smoke)
                p1:set("daveyModel", p3.davey)
            end)
        end,
        func = function(_, _, _) -- func | line: 23
        end
    }
}
