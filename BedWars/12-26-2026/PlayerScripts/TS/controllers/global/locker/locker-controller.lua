-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local UILayers = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").UILayers
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local LockerApp = RuntimeLib.import(script, script.Parent.Parent.Parent, "lobby", "locker", "ui", "locker-app").LockerApp
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local LobbyGadgetType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-type").LobbyGadgetType
local isLobbyPet = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-utils").isLobbyPet
local LockerItemCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "locker-item-types").LockerItemCategory
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "LockerController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: KnitController (copy), default (copy)
    KnitController.constructor(p1)
    p1.Name = "LockerController"
    p1.namespace = default.Client:GetNamespace("Locker")
    p1.sentEquippedRequest = {}
    p1.sentOwnedItemsRequest = {}
    p1.isLockerItemOwnedRequestSent = {}
end

function self.KnitStart(p2) -- line: 38
    -- upvalues: ClientStore (copy)
    p2.namespace:WaitFor("FullLockerUpdate"):andThen(function(p3) -- line: 40
        -- upvalues: ClientStore (copy)
        p3:Connect(function(p4) -- line: 41
            -- upvalues: ClientStore (copy)
            ClientStore:dispatch({
                type = "LockerUpdateAll",
                locker = p4.locker
            })
        end)
    end)
    p2.namespace:WaitFor("NewLockerItems"):andThen(function(p5) -- line: 50
        -- upvalues: ClientStore (copy)
        p5:Connect(function(p6) -- line: 51
            -- upvalues: ClientStore (copy)
            ClientStore:dispatch({
                type = "LockerAddOwnedItems",
                items = p6
            })
        end)
    end)
end

function self.openLockerWithTab(_, p8) -- line: 60
    -- upvalues: Flamework (copy), UILayers (copy), LockerApp (copy), BedwarsAppIds (copy)
    if not Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen(BedwarsAppIds.LOCKER) then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
            appId = BedwarsAppIds.LOCKER,
            app = LockerApp,
            layer = UILayers.MAIN
        }, {
            InitialTab = p8
        })
    end
end

function self.getLockerCategoryItems(p9, p10) -- line: 71
    -- upvalues: ClientStore (copy), isLobbyPet (copy), LockerItemCategory (copy)
    if p9.sentOwnedItemsRequest[p10] == nil then
        p9.sentOwnedItemsRequest[p10] = true

        local v3 = p9.namespace:Get("GetLockerCategoryItems"):CallServer(p10)

        if v3 then
            ClientStore:dispatch({
                type = "LockerSetOwnedItems",
                items = {
                    [p10] = v3
                }
            })

            return v3
        end

        p9.sentOwnedItemsRequest[p10] = nil

        return {}
    end

    if p10 == LockerItemCategory.EMOTE then
        return ClientStore:getState().Locker.emotes
    end

    if p10 == LockerItemCategory.BED_BREAK_EFFECT then
        return ClientStore:getState().Locker.breakBedEffects
    end

    if p10 == LockerItemCategory.KILL_EFFECT then
        return ClientStore:getState().Locker.killEffects
    end

    if p10 == LockerItemCategory.LOBBY_GADGET then
        local lobbyGadgets = ClientStore:getState().Locker.lobbyGadgets

        local function v4(p11) -- line: 87
            -- upvalues: isLobbyPet (copy)
            return not isLobbyPet(p11)
        end

        local t4 = {}
        local n1 = 0

        for v5, v6 in lobbyGadgets do
            local _ = v5 - 1

            if not isLobbyPet(v6) == true then
                n1 += 1
                t4[n1] = v6
            end
        end

        return t4
    end

    if p10 == LockerItemCategory.PET then
        local lobbyGadgets = ClientStore:getState().Locker.lobbyGadgets
        local t5 = {}
        local n2 = 0

        for v7, v8 in lobbyGadgets do
            if isLobbyPet(v8, v7 - 1, lobbyGadgets) == true then
                n2 += 1
                t5[n2] = v8
            end
        end

        return t5
    end

    if p10 == LockerItemCategory.TITLE then
        return ClientStore:getState().Locker.titles
    end

    if p10 == LockerItemCategory.WIN_EFFECT then
        return ClientStore:getState().Locker.winEffects
    end

    if p10 == LockerItemCategory.BADGE then
        return ClientStore:getState().Locker.badges
    end

    if p10 == LockerItemCategory.BED_SKIN then
        return ClientStore:getState().Locker.bedSkins
    end

    if p10 == LockerItemCategory.ITEM_SKIN then
        return ClientStore:getState().Locker.itemSkins
    end
