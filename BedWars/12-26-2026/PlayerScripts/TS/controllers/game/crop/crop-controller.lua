-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, Empty, GameQueryUtil, RandomUtil = out.AudioCategory, out.Empty, out.GameQueryUtil, out.RandomUtil
local AudioManager = out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Lighting, Players, TweenService = services.Lighting, services.Players, services.TweenService
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ItemViewport = RuntimeLib.import(script, script.Parent.Parent.Parent, "global", "inventory", "ui", "item-viewport").ItemViewport
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local CollectionTagAdded = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "collection", "collection-util").CollectionTagAdded
local getCropConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "crop", "crop-meta").getCropConfig
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local isUsingKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").isUsingKit
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 41
        return "CropController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 47
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 51
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "CropController"
end

function self.KnitStart(p2) -- line: 55
    -- upvalues: RuntimeLib (copy), default (copy), BlockEngine (copy), AudioCategory (copy), Empty (copy), GameQueryUtil (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), SyncEventPriority (copy), Maid (copy), make (copy), src2 (copy), Lighting (copy), Players (copy), TweenService (copy), ClientSyncEvents (copy), ItemViewport (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), CollectionTagAdded (copy), getCropConfig (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), getItemMeta (copy), ItemType (copy), default2 (copy), GameSound (copy), isUsingKit (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.PlaceBlock:setPriority(SyncEventPriority.HIGHEST):connect(function(p3) -- line: 58
        -- upvalues: BlockEngine (copy), getCropConfig (copy), ItemType (copy)
        if not getCropConfig(p3.blockType) then
            return nil
        end

        local v3 = BlockEngine:getStore():getBlockAt(p3.blockPosition - Vector3.new(0, 1, 0))

        if v3 then
            if getCropConfig(v3.Name) then
                p3:setCancelled(true)
            end

            if v3.Name == ItemType.BED then
                p3:setCancelled(true)
            end

            return
        end

        p3:setCancelled(true)

        return nil
    end)
    ClientSyncEvents.DamageBlock:connect(function(p4) -- line: 80
        -- upvalues: p2 (copy), BlockEngine (copy), Players (copy)
        local v4 = BlockEngine:getStore():getBlockAt(p4.blockPosition)

        if not v4 or p2:canBreakCrop(Players.LocalPlayer, v4) then
            return
        end

        p4:setCancelled(true)

        return nil
    end)
    default2.Client:WaitFor("HarvestCrop"):andThen(function(p5) -- line: 90
        -- upvalues: RuntimeLib (copy), default (copy), BlockEngine (copy), Empty (copy), GameQueryUtil (copy), AudioManager (copy), make (copy), src2 (copy), Lighting (copy), Players (copy), TweenService (copy), ItemViewport (copy), GameSound (copy)
        p5:Connect(function(p6) -- line: 91
            -- upvalues: RuntimeLib (copy), default (copy), BlockEngine (copy), Empty (copy), GameQueryUtil (copy), AudioManager (copy), make (copy), src2 (copy), Lighting (copy), Players (copy), TweenService (copy), ItemViewport (copy), GameSound (copy)
            if not (Players.LocalPlayer.Character and Players.LocalPlayer:DistanceFromCharacter(BlockEngine:getWorldPosition(p6.blockPosition)) <= 100) then
                return
            end

            local v5 = p6.floatEffectItem or p6.itemType
            local v6 = BlockEngine:getWorldPosition(p6.blockPosition)

            if p6.player ~= Players.LocalPlayer then
                AudioManager:playAudio(GameSound.CROP_HARVEST, {
                    position = v6
                })
            end

            local v7 = make("Part", {
                Name = "HarvestCropFloatEffect",
                Size = Vector3.new(1, 1, 1),
                Transparency = 1,
                Anchored = true,
                CanCollide = false,
                CFrame = CFrame.new(v6),
                Parent = Lighting
            })

            GameQueryUtil:setQueryIgnored(v7, true)

            local v8 = src2.createRef()
            local v9 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

            if not v9 then
                default.Warn("CropController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())
                v7:Destroy()

                return nil
            end

            local v10 = src2.mount(src2.createElement("BillboardGui", {
                [src2.Ref] = v8,
                Adornee = v7,
                Size = UDim2.fromScale(2.5, 2.5),
                LightInfluence = 0
            }, {
                src2.createElement(Empty, {
                    Size = UDim2.fromScale(1, 1),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5)
                }, {
                    src2.createElement(ItemViewport, {
                        ItemType = v5
                    })
                })
            }), v9)

            TweenService:Create(v8:getValue(), TweenInfo.new(0.7), {
                StudsOffsetWorldSpace = Vector3.new(0, 3.2, 0)
            }):Play()
            RuntimeLib.Promise.delay(0.5):andThen(function() -- line: 137
                -- upvalues: v8 (copy), TweenService (copy)
                TweenService:Create(v8:getValue(), TweenInfo.new(0.2), {
                    Size = UDim2.fromScale(0, 0)
                }):Play()
            end)
            RuntimeLib.Promise.delay(1.5):andThen(function() -- line: 144
                -- upvalues: v10 (copy), src2 (copy)
                src2.unmount(v10)
            end)
        end)
    end)
    CollectionTagAdded("HarvestableCrop", function(p7) -- line: 152
        -- upvalues: BlockEngine (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), Maid (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), getCropConfig (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), getItemMeta (copy), ItemType (copy), default2 (copy), GameSound (copy), isUsingKit (copy)
        local PlayerByUserId = Players:GetPlayerByUserId((p7:GetAttribute("PlacedByUserId")))
        local v11 = getCropConfig(p7.Name)

        if (if v11 == nil then v11 else v11.requireKit) and not isUsingKit(Players.LocalPlayer, v11.requireKit) then
            return nil
        end

        local v12 = KnitClient.Controllers.TeamController:getPlayerTeam(Players.LocalPlayer)

        if (if PlayerByUserId == nil then nil else KnitClient.Controllers.TeamController:getPlayerTeam(PlayerByUserId)) ~= v12 then
            return nil
        end

        if v11 ~= nil then
            v11 = v11.disableTeammatePickup
        end

        if v11 and PlayerByUserId ~= Players.LocalPlayer then
            return nil
        end

        local v13 = Maid.new()
        local v14 = getItemMeta(p7.Name)

        v13:GiveTask(KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
            ActionText = "Harvest",
            HoldDuration = 0,
            RequiresLineOfSight = false,
            MaxActivationDistance = 6,
            ObjectText = v14.displayName,
            Parent = p7
        }).Triggered:Connect(function(p8) -- line: 193
            -- upvalues: p7 (copy), BlockEngine (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), ItemType (copy), default2 (copy), GameSound (copy)
            GameAnimationUtil:playAnimation(p8, AnimationType.PUNCH)

            if p7.Name == ItemType.CHICKEN_EGG_BLOCK then
                local CHICKEN_ATTACK_1 = GameSound.CHICKEN_ATTACK_1

                if p8 then
                    local taliyah = BedwarsKitSkinMeta[KnitClient.Controllers.KitController:getKitSkin(p8)].taliyah
                    local entity

                    if taliyah ~= nil then
                        entity = taliyah.entity

                        if entity ~= nil then
                            entity = entity.sounds

                            if entity ~= nil then
                                entity = entity.attack
                            end
                        end
                    else
                        entity = taliyah
                    end

                    if entity then
                        CHICKEN_ATTACK_1 = RandomUtil.fromList(unpack(taliyah.entity.sounds.attack))
                    end
                end

                AudioManager:playAudio(CHICKEN_ATTACK_1, {
                    category = AudioCategory.EFFECTS
                })
            elseif p7:GetAttribute("CropKitSkin") == BedwarsKitSkin.FARMER_CLETUS_VALENTINE then
                AudioManager:playAudio(GameSound.VALENTINE_CROP_HARVEST)
            else
                AudioManager:playAudio(GameSound.CROP_HARVEST)
            end

            default2.Client:Get("CropHarvest"):CallServer({
                position = BlockEngine:getBlockPosition(p7.Position)
            })
        end))
    end)
end

function self.canBreakCrop(_, p10, p11) -- line: 230
    -- upvalues: KnitClient (copy), Players (copy), getCropConfig (copy)
    if getCropConfig(p11.Name) then
        local PlacedByUserId = p11:GetAttribute("PlacedByUserId")

        if PlacedByUserId ~= 0 and PlacedByUserId == PlacedByUserId and PlacedByUserId then
            local PlayerByUserId = Players:GetPlayerByUserId(PlacedByUserId)

            if PlayerByUserId then
                if KnitClient.Controllers.TeamController:getPlayerTeam(PlayerByUserId) ~= KnitClient.Controllers.TeamController:getPlayerTeam(p10) then
                    return true
                end

                return p10.UserId == PlacedByUserId
            end
        end
    end

    return true
end

return {
    CropController = KnitClient.CreateController(self.new())
}
