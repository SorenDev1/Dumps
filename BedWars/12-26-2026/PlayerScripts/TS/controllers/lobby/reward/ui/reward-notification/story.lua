-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local LobbyReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "lobby-reducer").LobbyReducer
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local KillEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "kill-effect", "kill-effect-type").KillEffectType
local RewardNotification = RuntimeLib.import(script, script.Parent, "reward-notification").RewardNotification

return function(p1) -- line: 10
    -- upvalues: src (copy), StoreProvider (copy), src2 (copy), LobbyReducer (copy), EmoteType (copy), KillEffectType (copy), RewardNotification (copy)
    local v1 = src2.Store.new(src2.combineReducers({
        Lobby = LobbyReducer
    }), {
        Lobby = {
            rewardsToDisplay = {
                {
                    paid = false,
                    clanShopContribution = 1000
                },
                {
                    paid = false,
                    killEffect = KillEffectType.BOXING_GLOVE
                },
                {
                    paid = false,
                    emote = EmoteType.DISCO
                },
                {
                    paid = false,
                    emote = EmoteType.PENGUIN_DISCO
                },
                {
                    paid = false,
                    clanShopContribution = 1000
                },
                {
                    paid = false,
                    killEffect = KillEffectType.BOXING_GLOVE
                },
                {
                    paid = false,
                    emote = EmoteType.DISCO
                },
                {
                    paid = false,
                    emote = EmoteType.PENGUIN_DISCO
                },
                {
                    paid = false,
                    clanShopContribution = 1000
                },
                {
                    paid = false,
                    killEffect = KillEffectType.BOXING_GLOVE
                },
                {
                    paid = false,
                    emote = EmoteType.DISCO
                },
                {
                    paid = false,
                    emote = EmoteType.PENGUIN_DISCO
                },
                {
                    paid = false,
                    clanShopContribution = 1000
                },
                {
                    paid = false,
                    killEffect = KillEffectType.BOXING_GLOVE
                },
                {
                    paid = false,
                    emote = EmoteType.DISCO
                },
                {
                    paid = false,
                    emote = EmoteType.PENGUIN_DISCO
                },
                {
                    paid = false,
                    clanShopContribution = 1000
                },
                {
                    paid = false,
                    killEffect = KillEffectType.BOXING_GLOVE
                },
                {
                    paid = false,
                    emote = EmoteType.DISCO
                },
                {
                    paid = false,
                    emote = EmoteType.PENGUIN_DISCO
                }
            }
        }
    })
    local v2 = src.mount(src.createElement(StoreProvider, {
        store = v1
    }, {
        src.createElement(RewardNotification, {
            AppId = "AppId"
        })
    }), p1)

    return function() -- line: 85
        -- upvalues: v2 (copy), src (copy)
        return src.unmount(v2)
    end
end
