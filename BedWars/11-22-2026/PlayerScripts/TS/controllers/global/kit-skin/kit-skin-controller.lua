-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local MarketplaceService, Players = services.MarketplaceService, services.Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local getPlayerKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").getPlayerKitSkin
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 22
        return "KitSkinController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 28
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 32
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "KitSkinController"
end

function self.KnitStart(p2) -- line: 36
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.equipKitSkin(_, p4, p5) -- line: 39
    -- upvalues: AudioCategory (copy), AudioManager (copy), ClientStore (copy), default (copy), GameSound (copy)
    default.Client:Get("BedwarsEquipKitSkin"):CallServerAsync({
        kit = p4,
        kitSkin = p5
    }):andThen(function() -- line: 44
    end):catch(function(p6) -- line: 45
        warn(p6)
    end)
    ClientStore:dispatch({
        type = "EquipKitSkin",
        kit = p4,
        kitSkin = p5
    })
    AudioManager:playAudio(GameSound.ARMOR_UNEQUIP, {
        category = AudioCategory.COSMETICS
    })
end

function self.purchaseKitSkin(_, p8, p9) -- line: 57
    -- upvalues: Flamework (copy), MarketplaceService (copy), Players (copy), ClientStore (copy), BedwarsKitSkinMeta (copy), getBedwarsKitMeta (copy)
    local ownedKits = ClientStore:getState().Bedwars.ownedKits
    local v3 = table.find(ownedKits, p9) ~= nil

    if not v3 and p9 then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
            message = "You can only purchase this kit skin if you own the " .. getBedwarsKitMeta(p9).name .. " kit."
        })

        return nil
    end

    if v3 then
        local v4 = BedwarsKitSkinMeta[p8]
        local product = v4.product

        if product ~= nil then
            product = product.devProductId
        end

        if product ~= nil then
            local LocalPlayer = Players.LocalPlayer
            local product = v4.product

            if product ~= nil then
                product = product.devProductId
            end

            MarketplaceService:PromptProductPurchase(LocalPlayer, product)
        end

        return
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
        message = "You can only purchase this kit skin if you own the kit."
    })

    return nil
end

function self.getKitSkin(_, p11) -- line: 87
    -- upvalues: getPlayerKitSkin (copy)
    return getPlayerKitSkin(p11)
end

function self.getPlayerKitSkinMeta(p12, p13) -- line: 90
    -- upvalues: BedwarsKitSkinMeta (copy)
    return BedwarsKitSkinMeta[p12:getKitSkin(p13)]
end

function self.getCharacterKitSkinMeta(p14, p15) -- line: 94
    -- upvalues: BedwarsKitSkinMeta (copy)
    return BedwarsKitSkinMeta[p14:getKitSkin(p15)]
end

function self.isUsingKitSkinModel(_, p17) -- line: 98
    return p17:GetAttribute("UsingKitSkinModel") == true
end

function self.ownsKitSkin(_, p19) -- line: 101
    -- upvalues: ClientStore (copy)
    local ownedKitSkins = ClientStore:getState().Bedwars.ownedKitSkins

    return table.find(ownedKitSkins, p19) ~= nil
end

KnitClient.CreateController(self.new())

return nil
