-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local OfflinePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "offline-player-util").OfflinePlayerUtil
local SpectateSelector = RuntimeLib.import(script, script.Parent, "spectate-selector").SpectateSelector

return function(p1) -- line: 8
    -- upvalues: src (copy), CreateRoduxApp (copy), ClientStore (copy), OfflinePlayerUtil (copy), SpectateSelector (copy)
    local v1 = CreateRoduxApp("spectate-selector", SpectateSelector, {}, {}, {
        Parent = p1
    })

    ClientStore:dispatch({
        type = "GameSetSpectator",
        spectating = true,
        spectatingPlayer = OfflinePlayerUtil.Dummy.SnickTrix
    })

    return function() -- line: 17
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
