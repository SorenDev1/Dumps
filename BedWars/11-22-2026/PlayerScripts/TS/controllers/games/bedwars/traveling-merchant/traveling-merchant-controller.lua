-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, AudioManager, WatchCollectionTag = out.AnimationUtil, out.AudioManager, out.WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "traveling-merchant", "traveling-merchant-meta")
local TRAVELING_MERCHANT_ITEM_ATTRIBUTE, TRAVELING_MERCHANT_ITEM_TAG, TRAVELING_MERCHANT_OPEN_ATTRIBUTE, TRAVELING_MERCHANT_WAGON_TAG = v2.TRAVELING_MERCHANT_ITEM_ATTRIBUTE, v2.TRAVELING_MERCHANT_ITEM_TAG, v2.TRAVELING_MERCHANT_OPEN_ATTRIBUTE, v2.TRAVELING_MERCHANT_WAGON_TAG
local TravelingMerchantUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "traveling-merchant", "traveling-merchant-util").TravelingMerchantUtil
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local TravelingMerchantUnlockCountdown = RuntimeLib.import(script, script.Parent, "ui", "countdown", "traveling-merchant-unlock-countdown").TravelingMerchantUnlockCountdown
local TravelingMerchantItemPopup = RuntimeLib.import(script, script.Parent, "ui", "item", "traveling-merchant-item").TravelingMerchantItemPopup
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 49
        return "TravelingMerchantController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 55
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 59
    -- upvalues: KnitController (copy), default2 (copy)
    KnitController.constructor(p1)
    p1.Name = "TravelingMerchantController"
    p1.merchantActive = false
    p1.shopOpen = false
    p1.cleanupMap = {}
    p1.billboardMap = {}
    p1.purchaseRequestRemote = default2.Client:Get("TravelingMerchantPurchaseRequest")
end

