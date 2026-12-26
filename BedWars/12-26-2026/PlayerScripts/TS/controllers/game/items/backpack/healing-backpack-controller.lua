-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TweenService, Workspace = services.Players, services.TweenService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 25
        return "HealingBackpckController"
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
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "HealingBackpckController"
    p1.abilityMaid = Maid.new()
end

function self.equip(p2) -- line: 40
    -- upvalues: Flamework (copy), AbilityId (copy), getItemMeta (copy), ItemType (copy)
    local v3 = true

    p2.abilityMaid:GiveTask(function() -- line: 42
        -- upvalues: v3 (ref)
        v3 = false

        return v3
    end)
    task.spawn(function() -- line: 46
        -- upvalues: p2 (copy), v3 (ref), Flamework (copy), AbilityId (copy), getItemMeta (copy), ItemType (copy)
        local v4 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
        local HEALING_BACKPACK = AbilityId.HEALING_BACKPACK
        local image = getItemMeta(ItemType.HEALING_BACKPACK).image

        if image == nil then
            image = ""
        end

        local t4 = {
            abilityButton = {
                icon = image
            }
        }

        t4.abilityType = "MiscPrimary"

        local v5 = v4:enableAbility(HEALING_BACKPACK, t4):expect()

        if v3 then
            p2.abilityMaid:GiveTask(v5)
        else
            v5.Destroy()
        end
    end)
end

function self.unequip(p3) -- line: 68
    p3.abilityMaid:DoCleaning()
end

function self.KnitStart(p4) -- line: 71
    -- upvalues: AudioManager (copy), Maid (copy), make (copy), Players (copy), TweenService (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), AbilityId (copy), BedwarsImageId (copy), InventoryUtil (copy), ItemType (copy), default (copy), GameSound (copy)
    KnitController.KnitStart(p4)
    ClientSyncEvents.AbilityUsed:connect(function(p5) -- line: 73
        -- upvalues: Players (copy), AbilityId (copy), InventoryUtil (copy), ItemType (copy), default (copy)
        local v6 = p5.ability == AbilityId.HEALING_BACKPACK and p5.userCharacter == Players.LocalPlayer.Character

        if v6 then
            local v7 = InventoryUtil.getBackpackItem(Players.LocalPlayer)

            if v7 ~= nil then
                v7 = v7.itemType
            end

            v6 = v7 == ItemType.HEALING_BACKPACK
        end

        if v6 then
            default.Client:Get("HealingBackpackUsed"):SendToServer({
                player = Players.LocalPlayer
            })
        end
    end)
    ClientSyncEvents.BackpackEquipEvent:connect(function(p6) -- line: 88
        -- upvalues: p4 (copy), Players (copy), ItemType (copy)
        if p6.player == Players.LocalPlayer then
            if p6.item == ItemType.HEALING_BACKPACK then
                p4:equip()
            else
                p4:unequip()
            end
        end
    end)
    default.Client:Get("HealingBackpackEffect"):Connect(function(p7) -- line: 97
        -- upvalues: Maid (copy), make (copy), Players (copy), TweenService (copy), Workspace (copy), BedwarsImageId (copy)
        local Character = p7.healer.Character
        local Character2 = p7.target.Character
        local v8 = not (if Character == nil then Character else Character:IsDescendantOf(Workspace))

        if not v8 then
            v8 = not (if Character2 == nil then Character2 else Character2:IsDescendantOf(Workspace))
        end

        if v8 then
            return nil
        end

        local UpperTorso = Character:FindFirstChild("UpperTorso")

        if UpperTorso ~= nil then
            UpperTorso = UpperTorso:FindFirstChild("BodyFrontAttachment")
        end

        local UpperTorso2 = Character2:FindFirstChild("UpperTorso")

        if UpperTorso2 ~= nil then
            UpperTorso2 = UpperTorso2:FindFirstChild("BodyFrontAttachment")
        end

        if UpperTorso and UpperTorso2 then
            local v9 = Maid.new()
            local v10 = make("Beam", {
                TextureSpeed = 0.7,
                Width0 = 0,
                Width1 = 0,
                FaceCamera = true,
                Attachment0 = UpperTorso,
                Attachment1 = UpperTorso2,
                Texture = BedwarsImageId.WHITE_BEAM_ARROW,
                Color = ColorSequence.new(Color3.fromRGB(33, 247, 61)),
                Parent = if p7.healer == Players.LocalPlayer then Workspace else UpperTorso
            })

            v9:GiveTask(v10)

            local v11 = TweenService:Create(v10, TweenInfo.new(2), {
                Width0 = 2.5,
                Width1 = 1
            })

            v9:GiveTask(v11)
            v11:Play()

            for _, v12 in { Character, Character2 } do
                v9:GiveTask(v12.AncestryChanged:Connect(function() -- line: 146
                    -- upvalues: v9 (copy), v12 (copy), Workspace (copy)
                    if not v12:IsDescendantOf(Workspace) then
                        v9:DoCleaning()
                    end
                end))
            end

            task.delay(2, function() -- line: 152
                -- upvalues: v9 (copy)
                v9:DoCleaning()
            end)
        end
    end)
    default.Client:Get("HealingBackpackSound"):Connect(function(p8) -- line: 157
        -- upvalues: AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.HEALING_BACKPACK_USED, {
            rollOffMaxDistance = 45,
            volumeMultiplier = 0.5,
            position = p8.position
        })
    end)
end

KnitClient.CreateController(self.new())

return nil
