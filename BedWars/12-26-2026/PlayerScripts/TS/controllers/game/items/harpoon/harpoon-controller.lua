-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, ExpireList, AudioManager = out.AudioCategory, out.AnimationUtil, out.ExpireList, out.AudioManager
local TimedProgressBar = out.TimedProgressBar
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, UserInputService, Workspace = services.Players, services.RunService, services.UserInputService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local HarpoonBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").HarpoonBalance
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local PlayerEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "player-entity").PlayerEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local SharedSyncEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-sync-events").SharedSyncEvents
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 38
        return "HarpoonController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 44
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 48
    -- upvalues: ExpireList (copy), Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "HarpoonController"
    p1.uiMaid = Maid.new()
    p1.visualCooldowns = ExpireList.new(1)
    p1.isPreloaded = false
    p1.isAnchored = false
end

function self.KnitStart(p2) -- line: 56
    -- upvalues: RuntimeLib (copy), Flamework (copy), AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), TimedProgressBar (copy), KnitClient (copy), src (copy), Players (copy), UserInputService (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), HarpoonBalance (copy), CooldownId (copy), PlayerEntity (copy), BedwarsKit (copy), getItemMeta (copy), ItemType (copy), default (copy), SharedSyncEvents (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    KnitClient.Controllers.KitController:watchKit(function(_, p4) -- line: 58
        -- upvalues: p2 (copy), KnitClient (copy), AnimationType (copy), BedwarsKit (copy), GameSound (copy)
        if p4 == BedwarsKit.HARPOON and not p2.isPreloaded then
            KnitClient.Controllers.PreloadController:runPreload({
                sounds = {
                    GameSound.HARPOON_HIT_ENEMY,
                    GameSound.HARPOON_HIT_PART,
                    GameSound.HARPOON_LEAP,
                    GameSound.HARPOON_THROW
                },
                animations = {
                    AnimationType.HARPOON_ATTACK_START,
                    AnimationType.HARPOON_HANG,
                    AnimationType.HARPOON_HANG_IDLE,
                    AnimationType.HARPOON_RETURN,
                    AnimationType.HARPOON_STTACK
                }
            })
            p2.isPreloaded = true
        end
    end)
    SharedSyncEvents.ProjectileExpired:connect(function(p5) -- line: 69
        -- upvalues: p2 (copy)
        if p5.projectileType == "harpoon_projectile" then
            p2:returnHarpoon(p5.player, p5.projectileModel)
        end
    end)
    ClientSyncEvents.ProjectileLaunched:connect(function(p6) -- line: 74
        -- upvalues: p2 (copy), Flamework (copy), Players (copy), ClientSyncEvents (copy), CooldownId (copy), getItemMeta (copy), ItemType (copy)
        if p6:isLocalShooter() and p6.projectileType == "harpoon_projectile" then
            local cooldown = ClientSyncEvents.AbilityCooldownModifierCheck:fire(getItemMeta(ItemType.HARPOON).projectileSource.fireDelaySec).cooldown

            Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown(CooldownId.HARPOON, cooldown)
        end

        if p6.projectileType == "harpoon_projectile" and p6.shooter then
            local PlayerFromCharacter = Players:GetPlayerFromCharacter(p6.shooter)

            if not PlayerFromCharacter then
                return nil
            end

            p2:hideHandItem(PlayerFromCharacter)
        end
    end)
    default.Client:Get("TridentAttached"):Connect(function(p7) -- line: 87
        -- upvalues: p2 (copy), Flamework (copy), AnimationUtil (copy), TimedProgressBar (copy), src (copy), Players (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), HarpoonBalance (copy)
        p2.isAnchored = p7.attached

        if p7.attached then
            p2.uiMaid:DoCleaning()

            local v3 = HarpoonBalance.MAX_ANCHOR_TIME - 0.4
            local anchorTime = p7.anchorTime

            if anchorTime ~= 0 and anchorTime == anchorTime and anchorTime then
                v3 = p7.anchorTime - 0.4
            end

            p2.uiMaid = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createElement(TimedProgressBar, {
                Size = UDim2.fromScale(1, 0.05),
                EndTime = Workspace:GetServerTimeNow() + v3,
                ProgressBarConfig = {
                    GradientRotation = 0,
                    BarGradient = ColorSequence.new(Color3.fromRGB(28, 112, 255), Color3.fromRGB(51, 148, 255))
                }
            }))

            local animationTrack = p2.animationTrack

            if animationTrack ~= nil then
                animationTrack:Stop()
            end

            local animationTrack2 = p2.animationTrack

            if animationTrack2 ~= nil then
                animationTrack2:Destroy()
            end

            p2.animationTrack = AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.HARPOON_HANG_IDLE))
        else
            p2.uiMaid:DoCleaning()

            local animationTrack = p2.animationTrack

            if animationTrack ~= nil then
                animationTrack:Stop()
            end

            local animationTrack2 = p2.animationTrack

            if animationTrack2 ~= nil then
                animationTrack2:Destroy()
            end
        end
    end)
    ClientSyncEvents.ProjectileLaunched:connect(function(p8) -- line: 125
        -- upvalues: p2 (copy), RuntimeLib (copy), AudioCategory (copy), AudioManager (copy), PlayerEntity (copy), GameSound (copy)
        if p8:isCancelled() or p8.projectileType ~= "harpoon_projectile" or not RuntimeLib.instanceof(p8.shooter, PlayerEntity) then
            return nil
        end

        local v4 = p8.shooter:getPlayer()

        if v4 ~= nil then
            v4 = v4.Character
        end

        if not v4 then
            return nil
        end

        local Position = v4:GetPivot().Position

        if not Position then
            return nil
        end

        local HARPOON_THROW = GameSound.HARPOON_THROW
        local v5 = p2:getKitSkinData(v4)
        local v6 = if v5 == nil then v5 else v5.throwSound

        if v6 ~= "" and v6 then
            HARPOON_THROW = v5.throwSound
        end

        AudioManager:playAudio(HARPOON_THROW, {
            position = Position,
            category = AudioCategory.GAMEPLAY
        })
    end)
    ClientSyncEvents.ProjectileHit:connect(function(p9) -- line: 158
        -- upvalues: p2 (copy), RuntimeLib (copy), AudioCategory (copy), AudioManager (copy), PlayerEntity (copy), GameSound (copy)
        if p9:isCancelled() or p9.projectileType ~= "harpoon_projectile" or not RuntimeLib.instanceof(p9.shooter, PlayerEntity) then
            return nil
        end

        local v7 = p9.shooter:getPlayer()

        if v7 ~= nil then
            v7 = v7.Character
        end

        if not v7 then
            return nil
        end

        local hitCFramePosition = p9.hitData.hitCFrame.Position

        if not hitCFramePosition then
            return nil
        end

        local HARPOON_HIT_PART = GameSound.HARPOON_HIT_PART
        local v8 = p2:getKitSkinData(v7)
        local v9 = if v8 == nil then v8 else v8.hitPartSound

        if v9 ~= "" and v9 then
            HARPOON_HIT_PART = v8.hitPartSound
        end

        AudioManager:playAudio(HARPOON_HIT_PART, {
            position = hitCFramePosition,
            category = AudioCategory.GAMEPLAY
        })
    end)
    ClientSyncEvents.ProjectileHit:connect(function(p10) -- line: 191
        -- upvalues: p2 (copy), RuntimeLib (copy), AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), PlayerEntity (copy), GameSound (copy)
        if p10:isCancelled() then
            return nil
        end

        if p10.projectileType ~= "harpoon_projectile" or not RuntimeLib.instanceof(p10.shooter, PlayerEntity) then
            return
        end

        if p2.visualCooldowns:has(p10.projectileRefId) then
            return nil
        end

        p2.visualCooldowns:add(p10.projectileRefId)

        local clone = p10.projectileModel:Clone()

        clone.Parent = Workspace
        clone.PrimaryPart.Anchored = true

        local v10 = p10.shooter:getPlayer()

        task.delay(0.55, function() -- line: 204
            -- upvalues: clone (copy), v10 (copy), p2 (copy)
            clone:Destroy()
            p2:showHandItem(v10)
        end)

        if p10.hitEntity then
            local v11 = p10.hitEntity:getInstance()
            local v12 = AnimationUtil:playAnimation(v11, GameAnimationUtil:getAssetId(AnimationType.R15_ANIM_EMOTE_SLEEP))
            local HARPOON_HIT_ENEMY = GameSound.HARPOON_HIT_ENEMY
            local v13 = p2:getKitSkinData(v10.Character)
            local v14 = if v13 == nil then v13 else v13.hitEnemySound

            if v14 ~= "" and v14 then
                HARPOON_HIT_ENEMY = v13.hitEnemySound
            end

            local PrimaryPart = v11.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = PrimaryPart.Position
            end

            local t4 = {
                position = PrimaryPart
            }

            t4.category = AudioCategory.GAMEPLAY
            AudioManager:playAudio(HARPOON_HIT_ENEMY, t4)
            task.delay(0.4, function() -- line: 232
                -- upvalues: v10 (copy), v12 (copy), AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
                AnimationUtil:playAnimation(v10, GameAnimationUtil:getAssetId(AnimationType.HARPOON_STTACK))

                if v12 ~= nil then
                    v12:Stop()
                end

                if v12 ~= nil then
                    v12:Destroy()
                end
            end)
        end
    end)
    UserInputService.JumpRequest:Connect(function() -- line: 247
        -- upvalues: p2 (copy), Players (copy), default (copy)
        if not p2.isAnchored then
            return nil
        end

        p2.isAnchored = false

        if default.Client:Get("TridentUnanchor"):CallServer() then
            local Character = Players.LocalPlayer.Character

            if Character then
                Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
            end
        end
    end)
    default.Client:Get("HarpoonTeleport"):Connect(function(p11) -- line: 260
        -- upvalues: p2 (copy), AudioCategory (copy), AudioManager (copy), GameSound (copy)
        local Character = p11.shooter.Character
        local HARPOON_LEAP = GameSound.HARPOON_LEAP
        local v15 = p2:getKitSkinData(Character)
        local v16 = if v15 == nil then v15 else v15.leapSound

        if v16 ~= "" and v16 then
            HARPOON_LEAP = v15.leapSound
        end

        if not Character then
            return
        end

        local t5 = {
            parent = if Character == nil then Character else Character.PrimaryPart
        }

        t5.category = AudioCategory.EFFECTS
        AudioManager:playAudio(HARPOON_LEAP, t5)
    end)
