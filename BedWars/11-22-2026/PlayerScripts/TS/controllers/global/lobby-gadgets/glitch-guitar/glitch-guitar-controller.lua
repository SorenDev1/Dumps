-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, CollectionTagAdded, GameQueryUtil, MobileButton = out.AudioCategory, out.CollectionTagAdded, out.GameQueryUtil, out.MobileButton
local AudioManager = out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Debris, Players, ReplicatedStorage = services.CollectionService, services.Debris, services.Players, services.ReplicatedStorage
local RunService, TweenService, UserInputService, Workspace = services.RunService, services.TweenService, services.UserInputService, services.Workspace
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local BedwarsUI = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "bedwars-ui").BedwarsUI
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local GlitchItemBalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "glitch-item-balance").GlitchItemBalanceFile
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 41
        return "GlitchGuitarController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 47
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 51
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "GlitchGuitarController"
    p1.maid = Maid.new()
    p1.playingMaid = Maid.new()
    p1.lastClickTime = -1
    p1.playing = false
    p1.lastUseTime = -1
end

function self.KnitStart(p2) -- line: 60
    -- upvalues: RuntimeLib (copy), default (copy), AudioCategory (copy), CollectionTagAdded (copy), GameQueryUtil (copy), AudioManager (copy), KnitClient (copy), Maid (copy), make (copy), CollectionService (copy), Debris (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), Workspace (copy), HandKnitController (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsKitSkin (copy), ItemType (copy), default2 (copy), GameSound (copy), PlaceUtil (copy)
    HandKnitController.KnitStart(p2)
    default2.Client:WaitFor("GuitarDamage"):andThen(function(p3) -- line: 63
        -- upvalues: RuntimeLib (copy), default (copy), AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), Maid (copy), make (copy), Debris (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), ItemType (copy), GameSound (copy)
        p3:Connect(function(p4) -- line: 64
            -- upvalues: RuntimeLib (copy), default (copy), AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), Maid (copy), make (copy), Debris (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), ItemType (copy), GameSound (copy)
            local PrimaryPart = p4.targetEntity.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = PrimaryPart:FindFirstChild("RootRigAttachment")
            end

            local v3 = p4.sourceEntity:FindFirstChild(ItemType.GLITCH_GUITAR)

            if v3 ~= nil then
                v3 = v3:FindFirstChild("Handle")

                if v3 ~= nil then
                    v3 = v3:FindFirstChild("HealBeamAttachment")
                end
            end

            if not (PrimaryPart and v3) then
                return
            end

            local v4 = p4.sourceEntity == Players.LocalPlayer.Character

            if v4 then
                GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.GUITAR_HEAL)
            end

            local GUITAR_HEAL_1_ROCKSTAR = GameSound.GUITAR_HEAL_1_ROCKSTAR
            local AudioManager2, t4, Position

            if GUITAR_HEAL_1_ROCKSTAR ~= "" and GUITAR_HEAL_1_ROCKSTAR then
                AudioManager2 = AudioManager
                t4 = {}

                if not v4 then
                    Position = p4.sourceEntity:GetPrimaryPartCFrame().Position
                end

                t4.position = Position
                t4.volumeMultiplier = v4 and 1 or 1.4
                t4.category = AudioCategory.COSMETICS
                AudioManager2:playAudio(GUITAR_HEAL_1_ROCKSTAR, t4)
            end

            local v5 = make("Part", {
                Size = Vector3.new(1, 1, 1),
                Transparency = 1,
                Anchored = true,
                CanCollide = false,
                CFrame = p4.sourceEntity:GetPrimaryPartCFrame(),
                Parent = Workspace.CurrentCamera
            })

            GameQueryUtil:setQueryIgnored(v5, true)

            local v6 = ReplicatedStorage:WaitForChild("Assets", 10)

            if v6 ~= nil then
                v6 = v6:WaitForChild("Effects", 3)

                if v6 ~= nil then
                    v6 = v6:WaitForChild("GuitarDamage", 3)
                end
            end

            if not (if v6 == nil then v6 else v6:IsA("ParticleEmitter")) then
                default.Warn("[GlitchGuitarController] GuitarDamage emitter was not available.")
                v5:Destroy()

                return nil
            end

            local clone = v6:Clone()

            clone.Parent = v5

            local v7 = Maid.new()

            v7:GiveTask(function() -- line: 123
                -- upvalues: v5 (copy), clone (copy), RuntimeLib (copy)
                clone.Enabled = false
                RuntimeLib.Promise.delay(3):andThen(function() -- line: 126
                    -- upvalues: v5 (copy)
                    v5:Destroy()
                end)
            end)

            local v8 = tick()

            v7:GiveTask(RunService.Heartbeat:Connect(function(_) -- line: 133
                -- upvalues: PrimaryPart (ref), v3 (ref), v5 (copy), v7 (copy), v8 (copy)
                local v10 = math.min(1, (tick() - v8) / 0.8)

                v5.CFrame = v3.WorldCFrame:Lerp(PrimaryPart.WorldCFrame, v10)

                if v10 == 1 then
                    v7:DoCleaning()
                end
            end))

            local v12 = make("Beam", {
                TextureSpeed = 10,
                Width0 = 0,
                Width1 = 0,
                FaceCamera = true,
                Attachment0 = v3,
                Attachment1 = PrimaryPart,
                Color = clone.Color,
                Parent = Workspace.CurrentCamera
            })

            TweenService:Create(v12, TweenInfo.new(0.2), {
                Width0 = 0.35,
                Width1 = 0.35
            }):Play()
            RuntimeLib.Promise.defer(function() -- line: 156
                -- upvalues: v12 (copy), Debris (copy), TweenService (copy)
                task.wait(0.2)
                TweenService:Create(v12, TweenInfo.new(0.4), {
                    Width0 = 0,
                    Width1 = 0
                }):Play()
                Debris:AddItem(v12, 1)
            end)
        end)
    end)
    CollectionTagAdded("GlitchGuitarPlaying", function(p6) -- line: 168
        -- upvalues: RuntimeLib (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), Maid (copy), CollectionService (copy), Players (copy), TweenService (copy), BedwarsKitSkin (copy), GameSound (copy), PlaceUtil (copy)
        local v13 = Maid.new()
        local v14 = p6 == Players.LocalPlayer.Character
        local GUITAR_LOOP_ROCKSTAR = GameSound.GUITAR_LOOP_ROCKSTAR

        if KnitClient.Controllers.KitSkinController:getKitSkin(p6) == BedwarsKitSkin.MELODY_ROCKSTAR then
            GUITAR_LOOP_ROCKSTAR = GameSound.GUITAR_LOOP_ROCKSTAR
        end

        if PlaceUtil.isLobbyServer() and Players.LocalPlayer:GetAttribute("GlitchGuitarPlayingNearSpawn") and not v14 then
            return nil
        end

        local t5 = {}

        if v14 then
            t5.position = nil
            t5.parent = nil
        else
            t5.position = p6:GetPrimaryPartCFrame().Position
            t5.parent = p6.PrimaryPart
        end

        t5.volumeMultiplier = v14 and 1 or 1.4
        t5.category = AudioCategory.COSMETICS

        local v15 = AudioManager:playAudioPlayer(GUITAR_LOOP_ROCKSTAR, t5)

        if v15 then
            v15.TimePosition = tick() % v15.TimeLength
            v15.Looping = true
            v13:GiveTask(function() -- line: 193
                -- upvalues: v15 (copy), RuntimeLib (copy), TweenService (copy)
                TweenService:Create(v15, TweenInfo.new(0.4), {
                    Volume = 0
                }):Play()
                RuntimeLib.Promise.delay(0.4):andThen(function() -- line: 198
                    -- upvalues: v15 (copy)
                    v15:Stop()
                end)
            end)
        end

        v13:GiveTask(CollectionService:GetInstanceRemovedSignal("GlitchGuitarPlaying"):Connect(function(p7) -- line: 204
            -- upvalues: p6 (copy), v13 (copy)
            if p7 == p6 then
                v13:DoCleaning()
            end
        end))
    end)
