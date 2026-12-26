-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchPlayer = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchPlayer
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContentProvider, Players = services.ContentProvider, services.Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local BedwarsKitShop = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-shop").BedwarsKitShop
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util")
local doesPlayerHaveExtraKitAttribute, getKitArrayFromCommaSeparatedString = v1.doesPlayerHaveExtraKitAttribute, v1.getKitArrayFromCommaSeparatedString
local createKitPreloadInstance
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 25
        return "KitController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 31
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 35
    -- upvalues: KnitController (copy), default (copy)
    KnitController.constructor(p1)
    p1.Name = "KitController"
    p1.kitPreloadStarted = false
    default.Client:WaitFor("KitPreload"):expect():Connect(function(p2) -- line: 39
        -- upvalues: p1 (copy)
        return p1:handleKitPreload(p2)
    end)
end

function self.KnitStart(p3) -- line: 43
    -- upvalues: WatchPlayer (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), ClientStore (copy)
    KnitController.KnitStart(p3)
    WatchPlayer(function(p4) -- line: 45
        -- upvalues: p3 (copy), Players (copy), ClientSyncEvents (copy), ClientStore (copy)
        local v4 = p3:getActiveKits(p4)

        p4:GetAttributeChangedSignal("PlayingAsKits"):Connect(function() -- line: 47
            -- upvalues: p4 (copy), v4 (ref), p3 (copy), Players (copy), ClientSyncEvents (copy), ClientStore (copy)
            local v5 = p3:getActiveKits(p4)

            for _, v6 in v4 do
                if table.find(v5, v6) == nil then
                    ClientSyncEvents.KitUnequip:fire(p4, v6)
                end
            end

            for _, v7 in v5 do
                if table.find(v4, v7) == nil then
                    ClientSyncEvents.KitEquip:fire(p4, v7)
                end
            end

            v4 = v5

            if p4 == Players.LocalPlayer then
                ClientStore:dispatch({
                    type = "SetBedwarsKit",
                    kit = p3:getPrimaryActiveKit(p4)
                })
            end
        end)

        if v4 and #v4 > 0 then
            for _, v8 in v4 do
                ClientSyncEvents.KitEquip:fire(p4, v8)

                if p4 == Players.LocalPlayer then
                    ClientStore:dispatch({
                        type = "SetBedwarsKit",
                        kit = p3:getPrimaryActiveKit(p4)
                    })
                end
            end
        end
    end)
end

function self.handleKitPreload(p5, p6) -- line: 82
    -- upvalues: ContentProvider (copy), ClientStore (copy), createKitPreloadInstance (ref)
    ClientStore:dispatch({
        type = "GameSetSome",
        data = {
            kitSelectionEnded = true,
            startTime = p6.matchStartTime
        }
    })

    local assets = p6.assets

    if not assets or #assets == 0 or p5.kitPreloadStarted or os.time() >= p6.matchStartTime then
        return nil
    end

    p5.kitPreloadStarted = true
    task.spawn(function() -- line: 95
        -- upvalues: assets (copy), ContentProvider (copy), createKitPreloadInstance (ref)
        local t4 = {}
        local n1 = 0

        for v9, v10 in assets do
            local v11 = createKitPreloadInstance(v10, v9 - 1, assets)

            if v11 ~= nil then
                n1 += 1
                t4[n1] = v11
            end
        end

        local function v12() -- line: 108
            -- upvalues: t4 (copy), ContentProvider (copy)
            return ContentProvider:PreloadAsync(t4)
        end

        local ok, result = pcall(v12)

        for _, v13 in t4 do
            v13:Destroy()
        end

        if not ok then
            warn("Failed to preload kit assets: " .. tostring(result))
        end
    end)
end

function self.getActiveKits(_, p8) -- line: 119
    -- upvalues: BedwarsKit (copy), getKitArrayFromCommaSeparatedString (copy)
    local PlayingAsKits = p8:GetAttribute("PlayingAsKits")

    if PlayingAsKits == nil then
        return { BedwarsKit.NONE }
    end

    local v14 = getKitArrayFromCommaSeparatedString(PlayingAsKits)

    if #v14 == 0 then
        return { BedwarsKit.NONE }
    end

    return v14
end

function self.getPrimaryActiveKit(p9, p10) -- line: 130
    -- upvalues: BedwarsKit (copy)
    local v15 = p9:getActiveKits(p10)

    if #v15 > 0 then
        return v15[1]
    end

    return BedwarsKit.NONE
end

