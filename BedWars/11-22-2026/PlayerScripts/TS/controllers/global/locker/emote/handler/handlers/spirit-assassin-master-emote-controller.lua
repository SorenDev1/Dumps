-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "SpiritAssassinMasterEmoteController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 33
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SpiritAssassinMasterEmoteController"
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: KnitClient (copy), KnitClient2 (copy), Players (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), InventoryUtil (copy), ItemType (copy), ItemUtil (copy), EmoteType (copy), WeldUtil (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local SPIRIT_ASSASSIN_TOP_ASSASSIN = EmoteType.SPIRIT_ASSASSIN_TOP_ASSASSIN
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 45
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 51
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 55
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p3, ...)
    end

    function self.onEnable(_, p5, p6, _, p8) -- line: 58
        -- upvalues: KnitClient (copy), KnitClient2 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), InventoryUtil (copy), ItemType (copy), ItemUtil (copy), WeldUtil (copy)
        local PlayerByUserId = Players:GetPlayerByUserId(p5)

        if not PlayerByUserId then
            return nil
        end

        local Animator = p6.Humanoid.Animator
        local v5 = EntityUtil:getEntity(PlayerByUserId)
        local v6 = if v5 == nil then v5 else v5:getInstance()
        local DEFAULT = BedwarsKitSkin.DEFAULT

        if v6 then
            DEFAULT = KnitClient.Controllers.KitController:getKitSkin(v6)
        end

        local spiritAssassin = BedwarsKitSkinMeta[DEFAULT].spiritAssassin

        p8:GiveTask((Animator.AnimationPlayed:Connect(function(p9) -- line: 75
            -- upvalues: p8 (copy), PlayerByUserId (copy), v5 (copy), spiritAssassin (copy), KnitClient2 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), InventoryUtil (copy), ItemType (copy), ItemUtil (copy), WeldUtil (copy)
            local Animation = p9.Animation

            if Animation ~= nil then
                Animation = Animation.AnimationId
            end

            if Animation ~= GameAnimationUtil:getAssetId(AnimationType.SPIRIT_ASSASSIN_SPIN_EMOTE) then
                return
            end

            local v7 = InventoryUtil.getHandItem(PlayerByUserId)

            if v7 ~= nil then
                v7 = v7.itemType
            end

            local SPIRIT_DAGGER = ItemType.SPIRIT_DAGGER
            local v8 = spiritAssassin

            if spiritAssassin ~= nil then
                v8 = spiritAssassin.dagger
            end

            local v9 = ItemUtil.createItemInstance(SPIRIT_DAGGER, 1, v8)
            local SPIRIT_DAGGER_LEFT = ItemType.SPIRIT_DAGGER_LEFT
            local v10 = spiritAssassin

            if spiritAssassin ~= nil then
                v10 = spiritAssassin.daggerLeft
            end

            local v11 = ItemUtil.createItemInstance(SPIRIT_DAGGER_LEFT, 1, v10)
            local SPIRIT_DAGGER2 = ItemType.SPIRIT_DAGGER
            local v12 = spiritAssassin

            if spiritAssassin ~= nil then
                v12 = spiritAssassin.dagger
            end

            local v13 = ItemUtil.createItemInstance(SPIRIT_DAGGER2, 1, v12)

            if v5 ~= nil then
                local v14 = v5:getHandItemInstanceFromCharacter()

                if v14 ~= nil then
                    v14:Destroy()
                end
            end

            if PlayerByUserId == Players.LocalPlayer then
                KnitClient2.Controllers.ViewmodelController:setHeldItem(v13)
            end

            if v5 ~= nil then
                local v15 = v5:getHumanoid()

                if v15 ~= nil then
                    v15:AddAccessory(v11)
                end
            end

            if v5 ~= nil then
                local v16 = v5:getHumanoid()

                if v16 ~= nil then
                    v16:AddAccessory(v9)
                end
            end

            v9.Destroying:Connect(function() -- line: 131
                -- upvalues: v11 (copy)
                if v11 ~= nil then
                    v11:Destroy()
                end
            end)
            v11.Destroying:Connect(function() -- line: 137
                -- upvalues: v9 (copy)
                if v9 ~= nil then
                    v9:Destroy()
                end
            end)
            WeldUtil:weldCharacterAccessories(PlayerByUserId.Character)
            p8:GiveTask(function() -- line: 144
                -- upvalues: v9 (copy), v11 (copy), PlayerByUserId (copy), KnitClient2 (copy), Players (copy), InventoryUtil (copy), ItemUtil (copy), WeldUtil (copy)
                if PlayerByUserId ~= Players.LocalPlayer then
                    return
                end

                local v17 = InventoryUtil.getHandItem(PlayerByUserId)

                if v17 ~= nil then
                    v17 = v17.itemType
                end

                if v9 ~= nil then
                    v9:Destroy()
                end

                if v11 ~= nil then
                    v11:Destroy()
                end

                if not v17 then
                    return nil
                end

                local v18 = ItemUtil.createItemInstance(v17)

                KnitClient2.Controllers.ViewmodelController:setHeldItem(v18)
                WeldUtil:weldCharacterAccessories(PlayerByUserId.Character)
            end)
        end)))
    end

    function self.onDisable(_, _, _, _) -- line: 171
    end

    EmoteHandlerController:registerHandler(SPIRIT_ASSASSIN_TOP_ASSASSIN, self)
end

KnitClient.CreateController(self.new())

return nil