end

function self.isRelevantItem(_, p9) -- line: 211
    -- upvalues: ItemType (copy)
    return p9.itemType == ItemType.GLITCH_GUITAR
end

function self.onEnable(p10, _) -- line: 214
    -- upvalues: RuntimeLib (copy), Flamework (copy), default (copy), MobileButton (copy), src (copy), Players (copy), UserInputService (copy), BedwarsUI (copy), BedwarsImageId (copy), self (copy)
    local function v16() -- line: 215
        -- upvalues: p10 (copy), RuntimeLib (copy), self (copy)
        if not p10.playing then
            p10:startPlaying()
        end

        local v17 = tick()

        p10.lastClickTime = v17

        local v18 = RuntimeLib.Promise.delay(self.CLICK_PLAY_TIME):andThen(function() -- line: 222
            -- upvalues: v17 (copy), p10 (copy)
            if p10.lastClickTime == v17 then
                p10:stopPlaying()
            end
        end)

        p10.playingMaid:GiveTask(function() -- line: 228
            -- upvalues: v18 (copy)
            v18:cancel()
        end)

        if tick() - p10.lastUseTime > self.COOLDOWN then
            p10:useAbility()
        end
    end

    local v20 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "glitch-guitar-click",
        boundFunction = function(_, p13, _) -- boundFunction | line: 239
            -- upvalues: v16 (copy)
            if p13 ~= Enum.UserInputState.Begin then
                return nil
            end

            v16()
        end
    })

    p10.maid:GiveTask(v20)

    if UserInputService.TouchEnabled then
        p10:setupYield(function() -- line: 248
            -- upvalues: v16 (copy), default (copy), MobileButton (copy), src (copy), Players (copy), BedwarsUI (copy), BedwarsImageId (copy)
            local v21 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

            if v21 then
                local v22 = src.mount(src.createElement("ScreenGui", {
                    ResetOnSpawn = false
                }, {
                    src.createElement(MobileButton, {
                        Image = BedwarsImageId.GUITAR_MOBILE,
                        Position = BedwarsUI:getActionMobileButtonPosition(),
                        OnClick = function() -- OnClick | line: 262
                            -- upvalues: v16 (copy)
                            v16()
                        end
                    })
                }), v21)

                return function() -- line: 267
                    -- upvalues: v22 (copy), src (copy)
                    src.unmount(v22)
                end
            end

            default.Warn("[GlitchGuitarController] PlayerGui was not available after 5 seconds.")

            return function() -- line: 252
                return nil
            end
        end)
    end
