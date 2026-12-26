-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, DeviceUtil, AudioManager, WatchCollectionTag = out.AnimationUtil, out.DeviceUtil, out.AudioManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local InventoryEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "inventory-entity").InventoryEntity
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 25
        return "ChestController"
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
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ChestController"
end

function self.KnitStart(p2) -- line: 39
    -- upvalues: Flamework (copy), default (copy), DeviceUtil (copy), WatchCollectionTag (copy), KnitClient (copy), Players (copy), KnitController (copy), BedwarsAppIds (copy), InventoryEntity (copy), getItemMeta (copy), ItemType (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("chest", function(p3) -- line: 41
        -- upvalues: p2 (copy), Flamework (copy), default (copy), DeviceUtil (copy), KnitClient (copy), Players (copy), BedwarsAppIds (copy), InventoryEntity (copy), getItemMeta (copy), ItemType (copy)
        local v3 = getItemMeta(p3.Name)

        KnitClient.Controllers.ProximityPromptController:createProximityPrompt({
            Name = "Open",
            HoldDuration = 0,
            RequiresLineOfSight = false,
            MaxActivationDistance = 7.5,
            ActionText = "Open",
            ObjectText = v3.displayName,
            ClickablePrompt = DeviceUtil.isMobileControls(),
            Parent = p3,
            UIOffset = if p3.Name == ItemType.TEAM_CRATE then Vector2.new(0, 75) else Vector2.new(0, 0)
        }).Triggered:Connect(function() -- line: 66
            -- upvalues: p3 (copy), p2 (copy), Flamework (copy), default (copy), Players (copy), BedwarsAppIds (copy), InventoryEntity (copy), ItemType (copy)
            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character = Character:GetAttribute("GhostForm")
            end

            if Character ~= 0 and Character == Character and Character ~= "" and Character then
                return nil
            end

            local v4

            if p3.Name == ItemType.PERSONAL_CHEST or p3.Name == ItemType.OG_PERSONAL_CHEST then
                local v5 = InventoryEntity:waitForLocalPrivateInventory()

                if not v5 then
                    default.Warn("[ChestController] Private inventory was not available after 10 seconds.")

                    return nil
                end

                v4 = v5:FindFirstChild(Players.LocalPlayer.Name .. "_personal")
            elseif p3.Name == ItemType.LUCKY_BLOCK_ITEM_SMELTER then
                local v6 = InventoryEntity:waitForLocalPrivateInventory()

                if not v6 then
                    default.Warn("[ChestController] Private inventory was not available after 10 seconds.")

                    return nil
                end

                v4 = v6:FindFirstChild(Players.LocalPlayer.Name .. "_smelter")
            else
                local ChestFolderValue = p3:FindFirstChild("ChestFolderValue")

                if ChestFolderValue then
                    v4 = ChestFolderValue.Value
                end
            end

            if v4 and Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CHEST_INVENTORY, {
                chestBlock = p3
            }) then
                p2:openChest(v4)
            end
        end)
        p3:GetAttributeChangedSignal("ChestOpened"):Connect(function(_) -- line: 101
            -- upvalues: p3 (copy), p2 (copy)
            if p3:GetAttribute("ChestOpened") == true then
                p2:playChestOpenAnimation(p3)
            end
        end)

        if p3:GetAttribute("ChestOpened") == true then
            p2:playChestOpenAnimation(p3)
        end
    end)
end

function self.playChestOpenAnimation(_, p6) -- line: 111
    -- upvalues: default (copy), AnimationUtil (copy), AudioManager (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
    local v7 = p6:WaitForChild("Model", 3)

    if v7 ~= nil then
        v7 = v7:WaitForChild("AnimationController", 3)

        if v7 ~= nil then
            v7 = v7:WaitForChild("Animator", 5)
        end
    end

    if not (if v7 == nil then v7 else v7:IsA("Animator")) then
        default.Warn("[ChestController] Animator was not available for " .. p6.Name .. ".")

        return nil
    end

    local v8 = AnimationUtil:playAnimation(v7, GameAnimationUtil:getAssetId(AnimationType.CHEST_OPEN))

    if v8 ~= nil then
        v8:GetMarkerReachedSignal("open"):Connect(function() -- line: 131
            -- upvalues: v8 (copy)
            v8:AdjustSpeed(0)
        end)
    end

    AudioManager:playAudio(GameSound.TREASURE_CHEST_UNLOCK, {
        position = p6.Position
    })
end

function self.openChest(_, p8) -- line: 139
    -- upvalues: Flamework (copy), DeviceUtil (copy), default2 (copy)
    if not DeviceUtil.isHoarceKat() then
        Flamework.resolveDependency("client/controllers/global/inventory/inventory-dragging-controller@InventoryDraggingController"):setOpenedChest(p8)
    end

    task.spawn(function() -- line: 143
        -- upvalues: p8 (copy), default2 (copy)
        default2.Client:GetNamespace("Inventory"):Get("SetObservedChest"):SendToServer(p8)
    end)
end

KnitClient.CreateController(self.new())

return nil