end

function self.returnHarpoon(p12, p13, p14) -- line: 286
    -- upvalues: AnimationUtil (copy), Maid (copy), make (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), ItemType (copy)
    local v17 = Maid.new()
    local clone = p14:Clone()

    if not p14.PrimaryPart then
        return nil
    end

    local v18 = EntityUtil:getEntity(p13)

    if not v18 then
        return nil
    end

    clone:PivotTo(p14.PrimaryPart.CFrame)

    local Descendants = clone:GetDescendants()

    local function v19(p15) -- line: 299
        if p15:IsA("BodyForce") then
            p15:Destroy()
        end
    end

    for v20, v21 in Descendants do
        local _ = v20 - 1

        if v21:IsA("BodyForce") then
            v21:Destroy()
        end
    end

    local v22 = false
    local v23 = v18:getHandItemInstanceFromCharacter()

    if (if v23 == nil then v23 else v23.Name) ~= ItemType.HARPOON then
        return nil
    end

    clone.Parent = v23
    make("BodyForce", {
        Name = "AntiGravity",
        Force = Vector3.new(0, clone.PrimaryPart.AssemblyMass * Workspace.Gravity, 0),
        Parent = clone.PrimaryPart
    })
    clone.PrimaryPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)

    local n1 = 0
    local n2 = 0

    v17:GiveTask(RunService.Heartbeat:Connect(function(p16) -- line: 325
        -- upvalues: p12 (copy), p13 (copy), v17 (copy), clone (copy), v18 (copy), v22 (ref), v23 (copy), n1 (ref), n2 (ref), AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
        if v18:getHandItemInstanceFromCharacter() == v23 and v23 and v23.Parent == p13.Character and not (n1 > 0.75) then
            if not (n1 > 0.6) or v22 then
                clone.PrimaryPart.Anchored = false

                local v25 = v23:FindFirstChild("Handle").Position - clone.PrimaryPart.Position
                local Magnitude = v25.Magnitude
                local v26 = n2 + Magnitude
                local v27 = p16 / 0.75 * v26
                local v28 = clone.PrimaryPart.Position + v25.Unit * v27

                n2 += v27
                clone:PivotTo(CFrame.new(v28) * CFrame.Angles(0, n1 * 3.141592653589793, n1 * 6 * 3.141592653589793))
                n1 += p16

                return
            end

            v22 = true
            AnimationUtil:playAnimation(p13, GameAnimationUtil:getAssetId(AnimationType.HARPOON_RETURN))
            p12:showHandItem(p13)
        end

        clone:Destroy()
        v17:DoCleaning()

        return nil
    end))
