-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BreakBlockDamageType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BreakBlockDamageType
local BlockEngineClientEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out", "client", "block-engine-client-events").BlockEngineClientEvents
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, RandomUtil, AudioManager = out.AudioCategory, out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local getItemSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-meta").getItemSkinMeta
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "BlockDamageAudioController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 25
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 29
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BlockDamageAudioController"
end

function self.KnitStart(p2) -- line: 33
    -- upvalues: BreakBlockDamageType (copy), BlockEngineClientEvents (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), Players (copy), KnitController (copy), getItemSkinMeta (copy), InventoryUtil (copy), getItemMeta (copy)
    KnitController.KnitStart(p2)
    BlockEngineClientEvents.DamageBlockEffect:connect(function(p3) -- line: 36
        -- upvalues: BreakBlockDamageType (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), Players (copy), getItemSkinMeta (copy), InventoryUtil (copy), getItemMeta (copy)
        local v3 = InventoryUtil.getHandItem(Players.LocalPlayer)

        if v3 ~= nil then
            v3 = v3.itemSkin
        end

        if v3 == "" or not v3 then
            return nil
        end

        local v4 = getItemSkinMeta(v3)

        if not v4.blockHitSoundOverride then
            return nil
        end

        local v5 = getItemMeta(p3.blockType)

        if v5 ~= nil then
            v5 = v5.block

            if v5 ~= nil then
                v5 = v5.breakType
            end
        end

        if not v5 then
            return nil
        end

        if v5 == BreakBlockDamageType.STONE or v5 == BreakBlockDamageType.WOOD or v5 == BreakBlockDamageType.WOOL then
            local v6 = v4.blockHitSoundOverride[v5]

            if v6 then
                p3.audioPlayer = AudioManager:createAudioPlayer(RandomUtil.fromList(unpack(v6)), {
                    category = AudioCategory.GAMEPLAY
                })
            end
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
