-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local GameReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "game-reducer").GameReducer
local Popup = RuntimeLib.import(script, script.Parent, "popup").Popup

return function(p1) -- line: 9
    -- upvalues: src (copy), StoreProvider (copy), src2 (copy), Workspace (copy), GameReducer (copy), Popup (copy)
    local v1 = src2.Store.new(src2.combineReducers({
        Game = GameReducer
    }), {})
    local v2 = "We understand that sometimes you may need to cancel a match, but quitting before the game begins can make the game less enjoyable for other players and disrupt the matchmaking process. If you keep leaving matches, the time you have to wait before playing again will get longer each time and you'll receive a deduction of rank points." .. "\n\n<font transparency=\".6\" size=\"10\">69D0_DOD0_DOSA_S9D2AS</font>"
    local v3 = src.mount(src.createElement(StoreProvider, {
        store = v1
    }, {
        src.createElement(Popup, {
            AppId = "Popup",
            title = "PARTY IS RESTRICTED",
            message = v2,
            countdown = {
                preText = "Penalty Timer: ",
                endTime = Workspace:GetServerTimeNow() + 600
            }
        })
    }), p1)

    return function() -- line: 28
        -- upvalues: v3 (copy), src (copy)
        return src.unmount(v3)
    end
end
