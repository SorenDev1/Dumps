-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, ColorUtil, ConstantManager = out.AudioCategory, out.AnimationUtil, out.ColorUtil, out.ConstantManager
local GameQueryUtil, RandomUtil, AudioManager = out.GameQueryUtil, out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local InOutQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InOutQuad
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local CollectionTagAdded = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "collection", "collection-util").CollectionTagAdded
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local EventMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-meta").EventMeta
local EventType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-metadata").EventType
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local default3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local v1 = ConstantManager.registerConstants(script, {
    P1XRange = NumberRange.new(-30, 30),
    P1YRange = NumberRange.new(-15, 15),
    P1ZRange = NumberRange.new(-15, 15)
})
local t1 = {
    GameSound.PENGUIN_ATTACK_1,
    GameSound.PENGUIN_ATTACK_2,
    GameSound.PENGUIN_ATTACK_3
}
local t2 = {
    GameSound.PENGUIN_DAMAGED_5,
    GameSound.PENGUIN_DAMAGED_6,
    GameSound.PENGUIN_DAMAGED_7,
    GameSound.PENGUIN_DAMAGED_8
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 46
        return "PenguinCatchingEventController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 52
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 56
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "PenguinCatchingEventController"
    p1.nextCheck = -1
    p1.cooldown = 0.3
    p1.random = Random.new()
end

function self.KnitStart(p2) -- line: 63
    -- upvalues: Flamework (copy), default (copy), AudioCategory (copy), AnimationUtil (copy), ColorUtil (copy), RandomUtil (copy), AudioManager (copy), make (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), CollectionTagAdded (copy), CooldownId (copy), EntityUtil (copy), EventMeta (copy), EventType (copy), getItemMeta (copy), ItemType (copy), ItemUtil (copy), default3 (copy), GameSound (copy), t1 (copy), t2 (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.ProjectileLaunched:connect(function(p3) -- line: 65
        -- upvalues: Flamework (copy), CooldownId (copy), getItemMeta (copy), ItemType (copy)
        if p3:isLocalShooter() and p3.projectileType == "penguin_web" then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown(CooldownId.WEB_LAUNCHER, getItemMeta(ItemType.WEB_LAUNCHER).projectileSource.fireDelaySec)
        end
    end)
    ClientSyncEvents.ProjectileLaunched:connect(function(p4) -- line: 70
        -- upvalues: Flamework (copy), CooldownId (copy), getItemMeta (copy), ItemType (copy)
        if p4:isLocalShooter() and p4.projectileType == "big_web" then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown(CooldownId.BIG_WEB_LAUNCHER, getItemMeta(ItemType.BIG_WEB_LAUNCHER).projectileSource.fireDelaySec)
        end
    end)
    default3.Client:Get("WebHitPlayer"):Connect(function(p5) -- line: 75
        -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
        local clone = ReplicatedStorage.Assets.Effects.PenguinWebEffect:Clone()

        clone.Size *= 2

        local Character = p5.player.Character

        if Character ~= nil then
            Character = Character.PrimaryPart

            if Character ~= nil then
                Character = Character.Position
            end
        end

        if not Character then
            return nil
        end

        AudioManager:playAudio(GameSound.WEB_CAUGHT, {
            position = Character
        })
        clone.Position = Character - Vector3.new(0, 1, 0)
        clone.Parent = Workspace
        task.delay(0.75, function() -- line: 95
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end)

    if not EventMeta[EventType.PENGUIN_CATCHING_LOBBY_EVENT].active then
        return false
    end

    default3.Client:OnEvent("PlunderProc", function(p6, p7, _, p9) -- line: 103
        -- upvalues: p2 (copy), default (copy), AudioCategory (copy), AudioManager (copy), Players (copy), ReplicatedStorage (copy), getItemMeta (copy), ItemUtil (copy), GameSound (copy)
        local PrimaryPart = p6.PrimaryPart

        if PrimaryPart then
            local v4 = p6 == Players.LocalPlayer.Character

            if v4 and not p9 then
                AudioManager:playAudio(GameSound.CONFETTI, {
                    category = AudioCategory.COSMETICS
                })
            end

            local n1 = 0
            local PrimaryPartPosition = PrimaryPart.Position

            if p2.eventNpcPosition then
                PrimaryPartPosition = p2.eventNpcPosition
            end

            Players:GetPlayerFromCharacter(p6)

            local v5 = ReplicatedStorage:WaitForChild("Items", 10)

            if v5 then
                for _, v6 in p7 do
                    local v7 = math.min(v6.amount, 5)
                    local v8 = v5:WaitForChild(v6.itemType, 3)

                    if v8 then
                        local v9 = ItemUtil.cloneItemIntoModel(v8)
                        local n2 = 0
                        local v10 = false

                        while true do
                            if v10 then
                                n2 += 1
                            else
                                v10 = true
                            end

                            if n2 < math.ceil(v7) then
                                task.spawn(function() -- line: 145
                                    -- upvalues: PrimaryPart (copy), v4 (copy), n1 (ref), PrimaryPartPosition (ref), v6 (copy), v9 (copy), p2 (copy), AudioCategory (copy), AudioManager (copy), getItemMeta (copy), GameSound (copy)
                                    task.wait(math.random() * 0.2)
                                    p2:playEffect(v9, PrimaryPartPosition, function() -- line: 147
                                        -- upvalues: PrimaryPart (copy)
                                        return PrimaryPart.CFrame
                                    end, 0.5 + math.random() * 0.2):andThen(function(p10) -- line: 150
                                        -- upvalues: PrimaryPart (copy), v4 (copy), n1 (ref), v6 (copy), AudioCategory (copy), AudioManager (copy), getItemMeta (copy), GameSound (copy)
                                        if not p10 then
                                            return
                                        end

                                        local PICKUP_ITEM_DROP = GameSound.PICKUP_ITEM_DROP
                                        local t6 = {
                                            volumeMultiplier = 0.8,
                                            position = if v4 then nil else PrimaryPart.Position
                                        }
                                        local v11 = n1

                                        n1 += 1
                                        t6.playbackSpeedMultiplier = v11 / 50 + 1
                                        t6.category = AudioCategory.COSMETICS
                                        AudioManager:playAudio(PICKUP_ITEM_DROP, t6)

                                        local pickUpOverlaySound = getItemMeta(v6.itemType).pickUpOverlaySound
                                        local AudioManager2, t7, Position, v12

                                        if pickUpOverlaySound == "" then
                                            v12 = true
                                        elseif pickUpOverlaySound then
                                            AudioManager2 = AudioManager
                                            t7 = {
                                                volumeMultiplier = 0.9
                                            }

                                            if not v4 then
                                                Position = PrimaryPart.Position
                                            end

                                            v12 = false
                                        else
                                            v12 = true
                                        end

                                        if v12 then
                                            return
                                        end

                                        t7.position = Position

                                        local v13 = n1

                                        n1 += 1
                                        t7.playbackSpeedMultiplier = v13 / 50 + 1
                                        t7.category = AudioCategory.COSMETICS
                                        AudioManager2:playAudio(pickUpOverlaySound, t7)
                                    end)
                                end)
                                continue
                            end

                            break
                        end

                        continue
                    end

                    default.Warn("[PenguinCatchingEventController] Timed out waiting for ReplicatedStorage.Items." .. v6.itemType)
                end

                return
            end

            default.Warn("[PenguinCatchingEventController] Timed out waiting for ReplicatedStorage.Items")
        end

        return nil
    end)
    CollectionTagAdded("LobbyBabyPenguin", function(p11) -- line: 203
        -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), make (copy), Workspace (copy), EntityUtil (copy), GameSound (copy), t1 (copy)
        local v14 = EntityUtil:getEntity(p11)
        local PrimaryPart = p11.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        if PrimaryPart then
            AudioManager:playAudio(GameSound.PENGUIN_SQUAWK_1, {
                position = PrimaryPart
            })
        end

        make("Highlight", {
            Name = "PenguinHighlight",
            FillTransparency = 0.7,
            OutlineTransparency = 0.2,
            FillColor = Color3.fromRGB(255, 61, 0),
            OutlineColor = Color3.fromRGB(255, 0, 0),
            Parent = p11,
            DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        })
        task.spawn(function() -- line: 224
            -- upvalues: p11 (copy), v14 (copy), PrimaryPart (ref), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), Workspace (copy), t1 (copy)
            while true do
                local v15 = task.wait(math.random(5, 10))

                if v15 == 0 or v15 ~= v15 or not v15 then
                    break
                end

                local v16 = v14

                if v14 ~= nil then
                    v16 = v14:isDead()
                end

                if v16 or p11.Parent ~= Workspace or not v14 then
                    break
                end

                AudioManager:playAudio(RandomUtil.fromList(unpack(t1)), {
                    position = PrimaryPart,
                    category = AudioCategory.COSMETICS
                })
            end
        end)
    end)
    default3.Client:Get("PenguinCaptured"):Connect(function(p12) -- line: 248
        -- upvalues: AudioCategory (copy), AnimationUtil (copy), ColorUtil (copy), RandomUtil (copy), AudioManager (copy), make (copy), ReplicatedStorage (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), t2 (copy)
        local clone = ReplicatedStorage.Assets.Effects.PenguinWebEffect:Clone()
        local PrimaryPart = p12.penguinModel.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        if not PrimaryPart then
            return nil
        end

        AudioManager:playAudio(RandomUtil.fromList(unpack(t2)), {
            position = PrimaryPart,
            category = AudioCategory.COSMETICS
        })
        AudioManager:playAudio(GameSound.WEB_CAUGHT, {
            position = PrimaryPart
        })
        clone.Position = PrimaryPart
        clone.Parent = p12.penguinModel
        AnimationUtil:playAnimation(p12.penguinModel, GameAnimationUtil:getAssetId(AnimationType.PENGUIN_IDLE_2), {
            looped = true
        })
        make("BillboardGui", {
            StudsOffset = Vector3.new(0, 3, 0),
            Brightness = 1.5,
            ResetOnSpawn = false,
            Size = UDim2.new(4, 20, 4, 20),
            Parent = p12.penguinModel.PrimaryPart,
            Children = {
                make("TextLabel", {
                    Name = "Name",
                    TextSize = 14,
                    RichText = true,
                    TextScaled = true,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ZIndex = 10,
                    Text = "Caught by " .. p12.player.Name,
                    Size = UDim2.fromScale(1, 0.25),
                    TextColor3 = ColorUtil.WHITE,
                    TextXAlignment = Enum.TextXAlignment.Center,
                    TextYAlignment = Enum.TextYAlignment.Top,
                    Font = Enum.Font.Arial
                })
            }
        })
    end)
end

self.playEffect = RuntimeLib.async(function(p13, p14, p15, p16, p17, p18) -- line: 294
    -- upvalues: GameQueryUtil (copy), InOutQuad (copy), Workspace (copy), default2 (copy), v1 (copy)
    local v18 = p14
    local ServerTimeNow = Workspace:GetServerTimeNow()
    local v19, v20

    if p18 == 0 then
        v20 = false
    elseif p18 == p18 and p18 then
        v19 = p18
        v20 = true
    else
        v20 = false
    end

    if not v20 then
        v19 = ServerTimeNow
    end

    local v21 = ServerTimeNow - v19
    local v22 = p16()

    if not v22 then
        return false
    end

    local Position = (v22 * CFrame.new(p13.random:NextNumber(v1.P1XRange.Min, v1.P1XRange.Max), p13.random:NextNumber(v1.P1YRange.Min, v1.P1YRange.Max), p13.random:NextNumber(v1.P1ZRange.Min, v1.P1ZRange.Max))):Lerp(v22, 0.5).Position
    local clone = p14:Clone()

    v18 = clone

    local Descendants = clone:GetDescendants()

    local function v23(p19) -- line: 308
        -- upvalues: GameQueryUtil (copy)
        return GameQueryUtil:setQueryIgnored(p19, true)
    end

    for v24, v25 in Descendants do
        local _ = v24 - 1

        GameQueryUtil:setQueryIgnored(v25, true)
    end

    clone.Parent = Workspace
    default2(p17 - v21, InOutQuad, function(p20) -- line: 315
        -- upvalues: v18 (ref), p15 (copy), p16 (copy), Position (copy)
        local v27 = p16()

        if v27 ~= nil then
            v27 = v27.Position
        end

        if not v27 then
            return nil
        end

        local v28 = p15:Lerp(Position, p20):Lerp(Position:Lerp(v27, p20), p20)
        local v29 = v18

        v29:PivotTo(CFrame.new(v28) * CFrame.Angles(0, 6.283185307179586 * p20, 0))
    end, v21, 1):Wait()
    v18:Destroy()

    return true
end)
KnitClient.CreateController(self.new())

return nil
