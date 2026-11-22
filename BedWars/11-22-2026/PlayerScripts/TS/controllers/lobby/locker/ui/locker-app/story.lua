-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local ConsumableReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "consumable-reducer").ConsumableReducer
local LockerReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "locker-reducer").LockerReducer
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types")
local Consumable, ConsumableStatus = v2.Consumable, v2.ConsumableStatus
local ItemSkinType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-types").ItemSkinType
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local BadgeType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "badge", "badge-type").BadgeType
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local KillEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "kill-effect", "kill-effect-type").KillEffectType
local LobbyGadgetType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-type").LobbyGadgetType
local TitleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-type").TitleType
local WinEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "win-effect", "win-effect-type").WinEffectType
local LockerApp = RuntimeLib.import(script, script.Parent, "locker-app").LockerApp

return function(p1) -- line: 22
    -- upvalues: v1 (copy), src (copy), StoreProvider (copy), src2 (copy), ConsumableReducer (copy), LockerReducer (copy), Consumable (copy), ConsumableStatus (copy), ItemSkinType (copy), ItemType (copy), BadgeType (copy), BedBreakEffectType (copy), EmoteType (copy), KillEffectType (copy), LobbyGadgetType (copy), TitleType (copy), WinEffectType (copy), LockerApp (copy)
    local v3 = src2.Store.new(src2.combineReducers({
        Locker = LockerReducer,
        Consumable = ConsumableReducer
    }), {
        Locker = {
            bedSkin = nil,
            selectedKillEffect = KillEffectType.NONE,
            killEffects = {
                KillEffectType.NONE,
                KillEffectType.JELLY,
                KillEffectType.GIFT,
                KillEffectType.SNOWMAN,
                KillEffectType.BLIMP,
                KillEffectType.EXPLODE,
                KillEffectType.COFFIN,
                KillEffectType.ABDUCTION,
                KillEffectType.SHARK,
                KillEffectType.SHARK,
                KillEffectType.SHARK,
                KillEffectType.SHARK,
                KillEffectType.SHARK,
                KillEffectType.SHARK,
                KillEffectType.SHARK,
                KillEffectType.SHARK,
                KillEffectType.SHARK,
                KillEffectType.SHARK,
                KillEffectType.SHARK,
                KillEffectType.SHARK,
                KillEffectType.SHARK,
                KillEffectType.ABDUCTION,
                KillEffectType.ABDUCTION,
                KillEffectType.ABDUCTION,
                KillEffectType.ABDUCTION,
                KillEffectType.ABDUCTION,
                KillEffectType.ABDUCTION,
                KillEffectType.ABDUCTION
            },
            selectedEmotes = {
                EmoteType.BED_BREAK
            },
            emotes = v1.values(EmoteType),
            selectedTitle = TitleType.POISON_RGB,
            titles = v1.values(TitleType),
            selectedLobbyGadget = LobbyGadgetType.RAGEBLADE,
            selectedPet = LobbyGadgetType.CHICKEN,
            lobbyGadgets = {
                LobbyGadgetType.NONE,
                LobbyGadgetType.RAGEBLADE,
                LobbyGadgetType.CHICKEN
            },
            selectedWinEffect = WinEffectType.JUGGERNAUT_BARBARIAN,
            winEffects = {
                WinEffectType.NONE,
                WinEffectType.JUGGERNAUT_BARBARIAN,
                WinEffectType.TRAIN,
                WinEffectType.SPIRIT_ASSASSIN
            },
            selectedBreakBedEffect = BedBreakEffectType.NONE,
            breakBedEffects = {
                BedBreakEffectType.NONE,
                BedBreakEffectType.METEOR,
                BedBreakEffectType.LIGHTNING_STRIKE
            },
            featuredBadges = { BadgeType.NONE },
            badges = {
                BadgeType.NONE,
                BadgeType.BEDWARS_NO_ARMOR,
                BadgeType.BEDWARS_NO_DEATHS,
                BadgeType.BEDWARS_NO_DAMAGE
            },
            bedSkins = { ItemSkinType.RACECAR_BED },
            itemSkins = { ItemSkinType.DARKVALENTINE_EMERALD_SWORD },
            selectedItemSkins = {
                [ItemType.WOOD_SWORD] = ItemSkinType.BALLOON_WOOD_SWORD,
                [ItemType.DIAMOND_SWORD] = ItemSkinType.BALLOON_DIAMOND_SWORD,
                [ItemType.WOOD_BOW] = ItemSkinType.LIFE_BOW_MUMMY,
                [ItemType.WOOD_SWORD] = ItemSkinType.BALLOON_WOOD_SWORD,
                [ItemType.WOOD_SWORD] = ItemSkinType.BALLOON_WOOD_SWORD
            },
            randomSelections = {
                bedSkin = false,
                killEffect = false,
                winEffect = false,
                bedBreakEffect = false,
                itemSkins = {}
            },
            limitedReward = {}
        },
        Consumable = {
            inventory = {
                ["0"] = {
                    id = "0",
                    amount = 1,
                    status = ConsumableStatus.INVENTORY,
                    consumable = Consumable.BATTLE_PASS_2X,
                    time = os.time()
                },
                ["1"] = {
                    id = "1",
                    amount = 1,
                    status = ConsumableStatus.INVENTORY,
                    consumable = Consumable.BATTLE_PASS_3X,
                    time = os.time()
                },
                ["2"] = {
                    id = "2",
                    amount = 1,
                    status = ConsumableStatus.INVENTORY,
                    consumable = Consumable.KIT_RENTAL_ALL_7,
                    time = os.time()
                },
                ["3"] = {
                    id = "3",
                    amount = 1,
                    status = ConsumableStatus.INVENTORY,
                    consumable = Consumable.BATTLE_PASS_3X,
                    time = os.time()
                }
            }
        }
    })
    local v4 = src.mount(src.createElement(StoreProvider, {
        store = v3
    }, {
        src.createElement(LockerApp, {
            AppId = "LockerApp"
        })
    }), p1)

    return function() -- line: 104
        -- upvalues: v4 (copy), src (copy)
        return src.unmount(v4)
    end
end
