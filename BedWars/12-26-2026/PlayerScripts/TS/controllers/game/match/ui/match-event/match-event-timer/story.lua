-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local GameReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "game-reducer").GameReducer
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local MatchEventCountdown = RuntimeLib.import(script, script.Parent, "match-event-countdown").MatchEventCountdown

return function(p1) -- line: 10
    -- upvalues: ColorUtil (copy), src (copy), StoreProvider (copy), src2 (copy), GameReducer (copy), BedwarsImageId (copy), MatchEventCountdown (copy)
    local v1 = src2.Store.new(src2.combineReducers({
        Game = GameReducer
    }), {})
    local v2 = src.mount(src.createElement(StoreProvider, {
        store = v1
    }, {
        src.createElement(MatchEventCountdown, {
            AppId = "MatchEventCountdown",
            id = "id",
            name = "Boss Spawn",
            textTransparency = 1,
            image = BedwarsImageId.THREE_TITANS_ICON,
            time = os.time() + 30,
            isOnTopHud = {
                shouldDisplay = false
            },
            textColor = ColorUtil.WHITE
        })
    }), p1)

    return function() -- line: 30
        -- upvalues: v2 (copy), src (copy)
        return src.unmount(v2)
    end
end