end

function self.getRandomLockerSelections(p12) -- line: 153
    -- upvalues: ClientStore (copy)
    local v9 = p12.namespace:Get("GetRandomLockerSelections"):CallServer()

    if not v9 then
        return ClientStore:getState().Locker.randomSelections
    end

    ClientStore:dispatch({
        type = "LockerSetRandomSelections",
        randomSelections = v9
    })

    return v9
end

function self.setRandomLockerSelection(p13, p14) -- line: 164
    -- upvalues: ClientStore (copy)
    local v10 = p13.namespace:Get("SetRandomLockerSelection"):CallServer(p14)

    if v10 then
        ClientStore:dispatch({
            type = "LockerSetRandomSelection",
            selection = p14
        })
    end

    if v10 == nil then
        v10 = false
    end

    return v10
end

function self.getEquippedLockerItem(p15, p16, p17) -- line: 178
    -- upvalues: Players (copy), ClientStore (copy), LobbyGadgetType (copy), LockerItemCategory (copy)
    local BreakBedEffectType

    if not p17 then
        if p16 == LockerItemCategory.EMOTE then
            local selectedEmotes = if p15.sentEquippedRequest[p16] == nil then nil else ClientStore:getState().Locker.selectedEmotes

            if selectedEmotes then
                return selectedEmotes
            end

            p15.sentEquippedRequest[p16] = true

            local v11 = p15.namespace:Get("GetEquippedLockerItem"):CallServer(p16)

            ClientStore:dispatch({
                type = "LockerSetEmoteWheel",
                emoteWheel = v11
            })

            return v11
        end

        if p16 == LockerItemCategory.BED_BREAK_EFFECT then
            BreakBedEffectType = Players.LocalPlayer:GetAttribute("BreakBedEffectType")

            if BreakBedEffectType ~= ClientStore:getState().Locker.selectedBreakBedEffect then
                ClientStore:dispatch({
                    type = "LockerSetBreakBedEffect",
                    breakBedEffect = BreakBedEffectType
                })

                return BreakBedEffectType
            end
        elseif p16 == LockerItemCategory.KILL_EFFECT then
            BreakBedEffectType = Players.LocalPlayer:GetAttribute("KillEffectType")

            if BreakBedEffectType ~= ClientStore:getState().Locker.selectedKillEffect then
                ClientStore:dispatch({
                    type = "LockerSetKillEffect",
                    killEffect = BreakBedEffectType
                })

                return BreakBedEffectType
            end
        elseif p16 == LockerItemCategory.LOBBY_GADGET then
            BreakBedEffectType = Players.LocalPlayer:GetAttribute("LobbyGadgetType")

            if BreakBedEffectType ~= ClientStore:getState().Locker.selectedLobbyGadget then
                ClientStore:dispatch({
                    type = "LockerSetLobbyGadget",
                    lobbyGadget = BreakBedEffectType
                })

                return BreakBedEffectType
            end
        elseif p16 == LockerItemCategory.PET then
            local v12 = Players.LocalPlayer:GetAttribute("SelectedPet") or LobbyGadgetType.NONE

            if v12 ~= ClientStore:getState().Locker.selectedPet then
                ClientStore:dispatch({
                    type = "LockerSetPet",
                    pet = v12
                })

                return v12
            end

            BreakBedEffectType = v12
        elseif p16 == LockerItemCategory.TITLE then
            BreakBedEffectType = Players.LocalPlayer:GetAttribute("TitleType")

            if BreakBedEffectType ~= ClientStore:getState().Locker.selectedTitle then
                ClientStore:dispatch({
                    type = "LockerSetTitle",
                    title = BreakBedEffectType
                })

                return BreakBedEffectType
            end
        elseif p16 == LockerItemCategory.WIN_EFFECT then
            BreakBedEffectType = Players.LocalPlayer:GetAttribute("WinEffectType")

            if BreakBedEffectType ~= ClientStore:getState().Locker.selectedWinEffect then
                ClientStore:dispatch({
                    type = "LockerSetWinEffect",
                    winEffect = BreakBedEffectType
                })

                return BreakBedEffectType
            end
        elseif p16 == LockerItemCategory.BED_SKIN then
            BreakBedEffectType = Players.LocalPlayer:GetAttribute("BedSkin")

            if BreakBedEffectType ~= ClientStore:getState().Locker.bedSkin then
                ClientStore:dispatch({
                    type = "LockerSetBedSkin",
                    bedSkin = BreakBedEffectType
                })

                return BreakBedEffectType
            end
        else
            if p16 == LockerItemCategory.BADGE then
                local v13 = if p15.sentEquippedRequest[p16] == nil then nil else ClientStore:getState().Locker.featuredBadges[1]

                if v13 then
                    return v13
                end

                p15.sentEquippedRequest[p16] = true

                local v14 = p15.namespace:Get("GetEquippedLockerItem"):CallServer(p16)

                ClientStore:dispatch({
                    type = "LockerSetFeaturedBadge",
                    badge = v14
                })

                return v14
            end

            if p16 == LockerItemCategory.ITEM_SKIN then
                local selectedItemSkins = if p15.sentEquippedRequest[p16] == nil then nil else ClientStore:getState().Locker.selectedItemSkins

                if selectedItemSkins then
                    return selectedItemSkins
                end

                p15.sentEquippedRequest[p16] = true

                local v15 = p15.namespace:Get("GetEquippedLockerItem"):CallServer(p16)

                ClientStore:dispatch({
                    type = "LockerSetSelectedItemSkins",
                    selectedItemSkins = v15
                })

                return v15
            end

            BreakBedEffectType = nil
        end
    end

    return BreakBedEffectType