function self.isUsingKit(p11, p12, p13) -- line: 137
    -- upvalues: doesPlayerHaveExtraKitAttribute (copy)
    if p12 == nil then
        return false
    end

    local v16 = p11:getActiveKits(p12)

    if table.find(v16, p13) == nil then
        return not not doesPlayerHaveExtraKitAttribute(p12, p13)
    end

    return true
end

function self.isUsingKitModel(_, p15) -- line: 151
    local UsingKitSkinModel = p15:GetAttribute("UsingKitSkinModel")

    if UsingKitSkinModel == nil then
        UsingKitSkinModel = false
    end

    return UsingKitSkinModel
end

function self.getKitSkin(_, p17) -- line: 158
    -- upvalues: BedwarsKitSkin (copy)
    if not p17:IsA("Player") then
        return p17:GetAttribute("KitSkin") or BedwarsKitSkin.DEFAULT
    end

    local Character = p17.Character

    if Character ~= nil then
        Character = Character:GetAttribute("KitSkin")
    end

    if Character == nil then
        Character = BedwarsKitSkin.DEFAULT
    end

    return Character
end

function self.watchLocalKit(p18, p19) -- line: 173
    -- upvalues: Maid (copy), Players (copy), ClientSyncEvents (copy)
    local v17 = Maid.new()

    v17:GiveTask(ClientSyncEvents.KitEquip:connect(function(p20) -- line: 175
        -- upvalues: p19 (copy), Players (copy)
        if p20.player ~= Players.LocalPlayer then
            return nil
        end

        task.spawn(function() -- line: 179
            -- upvalues: p20 (copy), p19 (copy)
            p19(p20.kit)
        end)
    end))
    p19(p18:getPrimaryActiveKit(Players.LocalPlayer))

    return v17
end

function self.watchKit(p21, p22) -- line: 186
    -- upvalues: Maid (copy), Players (copy), ClientSyncEvents (copy)
    local v18 = Maid.new()

    v18:GiveTask(ClientSyncEvents.KitEquip:connect(function(p23) -- line: 188
        -- upvalues: p22 (copy)
        task.spawn(function() -- line: 189
            -- upvalues: p23 (copy), p22 (copy)
            p22(p23.player, p23.kit)
        end)
    end))

    for _, player in Players:GetPlayers() do
        for _, v19 in p21:getActiveKits(player) do
            task.spawn(function() -- line: 195
                -- upvalues: p22 (copy), player (copy), v19 (copy)
                p22(player, v19)
            end)
        end
    end

    return v18
end

function self.isKitFree(_, p25) -- line: 202
    -- upvalues: ClientStore (copy), getBedwarsKitMeta (copy), BedwarsKitShop (copy)
    return getBedwarsKitMeta(p25).freeKit or BedwarsKitShop.FreeKitRotation.kitAvailableThisWeek(p25, ClientStore:getState().Bedwars.freeKitLevel)
end

function self.ownsKit(_, p27) -- line: 205
    -- upvalues: ClientStore (copy)
    local ownedKits = ClientStore:getState().Bedwars.ownedKits

    return table.find(ownedKits, p27) ~= nil
end

function createKitPreloadInstance(p28) -- line: 211
    local assetType = p28.assetType

    if assetType == "animation" then
        local Animation = Instance.new("Animation")

        Animation.AnimationId = p28.contentId

        return Animation
    end

    if assetType == "image" then
        local Decal = Instance.new("Decal")

        Decal.Texture = p28.contentId

        return Decal
    end

    if assetType == "mesh" then
        local SpecialMesh = Instance.new("SpecialMesh")

        SpecialMesh.MeshId = p28.contentId

        return SpecialMesh
    end

    if assetType == "pants" then
        local Pants = Instance.new("Pants")

        Pants.PantsTemplate = p28.contentId

        return Pants
    end

    if assetType == "shirt" then
        local Shirt = Instance.new("Shirt")

        Shirt.ShirtTemplate = p28.contentId

        return Shirt
    end

    if assetType == "shirt_graphic" then
        local ShirtGraphic = Instance.new("ShirtGraphic")

        ShirtGraphic.Graphic = p28.contentId

        return ShirtGraphic
    end

    if assetType ~= "sound" then
        return
    end

    local AudioPlayer = Instance.new("AudioPlayer")

    AudioPlayer.Asset = p28.contentId
    AudioPlayer:SetAttribute("AudioPreloadOnly", true)

    return AudioPlayer
end

KnitClient.CreateController(self.new())

return nil
