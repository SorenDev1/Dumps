-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CollectionService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").CollectionService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "lobby", "clan-podium-banner-types")
local CLAN_PODIUM_BANNER_ICON_IMAGE_ATTRIBUTE, CLAN_PODIUM_BANNER_ICON_TAG, CLAN_PODIUM_NAMEPLATE_TAG = v1.CLAN_PODIUM_BANNER_ICON_IMAGE_ATTRIBUTE, v1.CLAN_PODIUM_BANNER_ICON_TAG, v1.CLAN_PODIUM_NAMEPLATE_TAG
local CollectionTagAdded = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "collection", "collection-util").CollectionTagAdded
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local ClanPodiumBannerIcon = RuntimeLib.import(script, script.Parent, "ui", "clan-podium-banner-icon").ClanPodiumBannerIcon
local v2 = RuntimeLib.import(script, script.Parent, "ui", "clan-podium-nameplate-billboard")
local ClanPodiumNameplateBillboard, getNameplateOffset, getPodiumBillboardAdornee = v2.ClanPodiumNameplateBillboard, v2.getNameplateOffset, v2.getPodiumBillboardAdornee
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 22
        return "ClanPodiumBannerIconController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 28
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 32
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "ClanPodiumBannerIconController"
    p1.trees = {}
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: src (copy), CollectionService (copy), KnitController (copy), CLAN_PODIUM_BANNER_ICON_IMAGE_ATTRIBUTE (copy), CLAN_PODIUM_BANNER_ICON_TAG (copy), CLAN_PODIUM_NAMEPLATE_TAG (copy), CollectionTagAdded (copy), PlaceUtil (copy), ClanPodiumBannerIcon (copy), ClanPodiumNameplateBillboard (copy), getNameplateOffset (copy), getPodiumBillboardAdornee (copy)
    KnitController.KnitStart(p2)

    if not PlaceUtil.isLobbyServer() then
        return nil
    end

    CollectionTagAdded(CLAN_PODIUM_BANNER_ICON_TAG, function(p3) -- line: 42
        -- upvalues: p2 (copy), src (copy), CLAN_PODIUM_BANNER_ICON_IMAGE_ATTRIBUTE (copy), ClanPodiumBannerIcon (copy)
        if not p3:IsA("BasePart") then
            return nil
        end

        local Attribute = p3:GetAttribute(CLAN_PODIUM_BANNER_ICON_IMAGE_ATTRIBUTE)

        if Attribute == nil then
            Attribute = ""
        end

        local v5 = src.mount(src.createElement(ClanPodiumBannerIcon, {
            Adornee = p3,
            Image = Attribute
        }), p3)

        p2.trees[p3] = v5
    end)
    CollectionService:GetInstanceRemovedSignal(CLAN_PODIUM_BANNER_ICON_TAG):Connect(function(p4) -- line: 59
        -- upvalues: p2 (copy), src (copy)
        local v6 = p2.trees[p4]

        if v6 ~= nil then
            src.unmount(v6)
            p2.trees[p4] = nil
        end
    end)
    CollectionTagAdded(CLAN_PODIUM_NAMEPLATE_TAG, function(p5) -- line: 70
        -- upvalues: p2 (copy), src (copy), ClanPodiumNameplateBillboard (copy), getNameplateOffset (copy), getPodiumBillboardAdornee (copy)
        local v7 = getPodiumBillboardAdornee(p5)

        if not v7 then
            return nil
        end

        local v8 = getNameplateOffset(p5, v7)
        local v9 = src.mount(src.createElement(ClanPodiumNameplateBillboard, {
            PodiumModel = p5,
            Adornee = v7,
            StudsOffsetWorldSpace = v8
        }), v7)

        p2.trees[p5] = v9
    end)
    CollectionService:GetInstanceRemovedSignal(CLAN_PODIUM_NAMEPLATE_TAG):Connect(function(p6) -- line: 85
        -- upvalues: p2 (copy), src (copy)
        local v10 = p2.trees[p6]

        if v10 ~= nil then
            src.unmount(v10)
            p2.trees[p6] = nil
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