end

function self.setEmote(p18, p19, p20) -- line: 307
    -- upvalues: ClientStore (copy)
    if p18.namespace:Get("SetEmote"):CallServer({
        emote = p19,
        slot = p20
    }) then
        ClientStore:dispatch({
            type = "LockerSetEmote",
            emote = p19,
            slot = p20
        })
    end
end

function self.setKillEffect(p21, p22) -- line: 320
    -- upvalues: ClientStore (copy), LockerItemCategory (copy)
    if p21.namespace:Get("SetKillEffect"):CallServer({
        killEffect = p22
    }) then
        ClientStore:dispatch({
            type = "LockerSetKillEffect",
            killEffect = p22
        })
        ClientStore:dispatch({
            type = "LockerSetRandomSelection",
            selection = {
                randomized = false,
                category = LockerItemCategory.KILL_EFFECT
            }
        })
    end
end

function self.setTitle(p23, p24) -- line: 338
    -- upvalues: ClientStore (copy)
    if p23.namespace:Get("SetTitle"):CallServer({
        title = p24
    }) then
        ClientStore:dispatch({
            type = "LockerSetTitle",
            title = p24
        })
    end
end

function self.setLobbyGadget(p25, p26) -- line: 349
    -- upvalues: ClientStore (copy)
    if p25.namespace:Get("SetLobbyGadget"):CallServer({
        lobbyGadget = p26
    }) then
        ClientStore:dispatch({
            type = "LockerSetLobbyGadget",
            lobbyGadget = p26
        })
    end
end

function self.setPet(p27, p28) -- line: 360
    -- upvalues: ClientStore (copy)
    if p27.namespace:Get("SetPet"):CallServer({
        pet = p28
    }) then
        ClientStore:dispatch({
            type = "LockerSetPet",
            pet = p28
        })
    end
end

function self.setBedSkin(p29, p30) -- line: 371
    -- upvalues: ClientStore (copy), LockerItemCategory (copy)
    if p29.namespace:Get("SetBedSkin"):CallServer({
        bedSkin = p30
    }) then
        ClientStore:dispatch({
            type = "LockerSetBedSkin",
            bedSkin = p30
        })
        ClientStore:dispatch({
            type = "LockerSetRandomSelection",
            selection = {
                randomized = false,
                category = LockerItemCategory.BED_SKIN
            }
        })
    end
end

function self.setItemSkin(p31, p32, p33) -- line: 389
    -- upvalues: ClientStore (copy), LockerItemCategory (copy)
    local v16 = p31.namespace:Get("SetItemSkin"):CallServer({
        itemType = p32,
        itemSkin = p33
    })

    if v16 then
        ClientStore:dispatch({
            type = "LockerSetItemSkin",
            itemType = p32,
            itemSkin = p33
        })
        ClientStore:dispatch({
            type = "LockerSetRandomSelection",
            selection = {
                randomized = false,
                category = LockerItemCategory.ITEM_SKIN,
                itemType = p32
            }
        })
    end

    if v16 == nil then
        v16 = false
    end

    return v16
end

function self.setWinEffect(p34, p35) -- line: 415
    -- upvalues: ClientStore (copy), LockerItemCategory (copy)
    if p34.namespace:Get("SetWinEffect"):CallServer({
        winEffect = p35
    }) then
        ClientStore:dispatch({
            type = "LockerSetWinEffect",
            winEffect = p35
        })
        ClientStore:dispatch({
            type = "LockerSetRandomSelection",
            selection = {
                randomized = false,
                category = LockerItemCategory.WIN_EFFECT
            }
        })
    end
