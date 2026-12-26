-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, MobileButton = out.DeviceUtil, out.MobileButton
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "string-utils")
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local ItemDropController = RuntimeLib.import(script, script.Parent, "item-drop-controller").ItemDropController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "ItemDropHandController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 31
    -- upvalues: HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "ItemDropHandController"
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: HandKnitController (copy)
    HandKnitController.KnitStart(p2)
end

function self.isRelevantItem(_, p4) -- line: 38
    -- upvalues: v1 (copy), self (copy)
    if v1.includes(p4.itemType, "wool") then
        return true
    end

    local ITEMS = self.ITEMS
    local itemType = p4.itemType

    return table.find(ITEMS, itemType) ~= nil
end

function self.onEnable(p5, _) -- line: 46
    -- upvalues: Flamework (copy), default (copy), DeviceUtil (copy), MobileButton (copy), KnitClient (copy), src (copy), Players (copy), BedwarsImageId (copy), ItemDropController (copy)
    if DeviceUtil.isMobileControls() then
        p5:setupYield(function() -- line: 48
            -- upvalues: Flamework (copy), default (copy), MobileButton (copy), KnitClient (copy), src (copy), Players (copy), BedwarsImageId (copy), ItemDropController (copy)
            KnitClient.Controllers.MobileLayoutLoadController:onMobileLayoutLoaded():await()

            local v4 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

            if v4 then
                local v5 = src.mount(src.createElement("ScreenGui", {
                    ResetOnSpawn = false
                }, {
                    src.createElement(MobileButton, {
                        Image = BedwarsImageId.UP_MOBILE,
                        Position = Flamework.resolveDependency("@easy-games/game-core:client/controllers/mobile-layout/mobile-layout-controller@MobileLayoutController"):getMobileButtonPosition("DropItem"),
                        Size = Flamework.resolveDependency("@easy-games/game-core:client/controllers/mobile-layout/mobile-layout-controller@MobileLayoutController"):getMobileButtonSize("DropItem"),
                        OnClick = function() -- OnClick | line: 64
                            -- upvalues: ItemDropController (copy)
                            ItemDropController:dropItemInHand()
                        end
                    })
                }), v4)

                return function() -- line: 69
                    -- upvalues: v5 (copy), src (copy)
                    src.unmount(v5)
                end
            end

            default.Warn("[ItemDropHandController] PlayerGui was not available after 5 seconds.")

            return function() -- line: 53
                return nil
            end
        end)
    end
end

function self.onDisable(_) -- line: 75
end

self.ITEMS = {
    ItemType.IRON,
    ItemType.DIAMOND,
    ItemType.EMERALD,
    ItemType.ARROW,
    ItemType.TELEPEARL,
    ItemType.TNT,
    ItemType.STONE_BRICK,
    ItemType.BLASTPROOF_CERAMIC,
    ItemType.WOOD_PLANK_OAK,
    ItemType.OBSIDIAN,
    ItemType.SLIME_BLOCK
}

return {
    ItemDropHandController = KnitClient.CreateController(self.new())
}