function self.KnitStart(p2) -- line: 68
    -- upvalues: WatchCollectionTag (copy), ClientSyncEvents (copy), KnitController (copy), TRAVELING_MERCHANT_ITEM_ATTRIBUTE (copy), TRAVELING_MERCHANT_ITEM_TAG (copy), TRAVELING_MERCHANT_WAGON_TAG (copy), TravelingMerchantUtil (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag(TRAVELING_MERCHANT_WAGON_TAG, function(p3) -- line: 71
        -- upvalues: p2 (copy)
        p2.merchantInstance = p3
        p2:handleWagonSpawn(p3)
        p2:createPurchasePrompt()
    end)
    WatchCollectionTag(TRAVELING_MERCHANT_ITEM_TAG, function(p4) -- line: 78
        -- upvalues: p2 (copy), TRAVELING_MERCHANT_ITEM_ATTRIBUTE (copy), TravelingMerchantUtil (copy)
        local v5 = TravelingMerchantUtil:getShopItemByItemType((p4:GetAttribute(TRAVELING_MERCHANT_ITEM_ATTRIBUTE)))

        if not v5 then
            return nil
        end

        if not p2.shopOpen then
            p2.shopOpen = true
            p2:handleShopOpen()
        end

        p2:handleWagonItemSpawn(v5, p4)
        p4.AncestryChanged:Connect(function(_, p6) -- line: 92
            -- upvalues: v5 (copy), p2 (copy)
            if p6 == nil then
                p2:handleWagonItemDespawn(v5)
            end
        end)
    end)
    ClientSyncEvents.TravelingMerchantBillboardMounted:connect(function(p7) -- line: 99
        -- upvalues: p2 (copy)
        p2.billboardMap[p7.merchantItem] = p7.billboard
    end)
    p2:handleItemSelection()
end

function self.handleWagonSpawn(p8, p9) -- line: 108
    -- upvalues: AnimationUtil (copy), make (copy), src2 (copy), default (copy), Players (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), TRAVELING_MERCHANT_OPEN_ATTRIBUTE (copy), TravelingMerchantUnlockCountdown (copy)
    p8.merchantActive = true

    local Attribute = p9:GetAttribute(TRAVELING_MERCHANT_OPEN_ATTRIBUTE)

    if Attribute ~= nil then
        local v6 = Attribute - Workspace:GetServerTimeNow()

        if v6 > 10 then
            local v7 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

            if not v7 then
                default.Warn("Timed out waiting for " .. Players.LocalPlayer:GetFullName() .. ".PlayerGui")

                return nil
            end

            local v8 = src2.mount(src2.createElement(TravelingMerchantUnlockCountdown, {
                shopOpensIn = v6,
                wagonInstance = p9
            }), v7)

            task.delay(v6 + 0.5, function() -- line: 126
                -- upvalues: v8 (copy), src2 (copy)
                return src2.unmount(v8)
            end)
        end
    end

    task.delay(5, function() -- line: 133
        -- upvalues: p9 (copy), AnimationUtil (copy), make (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy)
        local v9 = p9:WaitForChild("TravelingMerchantNPC", 5)

        if not v9 then
            default.Warn("Timed out waiting for " .. p9:GetFullName() .. ".TravelingMerchantNPC")

            return nil
        end

        local v10 = p9:WaitForChild("TravelingMerchantNPC", 5)

        if not v10 then
            default.Warn("Timed out waiting for " .. p9:GetFullName() .. ".TravelingMerchantNPC")

            return nil
        end

        local v11 = v10:WaitForChild("Humanoid", 5)

        if v11 then
            if not p9:FindFirstChildWhichIsA("Animator") then
                make("Animator", {
                    Parent = v11
                })
            end

            AnimationUtil:playAnimation(v9, GameAnimationUtil:getAssetId(AnimationType.MERCHANT_IDLE))

            return
        end

        default.Warn("Timed out waiting for " .. v10:GetFullName() .. ".Humanoid")

        return nil
    end)
end

function self.handleShopOpen(p10) -- line: 160
    -- upvalues: AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
    if not p10.merchantInstance then
        return nil
    end

    local v12 = AnimationUtil:playAnimation(p10.merchantInstance, GameAnimationUtil:getAssetId(AnimationType.MERCHANT_WAGON_IDLE))

    if v12 then
        v12:AdjustSpeed(0.5)
    end
end

function self.createPurchasePrompt(p11) -- line: 170
    -- upvalues: Flamework (copy), AnimationUtil (copy), AudioManager (copy), KnitClient2 (copy), make (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), TravelingMerchantUtil (copy)
    p11.purchasePrompt = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
        Name = "TravelingMerchantPurchasePrompt",
        Enabled = false,
        HoldDuration = 1.5,
        RequiresLineOfSight = false,
        ObjectText = "itemName",
        ActionText = "Buy",
        UIOffset = Vector2.new(0, -80)
    })
    p11.purchasePrompt.Triggered:Connect(function() -- line: 181
        -- upvalues: p11 (copy), Flamework (copy), AnimationUtil (copy), AudioManager (copy), make (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), TravelingMerchantUtil (copy)
        if p11.selectedItem then
            p11.purchaseRequestRemote:CallServerAsync({
                merchantItem = p11.selectedItem
            }):andThen(function(p12) -- line: 186
                -- upvalues: p11 (copy), Flamework (copy), AnimationUtil (copy), AudioManager (copy), make (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), TravelingMerchantUtil (copy)
                local selectedItem

                if p12 then
                    if p11.merchantInstance then
                        local v13 = p11.merchantInstance:WaitForChild("TravelingMerchantNPC", 5)

                        if not v13 then
                            default.Warn("Timed out waiting for " .. p11.merchantInstance:GetFullName() .. ".TravelingMerchantNPC")

                            return nil
                        end

                        local v14 = p11.merchantInstance:WaitForChild("TravelingMerchantNPC", 5)

                        if not v14 then
                            default.Warn("Timed out waiting for " .. p11.merchantInstance:GetFullName() .. ".TravelingMerchantNPC")

                            return nil
                        end

                        local v15 = v14:WaitForChild("Humanoid", 5)

                        if not v15 then
                            default.Warn("Timed out waiting for " .. v14:GetFullName() .. ".Humanoid")

                            return nil
                        end

                        if not p11.merchantInstance:FindFirstChildWhichIsA("Animator") then
                            make("Animator", {
                                Parent = v15
                            })
                        end

                        AnimationUtil:playAnimation(v13, GameAnimationUtil:getAssetId(AnimationType.MERCHANT_PURCHASE))
                    end

                    selectedItem = p11.selectedItem
                else
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                        message = "Failed to complete purchase."
                    })
                end

                if (not p12 or selectedItem) and p12 then
                    AudioManager:playAudio(TravelingMerchantUtil:getPurchaseSoundForRarity(p11.selectedItem.rarity), {
                        position = nil
                    })
                end
            end)
        end
    end)
end