end

function self.setBreakBedEffect(p36, p37) -- line: 433
    -- upvalues: ClientStore (copy), LockerItemCategory (copy)
    if p36.namespace:Get("SetBreakBedEffect"):CallServer({
        breakBedEffect = p37
    }) then
        ClientStore:dispatch({
            type = "LockerSetBreakBedEffect",
            breakBedEffect = p37
        })
        ClientStore:dispatch({
            type = "LockerSetRandomSelection",
            selection = {
                randomized = false,
                category = LockerItemCategory.BED_BREAK_EFFECT
            }
        })
    end
end

function self.setFeaturedBadge(p38, p39) -- line: 451
    -- upvalues: ClientStore (copy)
    if p38.namespace:Get("SetFeaturedBadge"):CallServer({
        badge = p39
    }) then
        ClientStore:dispatch({
            type = "LockerSetFeaturedBadge",
            badge = p39
        })
    end
end

function self.ownsLobbyGadget(p40, p41) -- line: 462
    -- upvalues: ClientStore (copy), LockerItemCategory (copy)
    local lobbyGadgets = ClientStore:getState().Locker.lobbyGadgets
    local v17 = table.find(lobbyGadgets, p41) ~= nil

    if v17 then
        return true
    end

    if p40.isLockerItemOwnedRequestSent[p41] ~= nil then
        return v17
    end

    local v18 = p40.namespace:Get("CheckOwnsLockerItem"):CallServer(LockerItemCategory.LOBBY_GADGET, p41)

    p40.isLockerItemOwnedRequestSent[p41] = true

    if v18 then
        ClientStore:dispatch({
            type = "LockerAddOwnedItems",
            items = {
                [LockerItemCategory.LOBBY_GADGET] = { p41 }
            }
        })
    end

    if v18 == nil then
        v18 = false
    end

    return v18
end

function self.ownsTitle(p42, p43) -- line: 492
    -- upvalues: ClientStore (copy), LockerItemCategory (copy)
    local titles = ClientStore:getState().Locker.titles
    local v19 = table.find(titles, p43) ~= nil

    if v19 then
        return true
    end

    if p42.isLockerItemOwnedRequestSent[p43] ~= nil then
        return v19
    end

    local v20 = p42.namespace:Get("CheckOwnsLockerItem"):CallServer(LockerItemCategory.TITLE, p43)

    p42.isLockerItemOwnedRequestSent[p43] = true

    if v20 then
        ClientStore:dispatch({
            type = "LockerAddOwnedItems",
            items = {
                [LockerItemCategory.TITLE] = { p43 }
            }
        })
    end

    if v20 == nil then
        v20 = false
    end

    return v20
end

function self.ownsEmote(p44, p45) -- line: 522
    -- upvalues: ClientStore (copy), LockerItemCategory (copy)
    local emotes = ClientStore:getState().Locker.emotes
    local v21 = table.find(emotes, p45) ~= nil

    if v21 then
        return true
    end

    if p44.isLockerItemOwnedRequestSent[p45] ~= nil then
        return v21
    end

    local v22 = p44.namespace:Get("CheckOwnsLockerItem"):CallServer(LockerItemCategory.EMOTE, p45)

    p44.isLockerItemOwnedRequestSent[p45] = true

    if v22 then
        ClientStore:dispatch({
            type = "LockerAddOwnedItems",
            items = {
                [LockerItemCategory.EMOTE] = { p45 }
            }
        })
    end

    if v22 == nil then
        v22 = false
    end

    return v22
end

function self.ownsWinEffect(p46, p47) -- line: 552
    -- upvalues: ClientStore (copy), LockerItemCategory (copy)
    local winEffects = ClientStore:getState().Locker.winEffects
    local v23 = table.find(winEffects, p47) ~= nil

    if v23 then
        return true
    end

    if p46.isLockerItemOwnedRequestSent[p47] ~= nil then
        return v23
    end

    local v24 = p46.namespace:Get("CheckOwnsLockerItem"):CallServer(LockerItemCategory.WIN_EFFECT, p47)

    p46.isLockerItemOwnedRequestSent[p47] = true

    if v24 then
        ClientStore:dispatch({
            type = "LockerAddOwnedItems",
            items = {
                [LockerItemCategory.WIN_EFFECT] = { p47 }
            }
        })
    end

    if v24 == nil then
        v24 = false
    end

    return v24
