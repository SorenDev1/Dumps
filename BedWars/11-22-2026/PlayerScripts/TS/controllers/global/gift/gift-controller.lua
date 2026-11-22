-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local UILayers = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").UILayers
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local getSkinsForKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").getSkinsForKit
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local GiftType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "gift", "gift-type").GiftType
local GiftUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "gift", "gift-utils").GiftUtils
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local KitViewport = RuntimeLib.import(script, script.Parent.Parent, "kit-shop", "ui", "misc", "kit-viewport").KitViewport
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "GiftController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 31
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "GiftController"
end

function self.KnitStart(_) -- line: 35
    -- upvalues: Flamework (copy), UILayers (copy), v1 (copy), src (copy), BedwarsAppIds (copy), getSkinsForKit (copy), BedwarsKit (copy), GiftType (copy), GiftUtils (copy), default (copy), PlaceUtil (copy), KitViewport (copy)
    default.Client:GetNamespace("Gift"):WaitFor("GiftReceived"):andThen(function(p3) -- line: 39
        -- upvalues: Flamework (copy), UILayers (copy), v1 (copy), src (copy), BedwarsAppIds (copy), getSkinsForKit (copy), BedwarsKit (copy), GiftType (copy), GiftUtils (copy), PlaceUtil (copy), KitViewport (copy)
        p3:Connect(function(p4) -- line: 40
            -- upvalues: Flamework (copy), UILayers (copy), v1 (copy), src (copy), BedwarsAppIds (copy), getSkinsForKit (copy), BedwarsKit (copy), GiftType (copy), GiftUtils (copy), PlaceUtil (copy), KitViewport (copy)
            if PlaceUtil.isGameServer() then
                return nil
            end

            local v4 = if GiftUtils.isKitGift(p4.giftType) then src.createElement(KitViewport, {
                SizeConstraint = "RelativeYY",
                Kit = p4.giftType,
                Size = UDim2.fromScale(1, 1)
            })
                elseif GiftUtils.isKitSkinGift(p4.giftType) then src.createElement(KitViewport, {
                    SizeConstraint = "RelativeYY",
                    Skin = p4.giftType,
                    Size = UDim2.fromScale(1, 1)
                })
                else nil

            local function v5() -- line: 59
                -- upvalues: p4 (copy), Flamework (copy), UILayers (copy), v1 (copy), BedwarsAppIds (copy), getSkinsForKit (copy), BedwarsKit (copy), GiftType (copy), GiftUtils (copy)
                if p4.giftType == GiftType.BattlePass then
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.BATTLEPASS, {})
                elseif GiftUtils.isKitGift(p4.giftType) then
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.KIT_DETAILS_APP, {
                        SelectedKit = p4.giftType
                    })
                elseif GiftUtils.isKitSkinGift(p4.giftType) then
                    local v6

                    for v7, v8 in (v1.values(BedwarsKit)) do
                        local _ = v7 - 1
                        local v9 = getSkinsForKit(v8)
                        local v10

                        if v9 then
                            local giftType = p4.giftType

                            v10 = table.find(v9, giftType) ~= nil
                        end

                        if v10 == true then
                            v6 = v8
                            break
                        end

                        v6 = nil
                    end

                    if v6 then
                        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.KIT_DETAILS_APP, {
                            SelectedKit = v6
                        })
                    end
                else
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.MAIN)
                end
            end

            local v11 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")
            local GIFTED = BedwarsAppIds.GIFTED
            local t4 = {
                giftName = p4.gift.name
            }

            t4.giftImageId = p4.gift.imageId
            t4.giftCustomImage = v4 or nil
            t4.fromPlayer = p4.fromPlayer
            t4.message = p4.message
            t4.onGiftClick = v5
            v11:openApp(GIFTED, t4)
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