function self.handleWagonItemSpawn(p13, p14, p15) -- line: 233
    -- upvalues: Maid (copy), src2 (copy), default (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), BLOCK_SIZE (copy), TravelingMerchantUtil (copy), EffectUtil (copy), TravelingMerchantItemPopup (copy)
    local v17 = Maid.new()
    local v18 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v18 then
        default.Warn("Timed out waiting for " .. Players.LocalPlayer:GetFullName() .. ".PlayerGui")

        return nil
    end

    local v19 = src2.mount(src2.createElement(TravelingMerchantItemPopup, {
        merchantItem = p14,
        merchantItemInstance = p15
    }), v18)

    v17:GiveTask(function() -- line: 245
        -- upvalues: v19 (copy), src2 (copy)
        return src2.unmount(v19)
    end)
    v17:GiveTask(RunService.Heartbeat:Connect(function(p16) -- line: 249
        -- upvalues: p15 (copy), Workspace (copy), BLOCK_SIZE (copy)
        if p15.Parent == nil then
            return nil
        end

        local CurrentCamera = Workspace.CurrentCamera

        if CurrentCamera ~= nil then
            CurrentCamera = CurrentCamera.CFrame
        end

        if not CurrentCamera or (CurrentCamera.Position - p15.Position).Magnitude > 40 * BLOCK_SIZE then
            return nil
        end

        debug.profilebegin("traveling-merchant-inventory")

        local Orientation = p15.Orientation

        p15.Orientation = Vector3.new(Orientation.X, Orientation.Y + p16 * 25, Orientation.Z)

        for v21, descendant in (p15:GetDescendants()) do
            local _ = v21 - 1

            if descendant.Parent ~= nil and descendant:IsA("BasePart") then
                local Orientation = descendant.Orientation

                descendant.Orientation = Vector3.new(Orientation.X, Orientation.Y + p16 * 25, Orientation.Z)
            end
        end

        debug.profileend()
    end))

    local clone = ReplicatedStorage.Assets.Effects.TravelingMerchantItemEffect:Clone()
    local v23 = TravelingMerchantUtil:getRarityColor(p14.rarity)

    clone.Root.Particle.RarityRing.Color = ColorSequence.new(v23)
    clone:PivotTo(p15.CFrame - Vector3.new(0, 0.5, 0))
    clone.Parent = Workspace
    EffectUtil:playEffects({
        clone
    }, nil)
    v17:GiveTask(clone)
    p13.cleanupMap[p14] = v17
end

function self.handleWagonItemDespawn(p17, p18) -- line: 298
    local v24 = p17.cleanupMap[p18]

    if v24 then
        v24:DoCleaning()
        p17.cleanupMap[p18] = nil
    end

    p17.billboardMap[p18] = nil
end

function self.handleItemSelection(p19) -- line: 313
    -- upvalues: v1 (copy), Players (copy), getItemMeta (copy)
    task.spawn(function() -- line: 329
        -- upvalues: p19 (copy), v1 (copy), Players (copy), getItemMeta (copy)
        while true do
            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character = Character:GetPivot().Position
            end

            if p19.merchantActive and Character and p19.purchasePrompt then
                local v25, v26
                local n1 = 1e999
                local Adornee

                for v27, v28 in (v1.keys(p19.billboardMap)) do
                    local _ = v27 - 1
                    local v29 = p19.billboardMap[v28]

                    if v29 then
                        local Adornee2 = v29.Adornee
                        local Magnitude = (Adornee2.Position - Character).Magnitude

                        if Magnitude <= 6 and Magnitude < n1 then
                            Adornee = Adornee2
                            v25 = v29
                            v26 = v28
                            n1 = Magnitude
                        end
                    end
                end

                if p19.enabledBillboard then
                    p19.enabledBillboard.Enabled = false
                    p19.enabledBillboard = nil
                end

                if v26 and v25 then
                    p19.selectedItem = v26
                    v25.Enabled = true
                    p19.enabledBillboard = v25

                    if p19.purchasePrompt.Parent ~= Adornee then
                        p19.purchasePrompt.ObjectText = getItemMeta(v26.item).displayName
                        p19.purchasePrompt.Parent = nil
                        p19.purchasePrompt.Parent = Adornee
                        p19.purchasePrompt.Enabled = false
                        p19.purchasePrompt.Enabled = true
                    end
                else
                    if p19.purchasePrompt then
                        p19.purchasePrompt.Parent = nil
                        p19.purchasePrompt.Enabled = false
                    end

                    if p19.selectedItem then
                        p19.selectedItem = nil
                    end
                end
            end

            task.wait(0.2)
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