end

function self.hideHandItem(_, p18) -- line: 369
    -- upvalues: EntityUtil (copy), ItemType (copy)
    local v29 = EntityUtil:getEntity(p18)

    if not v29 then
        return nil
    end

    local v30 = v29:getHandItemInstanceFromCharacter()

    if (if v30 == nil then v30 else v30.Name) ~= ItemType.HARPOON then
        return nil
    end

    local Descendants = v30:GetDescendants()

    local function v31(p19) -- line: 383
        if p19:IsA("Part") or p19:IsA("MeshPart") then
            p19.Transparency = 1
        end
    end

    for v32, v33 in Descendants do
        local _ = v32 - 1

        if v33:IsA("Part") or v33:IsA("MeshPart") then
            v33.Transparency = 1
        end
    end
end

function self.showHandItem(_, p21) -- line: 392
    -- upvalues: EntityUtil (copy), ItemType (copy)
    local v34 = EntityUtil:getEntity(p21)

    if not v34 then
        return nil
    end

    local v35 = v34:getHandItemInstanceFromCharacter()

    if (if v35 == nil then v35 else v35.Name) ~= ItemType.HARPOON then
        return nil
    end

    local Descendants = v35:GetDescendants()

    local function v36(p22) -- line: 406
        if p22:IsA("Part") or p22:IsA("MeshPart") then
            p22.Transparency = 0
        end
    end

    for v37, v38 in Descendants do
        local _ = v37 - 1

        if v38:IsA("Part") or v38:IsA("MeshPart") then
            v38.Transparency = 0
        end
    end
end

function self.getKitSkinData(_, p24) -- line: 415
    -- upvalues: KnitClient (copy), BedwarsKitSkinMeta (copy)
    if not p24 then
        return nil
    end

    local v40 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(p24)]

    if v40.triton then
        return v40.triton
    end
end

KnitClient.CreateController(self.new())

return nil
