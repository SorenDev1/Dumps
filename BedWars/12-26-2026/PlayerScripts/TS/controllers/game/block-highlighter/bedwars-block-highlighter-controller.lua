-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local BlockEngineClientEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out", "client", "block-engine-client-events").BlockEngineClientEvents
local BlockSelectorMode = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out", "client", "select", "block-selector").BlockSelectorMode
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local WINTER_CROWN_THEME_COLOR = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-constants").WINTER_CROWN_THEME_COLOR
local v1 = Color3.fromRGB(255, 77, 77)
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "BedwarsBlockHighlighter"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 28
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BedwarsBlockHighlighter"
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: BlockEngine (copy), BlockEngineClientEvents (copy), BlockSelectorMode (copy), KnitClient (copy), Players (copy), KnitController (copy), EntityUtil (copy), getItemMeta (copy), ItemType (copy), WINTER_CROWN_THEME_COLOR (copy), v1 (copy)
    KnitController.KnitStart(p2)
    BlockEngineClientEvents.BeforeHighlightBlock:connect(function(p3) -- line: 34
        -- upvalues: BlockEngine (copy), BlockSelectorMode (copy), KnitClient (copy), Players (copy), EntityUtil (copy), getItemMeta (copy), ItemType (copy), WINTER_CROWN_THEME_COLOR (copy), v1 (copy)
        local v4 = EntityUtil:getLocalPlayerEntity()

        if not v4 then
            return nil
        end

        if v4 ~= nil then
            v4 = v4:getHandItemInstanceFromCharacter()
        end

        if not v4 then
            return nil
        end

        if KnitClient.Controllers.BlockBreakController:isBlockBreakEnabled() and p3.mouseInfo.target and not BlockEngine:isBlockBreakable(p3.mouseInfo.target.blockRef, Players.LocalPlayer) then
            p3:setHighlightColor(v1)

            return nil
        end

        local v5 = p3.highlightMode == BlockSelectorMode.SELECT

        if v5 then
            local target = p3.mouseInfo.target

            if target ~= nil then
                target = target.blockInstance.Name
            end

            v5 = target == ItemType.WINTER_CROWN_ICE
        end

        if v5 then
            p3:setHighlightColor(WINTER_CROWN_THEME_COLOR)

            return nil
        end

        local v6 = KnitClient.Controllers.MapController:isInDenyRegion(p3.mouseInfo.placementPosition)
        local v7 = KnitClient.Controllers.MapController:isOutOfBounds(p3.mouseInfo.placementPosition)

        if v6 or v7 then
            p3:setHighlightColor(v1)

            return nil
        end

        if p3.mouseInfo.target then
            local Name = p3.mouseInfo.target.blockInstance.Name
            local block = getItemMeta(v4.Name).block

            if block ~= nil then
                block = block.denyPlaceOnBlockTypes
            end

            if block and table.find(block, Name) ~= nil then
                p3:setCancelled(true)

                return nil
            end
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