end

function self.onDisable(p15) -- line: 273
    p15:stopPlaying()
    p15.maid:DoCleaning()
end

function self.startPlaying(p16) -- line: 277
    -- upvalues: Players (copy), AnimationType (copy), GameAnimationUtil (copy)
    p16.playing = true

    local v23 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.GUITAR_PLAY, {
        looped = true
    })

    if v23 then
        p16.playingMaid:GiveTask(function() -- line: 283
            -- upvalues: v23 (copy)
            v23:Stop()
        end)
    end
end

function self.stopPlaying(p17) -- line: 288
    -- upvalues: default2 (copy)
    p17.playing = false
    p17.playingMaid:DoCleaning()
    task.spawn(function() -- line: 291
        -- upvalues: default2 (copy)
        default2.Client:Get("StopPlayingGlitchGuitar"):SendToServer()
    end)
end

function self.useAbility(p18) -- line: 295
    -- upvalues: Players (copy), GlitchItemBalanceFile (copy), EntityUtil (copy), default2 (copy)
    p18.lastUseTime = tick()

    if Players.LocalPlayer.Character then
        local Position = Players.LocalPlayer.Character:GetPrimaryPartCFrame().Position
        local v24 = EntityUtil:getEntity(Players.LocalPlayer)
        local v25 = EntityUtil:getAliveEntityInstances()

        local function v26(p19) -- line: 301
            -- upvalues: Players (copy)
            return p19 ~= Players.LocalPlayer.Character
        end

        local t7 = {}
        local n1 = 0

        for v27, v28 in v25 do
            local _ = v27 - 1

            if v28 ~= Players.LocalPlayer.Character == true then
                n1 += 1
                t7[n1] = v28
            end
        end

        local function v29(p20) -- line: 314
            -- upvalues: EntityUtil (copy)
            return EntityUtil:getEntity(p20)
        end

        local t8 = {}
        local n2 = 0

        for v30, v31 in t7 do
            local _ = v30 - 1
            local v32 = EntityUtil:getEntity(v31)

            if v32 ~= nil then
                n2 += 1
                t8[n2] = v32
            end
        end

        local t9 = {}
        local n3 = 0

        for v33, v34 in t8 do
            local _ = v33 - 1

            if (v34:getInstance().PrimaryPart and (v34:getInstance():GetPrimaryPartCFrame().Position - Position).Magnitude <= GlitchItemBalanceFile.GUITAR_RANGE) == true then
                n3 += 1
                t9[n3] = v34
            end
        end

        local t10 = {}
        local n4 = 0

        for v35, v36 in t9 do
            local _ = v35 - 1

            if (if v24 == nil then v24 else v24:canAttack(v36)) == true then
                n4 += 1
                t10[n4] = v36
            end
        end

        local function v37(p21) -- line: 358
            return p21:isAlive()
        end

        local t11 = {}
        local n5 = 0

        for v38, v39 in t10 do
            local _ = v38 - 1

            if v39:isAlive() == true then
                n5 += 1
                t11[n5] = v39
            end
        end

        local function v40(p22, p23) -- line: 371
            return p22:getHealth() > p23:getHealth()
        end

        table.sort(t11, v40)

        local t12 = {}
        local v41 = false
        local n6 = 0

        while true do
            if v41 then
                n6 += 1
            else
                v41 = true
            end

            if n6 < 3 and n6 < #t11 then
                table.insert(t12, (t11[n6 + 1]:getInstance()))
                continue
            end

            break
        end

        default2.Client:Get("PlayGlitchGuitar"):SendToServer({
            targets = t12
        })
    end
end

self.CLICK_PLAY_TIME = 3
self.COOLDOWN = 2
KnitClient.CreateController(self.new())

return nil
