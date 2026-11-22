-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local BlockEngineClientEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out", "client", "block-engine-client-events").BlockEngineClientEvents
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local v1 = Color3.fromRGB(255, 77, 77)
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "BedwarsBlockHighlighter"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 21
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 25
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BedwarsBlockHighlighter"
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: BlockEngine (copy), BlockEngineClientEvents (copy), KnitClient (copy), Players (copy), KnitController (copy), EntityUtil (copy), getItemMeta (copy), v1 (copy)
    KnitController.KnitStart(p2)
    BlockEngineClientEvents.BeforeHighlightBlock:connect(function(p3) -- line: 31
        -- upvalues: BlockEngine (copy), KnitClient (copy), Players (copy), EntityUtil (copy), getItemMeta (copy), v1 (copy)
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

        local v5 = KnitClient.Controllers.MapController:isInDenyRegion(p3.mouseInfo.placementPosition)
        local v6 = KnitClient.Controllers.MapController:isOutOfBounds(p3.mouseInfo.placementPosition)

        if v5 or v6 then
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