end

function self.ownsKillEffect(p48, p49) -- line: 582
    -- upvalues: ClientStore (copy), LockerItemCategory (copy)
    local killEffects = ClientStore:getState().Locker.killEffects
    local v25 = table.find(killEffects, p49) ~= nil

    if v25 then
        return true
    end

    if p48.isLockerItemOwnedRequestSent[p49] ~= nil then
        return v25
    end

    local v26 = p48.namespace:Get("CheckOwnsLockerItem"):CallServer(LockerItemCategory.KILL_EFFECT, p49)

    p48.isLockerItemOwnedRequestSent[p49] = true

    if v26 then
        ClientStore:dispatch({
            type = "LockerAddOwnedItems",
            items = {
                [LockerItemCategory.KILL_EFFECT] = { p49 }
            }
        })
    end

    if v26 == nil then
        v26 = false
    end

    return v26
end

function self.ownsBedSkin(p50, p51) -- line: 612
    -- upvalues: ClientStore (copy), LockerItemCategory (copy)
    local bedSkins = ClientStore:getState().Locker.bedSkins
    local v27 = table.find(bedSkins, p51) ~= nil

    if v27 then
        return true
    end

    if p50.isLockerItemOwnedRequestSent[p51] ~= nil then
        return v27
    end

    local v28 = p50.namespace:Get("CheckOwnsLockerItem"):CallServer(LockerItemCategory.BED_SKIN, p51)

    p50.isLockerItemOwnedRequestSent[p51] = true

    if v28 then
        ClientStore:dispatch({
            type = "LockerAddOwnedItems",
            items = {
                [LockerItemCategory.BED_SKIN] = { p51 }
            }
        })
    end

    if v28 == nil then
        v28 = false
    end

    return v28
end

function self.ownsItemSkin(p52, p53) -- line: 642
    -- upvalues: ClientStore (copy), LockerItemCategory (copy)
    local itemSkins = ClientStore:getState().Locker.itemSkins
    local v29 = table.find(itemSkins, p53) ~= nil

    if v29 then
        return true
    end

    if p52.isLockerItemOwnedRequestSent[p53] ~= nil then
        return v29
    end

    local v30 = p52.namespace:Get("CheckOwnsLockerItem"):CallServer(LockerItemCategory.ITEM_SKIN, p53)

    p52.isLockerItemOwnedRequestSent[p53] = true

    if v30 then
        ClientStore:dispatch({
            type = "LockerAddOwnedItems",
            items = {
                [LockerItemCategory.ITEM_SKIN] = { p53 }
            }
        })
    end

    if v30 == nil then
        v30 = false
    end

    return v30
end

function self.ownsBedBreakEffect(p54, p55) -- line: 672
    -- upvalues: ClientStore (copy), LockerItemCategory (copy)
    local breakBedEffects = ClientStore:getState().Locker.breakBedEffects
    local v31 = table.find(breakBedEffects, p55) ~= nil

    if v31 then
        return true
    end

    if p54.isLockerItemOwnedRequestSent[p55] ~= nil then
        return v31
    end

    local v32 = p54.namespace:Get("CheckOwnsLockerItem"):CallServer(LockerItemCategory.BED_BREAK_EFFECT, p55)

    p54.isLockerItemOwnedRequestSent[p55] = true

    if v32 then
        ClientStore:dispatch({
            type = "LockerAddOwnedItems",
            items = {
                [LockerItemCategory.BED_BREAK_EFFECT] = { p55 }
            }
        })
    end

    if v32 == nil then
        v32 = false
    end

    return v32
end

function self.ownsBadge(p56, p57) -- line: 702
    -- upvalues: ClientStore (copy), LockerItemCategory (copy)
    local badges = ClientStore:getState().Locker.badges
    local v33 = table.find(badges, p57) ~= nil

    if v33 then
        return true
    end

    if p56.isLockerItemOwnedRequestSent[p57] ~= nil then
        return v33
    end

    local v34 = p56.namespace:Get("CheckOwnsLockerItem"):CallServer(LockerItemCategory.BADGE, p57)

    p56.isLockerItemOwnedRequestSent[p57] = true

    if v34 then
        ClientStore:dispatch({
            type = "LockerAddOwnedItems",
            items = {
                [LockerItemCategory.BADGE] = { p57 }
            }
        })
    end

    if v34 == nil then
        v34 = false
    end

    return v34
end

KnitClient.CreateController(self.new())

return nil
