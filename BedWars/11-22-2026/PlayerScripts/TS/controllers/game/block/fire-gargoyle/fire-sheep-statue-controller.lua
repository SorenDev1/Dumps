-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, DeviceUtil, RandomUtil, AudioManager = out.AnimationUtil, out.DeviceUtil, out.RandomUtil, out.AudioManager
local WatchCollectionTag = out.WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local OutBack = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").OutBack
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, RunService, TweenService = services.CollectionService, services.Players, services.RunService, services.TweenService
local Workspace = services.Workspace
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local StarCollectorNotification = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "games", "bedwars", "kit", "kits", "star-collector", "ui", "star-collector-notification").StarCollectorNotification
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "blocks", "fire-sheep-meta")
local FIRE_SHEEP_BASE_STATS, FireSheepLevel, FireSheepLevelColor, MaxedFireSheep = v2.FIRE_SHEEP_BASE_STATS, v2.FireSheepLevel, v2.FireSheepLevelColor, v2.MaxedFireSheep
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local TeamController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "team", "team-controller").TeamController
local FireSheepHpBar = RuntimeLib.import(script, script.Parent, "ui", "fire-sheep-hp-bar").FireSheepHpBar
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local t1 = {
    GameSound.FIRE_SHEEP_ROTATE_1,
    GameSound.FIRE_SHEEP_ROTATE_2,
    GameSound.FIRE_SHEEP_ROTATE_3
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 49
        return "FireSheepStatueController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 55
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 59
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "FireSheepStatueController"
    p1.statueTargetMap = {}
    p1.statueRotationMaidMap = {}
    p1.statueAttackMaidMap = {}
    p1.fireSheepStatMap = {}
    p1.statueEffectMap = {}
end

function self.KnitStart(p2) -- line: 68
    -- upvalues: AudioManager (copy), WatchCollectionTag (copy), KnitClient (copy), Maid (copy), CollectionService (copy), Players (copy), KnitController (copy), AnimationType (copy), FIRE_SHEEP_BASE_STATS (copy), FireSheepLevel (copy), ItemType (copy), default3 (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.FIRE_SHEEP_STATUE, {
        animations = {
            AnimationType.FIRE_SHEEP_ATTACK,
            AnimationType.FIRE_SHEEP_CHARGE,
            AnimationType.FIRE_SHEEP_SPAWN
        },
        sounds = {
            GameSound.FIRE_SHEEP_BREAK,
            GameSound.FIRE_SHEEP_FLAMETHROWER_CHARGE,
            GameSound.FIRE_SHEEP_FLAMETHROWER_LOOP,
            GameSound.FIRE_SHEEP_ROTATE_1,
            GameSound.FIRE_SHEEP_ROTATE_2,
            GameSound.FIRE_SHEEP_ROTATE_3,
            GameSound.FIRE_SHEEP_SPAWN,
            GameSound.FIRE_SHEEP_TARGET,
            GameSound.FIRE_SHEEP_UPGRADE
        }
    })
    WatchCollectionTag("FireSheepStatue", function(p3) -- line: 74
        -- upvalues: p2 (copy), Maid (copy), FIRE_SHEEP_BASE_STATS (copy)
        local v5 = Maid.new()

        p2.statueRotationMaidMap[p3] = v5
        p2:spawnStatueEffect(p3)
        p2:recolorTeamIndicator(p3)
        p2.fireSheepStatMap[p3] = FIRE_SHEEP_BASE_STATS
        p2:initializeHayPrompt(p3)
        p2:initializeTargetIndicator(p3)
        p2:createHpBar(p3)
        p2:updateParticleTransparency()
    end)
    default3.Client:OnEvent("ChangeFireSheepTarget", function(p4) -- line: 89
        -- upvalues: p2 (copy)
        p2.statueTargetMap[p4.statue] = p4.target
        p2:updateParticleTransparency()
        p2:cleanUpAttack(p4.statue)
        p2:cleanUpRotation(p4.statue)
        p2:rotateStatue(p4.statue)
    end)
    default3.Client:OnEvent("ActivateFireSheepFlamethrower", function(p5) -- line: 99
        -- upvalues: p2 (copy)
        p2:cleanUpAttack(p5.statue)
        p2:createFlamethrowerEffect(p5.statue, p5.target)
        p2:updateParticleTransparency()
    end)
    default3.Client:OnEvent("FireSheepUpgraded", function(p6) -- line: 105
        -- upvalues: p2 (copy), Players (copy), FireSheepLevel (copy)
        p2.fireSheepStatMap[p6.statue] = p6.upgradeStats

        if p6.upgrader == Players.LocalPlayer then
            p2:sendLevelNotification(p6.deltaStats, p6.level)
        end

        if p6.level == FireSheepLevel.MAX then
            p2:enableMaxFireSheepEffect(p6.statue)
        end
    end)
    CollectionService:GetInstanceRemovedSignal("FireSheepStatue"):Connect(function(p7) -- line: 117
        -- upvalues: p2 (copy), AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.FIRE_SHEEP_BREAK, {
            position = p7.Position
        })
        p2:cleanUpAttack(p7)
        p2:cleanUpRotation(p7)
        p2:removeHpBar()
        p2.fireSheepStatMap[p7] = nil
    end)
    KnitClient.Controllers.CameraPerspectiveController.PerspectiveChanged:Connect(function(_) -- line: 127
        -- upvalues: p2 (copy)
        p2:updateParticleTransparency()
    end)
end

function self.updateParticleTransparency(p9) -- line: 131
    -- upvalues: KnitClient (copy), Players (copy)
    local v6 = if KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0 then NumberSequence.new(0.9, 1) else NumberSequence.new(0, 1)

    for _, v7 in p9:getAllFireSheepStatues() do
        if p9.statueTargetMap[v7] == Players.LocalPlayer.Character then
            local v8 = p9.statueEffectMap[v7]

            if v8 then
                for _, v9 in v8 do
                    v9.Transparency = v6
                end
            end
        end
    end
end

function self.createHpBar(p10, p11) -- line: 145
    -- upvalues: src2 (copy), FIRE_SHEEP_BASE_STATS (copy), FireSheepHpBar (copy)
    p11:SetAttribute("NoHealthbar", true)

    local blockHealth = FIRE_SHEEP_BASE_STATS.blockHealth

    p10.hpBarTree = src2.mount(src2.createElement(FireSheepHpBar, {
        statue = p11,
        currentHp = blockHealth,
        maxHp = blockHealth
    }), p11)
end

function self.removeHpBar(p12) -- line: 155
    -- upvalues: src2 (copy)
    if p12.hpBarTree then
        src2.unmount(p12.hpBarTree)
    end
end

function self.sendLevelNotification(_, p14, p15) -- line: 160
    -- upvalues: Flamework (copy), v1 (copy), src2 (copy), StarCollectorNotification (copy), BLOCK_SIZE (copy), FireSheepLevel (copy)
    for _, v10 in v1.entries(p14) do
        local v11 = v10[1]
        local v12 = v10[2]

        if v12 ~= 0 and v12 ~= false then
            local v13 = Color3.fromRGB(240, 145, 56)
            local v14 = Color3.fromRGB(242, 105, 13)

            if p15 == FireSheepLevel.MAX then
                v13 = Color3.fromRGB(181, 89, 237)
                v14 = Color3.fromRGB(140, 23, 237)
            end

            local v15

            if v11 == "attackDuration" then
                v15 = "+" .. tostring(v12) .. "s Attack Duration"
            elseif v11 == "blastResistance" then
                v15 = "Blast Resistance"
            elseif v11 == "blockHealth" then
                v15 = "+" .. tostring(v12) .. " Sheep Health"
            elseif v11 == "damagePerSecond" then
                v15 = "+" .. tostring(v12) .. " Attack Damage"
            elseif v11 == "enterSearchRadius" then
                v15 = "+" .. tostring(v12 / BLOCK_SIZE) .. " Blocks Attack Range"
            end

            if v15 ~= "" and v15 then
                local v17 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src2.createElement(StarCollectorNotification, {
                    text = v15,
                    textColor3 = v13,
                    textStrokeColor3 = v14
                }))

                task.delay(3, function() -- line: 202
                    -- upvalues: v17 (copy)
                    v17:DoCleaning()
                end)
                task.wait(0.3)
            end
        end
    end
end

function self.enableMaxFireSheepEffect(_, p17) -- line: 209
    -- upvalues: TweenService (copy), MaxedFireSheep (copy)
    local Children = p17.Rotating.Pedestal.SpawnEffectAttachment:GetChildren()

    local function v18(p18) -- line: 212
        if p18:IsA("ParticleEmitter") then
            p18:Emit()
        end
    end

    for v19, v20 in Children do
        local _ = v19 - 1

        if v20:IsA("ParticleEmitter") then
            v20:Emit()
        end
    end

    TweenService:Create(p17.Rotating.Sheep.horns, TweenInfo.new(1), {
        Color = MaxedFireSheep.HornsColor
    }):Play()
    TweenService:Create(p17.Rotating.Sheep.legs_mesh, TweenInfo.new(1), {
        Color = MaxedFireSheep.LegsColor
    }):Play()

    local Children2 = p17.StatueBase.Levels:GetChildren()

    local function v21(p19) -- line: 229
        -- upvalues: TweenService (copy), MaxedFireSheep (copy)
        if p19:IsA("BasePart") then
            TweenService:Create(p19, TweenInfo.new(1), {
                Color = MaxedFireSheep.LevelIndicatorColor
            }):Play()
        end
    end

    for v22, v23 in Children2 do
        v21(v23, v22 - 1, Children2)
    end

    local Children3 = p17.Rotating.Sheep.wool_mesh:GetChildren()

    local function v24(p20) -- line: 240
        -- upvalues: MaxedFireSheep (copy)
        if p20:IsA("ParticleEmitter") then
            p20.Color = MaxedFireSheep.ParticleColor
        end
    end

    for v25, v26 in Children3 do
        local _ = v25 - 1

        if v26:IsA("ParticleEmitter") then
            v26.Color = MaxedFireSheep.ParticleColor
        end
    end
end

function self.rotateStatue(p21, p22) -- line: 249
    -- upvalues: AnimationUtil (copy), RandomUtil (copy), AudioManager (copy), OutBack (copy), Players (copy), RunService (copy), Workspace (copy), default2 (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), t1 (copy)
    if Workspace:GetServerTimeNow() < p22:GetAttribute("ActivationTime") or p22.Parent == nil then
        return nil
    end

    local v27 = p21.statueRotationMaidMap[p22]

    if not v27 then
        return nil
    end

    local v28 = p22:WaitForChild("Rotating", 5)

    if not v28 then
        return nil
    end

    local v29 = p21.statueTargetMap[p22]

    if v29 ~= nil then
        local v32 = v29 == Players.LocalPlayer.Character

        if v32 then
            p21:animateTargetIndicator(p22)
        end

        AudioManager:playAudio(RandomUtil.fromList(unpack(t1)), {
            position = p22.Position
        })
        AudioManager:playAudio(GameSound.FIRE_SHEEP_TARGET, {
            position = if v32 then nil else p22.Position
        })

        local Position = v29:GetPivot().Position
        local v33 = Vector3.new(Position.X, v28:GetPivot().Position.Y, Position.Z)
        local Pivot = v28:GetPivot()
        local v34 = CFrame.new(v28:GetPivot().Position, v33)
        local v35 = default2(0.4, OutBack, function(p24) -- line: 304
            -- upvalues: v28 (copy), Pivot (copy), v34 (copy)
            v28:PivotTo(Pivot:Lerp(v34, p24))
        end)

        v35:Play()
        v27:GiveTask(function() -- line: 308
            -- upvalues: v35 (copy)
            v35:Cancel()
        end)
        v27:GiveTask(function() -- line: 311
            -- upvalues: v35 (copy)
            return v35:Cancel()
        end)

        local v36 = p21:getAnimator(p22)

        if v36 then
            local v37 = AnimationUtil:playAnimation(v36, GameAnimationUtil:getAssetId(AnimationType.FIRE_SHEEP_CHARGE))

            if v37 then
                v37:AdjustSpeed(1.3)
                v27:GiveTask(v37)
            end
        end

        local v38 = AudioManager:playAudio(GameSound.FIRE_SHEEP_FLAMETHROWER_CHARGE, {
            position = p22.Position
        })

        v27:GiveTask(function() -- line: 325
            -- upvalues: v38 (copy)
            if v38 ~= nil then
                v38:Destroy()
            end
        end)
        v27:GiveTask(RunService.Heartbeat:Connect(function() -- line: 331
            -- upvalues: v28 (copy), v29 (copy)
            local Position = v29:GetPivot().Position
            local v39 = Vector3.new(Position.X, v28:GetPivot().Position.Y, Position.Z)

            v28:PivotTo((CFrame.new(v28:GetPivot().Position, v39)))
        end))
    else
        AudioManager:playAudio(RandomUtil.fromList(unpack(t1)), {
            position = p22.Position
        })

        local Pivot = v28:GetPivot()
        local v30 = Pivot * CFrame.Angles(0, math.random(0, 1.5707963267948966), 0)
        local v31 = default2(0.4, OutBack, function(p23) -- line: 282
            -- upvalues: v28 (copy), Pivot (copy), v30 (copy)
            v28:PivotTo(Pivot:Lerp(v30, p23))
        end)

        v31:Play()
        v27:GiveTask(function() -- line: 286
            -- upvalues: v31 (copy)
            v31:Cancel()
        end)
    end
end

function self.animateTargetIndicator(p25, p26) -- line: 339
    -- upvalues: TweenService (copy), FIRE_SHEEP_BASE_STATS (copy)
    local TargetIndicator = p26.Rotating.Sheep.TargetIndicator
    local v41 = p25.fireSheepStatMap[p26]

    if v41 ~= nil then
        v41 = v41.enterSearchRadius
    end

    if v41 == nil then
        v41 = FIRE_SHEEP_BASE_STATS.enterSearchRadius
    end

    TargetIndicator.MaxDistance = v41 + 3

    if TargetIndicator.Enabled then
        return nil
    end

    TargetIndicator.Enabled = true

    local v42 = TweenService:Create(TargetIndicator, TweenInfo.new(0.75, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        StudsOffset = Vector3.new(0, 2.5, 0)
    })

    v42:Play()
    v42.Completed:Connect(function() -- line: 360
        -- upvalues: TargetIndicator (copy)
        if TargetIndicator ~= nil then
            TargetIndicator.StudsOffset = Vector3.new(0, 1.5, 0)
            TargetIndicator.Enabled = false
        end
    end)
end

self.initializeTargetIndicator = RuntimeLib.async(function(_, p28) -- line: 367
    -- upvalues: default (copy), FIRE_SHEEP_BASE_STATS (copy), images (copy)
    local v44 = p28.Rotating.Sheep:WaitForChild("TargetIndicator", 3)

    if not v44 then
        default.Warn("FireSheepStatueController: \"TargetIndicator\" did not appear under " .. p28.Rotating.Sheep:GetFullName())

        return nil
    end

    v44.MaxDistance = FIRE_SHEEP_BASE_STATS.enterSearchRadius + 3
    v44.StudsOffset = Vector3.new(0, 1.5, 0)
    v44.Enabled = false

    local v45 = v44:WaitForChild("ImageLabel", 5)

    if v45 then
        v45.Image = images.kits.pyro.fire_gargoyle_target_indicator

        return
    end

    default.Warn("FireSheepStatueController: \"ImageLabel\" did not appear under " .. v44:GetFullName())

    return nil
end)
self.recolorTeamIndicator = RuntimeLib.async(function(_, p30) -- line: 383
    -- upvalues: default (copy), Players (copy), TweenService (copy), TeamController (copy)
    local v47 = p30:WaitForChild("StatueBase", 5)

    if not v47 then
        default.Warn("FireSheepStatueController: \"StatueBase\" did not appear under " .. p30:GetFullName())

        return nil
    end

    local Children = v47:GetChildren()

    local function v48(p31) -- line: 390
        return p31.Name == "Team"
    end

    local t6 = {}
    local n1 = 0

    for v49, v50 in Children do
        local _ = v49 - 1

        if v50.Name == "Team" == true then
            n1 += 1
            t6[n1] = v50
        end
    end

    if t6 == nil then
        return nil
    end

    local v51 = Color3.fromRGB(18, 196, 28)
    local v52 = Color3.fromRGB(191, 28, 28)
    local v53 = TeamController:getTeamById(p30:GetAttribute("Team"))

    if not v53 then
        return nil
    end

    local v54 = TeamController:getPlayerTeam(Players.LocalPlayer)

    if not v54 then
        return nil
    end

    if v53 ~= v54 then
        v51 = v52
    end

    for _, v55 in t6 do
        TweenService:Create(v55, TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.In), {
            Color = v51
        }):Play()
    end
end)

function self.initializeHayPrompt(p32, p33) -- line: 424
    -- upvalues: DeviceUtil (copy), KnitClient2 (copy), Players (copy), FireSheepLevel (copy), InventoryUtil (copy), ItemType (copy), default3 (copy)
    local PlacedByUserId = p33:GetAttribute("PlacedByUserId")

    if PlacedByUserId == 0 or PlacedByUserId ~= PlacedByUserId or not PlacedByUserId then
        return nil
    end

    local PlayerByUserId = Players:GetPlayerByUserId(PlacedByUserId)

    if not PlayerByUserId or Players.LocalPlayer ~= PlayerByUserId then
        return nil
    end

    local v56 = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
        ActionText = "Feed Purple Hay",
        RequiresLineOfSight = false,
        MaxActivationDistance = 6,
        Parent = p33,
        ClickablePrompt = DeviceUtil.isMobileControls()
    })

    p33:GetAttributeChangedSignal("Level"):Connect(function() -- line: 443
        -- upvalues: p32 (copy), p33 (copy), v56 (copy), FireSheepLevel (copy)
        local Level = p33:GetAttribute("Level")

        if Level == FireSheepLevel.MAX then
            v56:Destroy()
        end

        if Level ~= 0 then
            p32:upgradeFireSheepEffect(p33)
            p32:updatePodiumLevel(p33, Level + 1)
        end
    end)
    v56.Triggered:Connect(function(p34) -- line: 453
        -- upvalues: p33 (copy), FireSheepLevel (copy), InventoryUtil (copy), ItemType (copy), default3 (copy)
        if not InventoryUtil.hasEnough(p34, ItemType.PURPLE_HAY_BALE, 1) or p33:GetAttribute("Level") == FireSheepLevel.MAX then
            return nil
        end

        default3.Client:Get("RequestUpgradeFireSheep"):CallServer(p33)
    end)
end

function self.updatePodiumLevel(_, p36, p37) -- line: 463
    -- upvalues: FireSheepLevelColor (copy)
    local child

    for v57, child2 in (p36.StatueBase.Levels:GetChildren()) do
        local _ = v57 - 1

        if child2.Name == "Level" .. tostring(p37) == true then
            child = child2
            break
        end

        child = nil
    end

    if not child then
        return nil
    end

    child.Color = FireSheepLevelColor
    child.Material = Enum.Material.Neon
end

function self.upgradeFireSheepEffect(_, p39) -- line: 484
    -- upvalues: AudioManager (copy), GameSound (copy)
    AudioManager:playAudio(GameSound.FIRE_SHEEP_UPGRADE)

    local v58 = p39.Rotating.Sheep:WaitForChild("head_mesh", 5)

    if not v58 then
        return
    end

    local Children = v58:GetChildren()

    local function v59(p40) -- line: 489
        if p40:IsA("ParticleEmitter") then
            p40:Emit(5)
        end
    end

    for v60, v61 in Children do
        local _ = v60 - 1

        if v61:IsA("ParticleEmitter") then
            v61:Emit(5)
        end
    end
end

function self.spawnStatueEffect(p41, p42) -- line: 499
    -- upvalues: default (copy), AnimationUtil (copy), AudioManager (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
    local v62 = p42:WaitForChild("Rotating", 5)

    if not v62 then
        default.Warn("FireSheepStatueController: \"Rotating\" did not appear under " .. p42:GetFullName())

        return nil
    end

    local v63 = v62:WaitForChild("Sheep", 5)

    if v63 then
        local v64 = p41:getAnimator(p42)
        local t7 = {
            v63
        }
        local v65 = #t7
        local Descendants = v63:GetDescendants()

        table.move(Descendants, 1, #Descendants, v65 + 1, t7)

        if Workspace:GetServerTimeNow() < p42:GetAttribute("ActivationTime") then
            local v66 = p42.Rotating:WaitForChild("Pedestal", 5)

            if v66 ~= nil then
                v66 = v66:WaitForChild("SpawnEffectAttachment", 3)
            end

            if v66 then
                local Children = v66:GetChildren()

                local function v67(p43) -- line: 524
                    if p43:IsA("ParticleEmitter") then
                        p43:Emit()
                    end
                end

                for v68, v69 in Children do
                    local _ = v68 - 1

                    if v69:IsA("ParticleEmitter") then
                        v69:Emit()
                    end
                end
            end

            if v64 then
                AnimationUtil:playAnimation(v64, GameAnimationUtil:getAssetId(AnimationType.FIRE_SHEEP_SPAWN))
            end

            AudioManager:playAudio(GameSound.FIRE_SHEEP_SPAWN, {
                position = p42.Position
            })
        end

        return
    end

    default.Warn("FireSheepStatueController: \"Sheep\" did not appear under " .. v62:GetFullName())

    return nil
end

function self.cleanUpRotation(p44, p45) -- line: 541
    local v70 = p44.statueRotationMaidMap[p45]

    if v70 then
        v70:DoCleaning()
    end
end

function self.cleanUpAttack(p46, p47) -- line: 549
    local v71 = p46.statueAttackMaidMap[p47]

    if v71 then
        v71:DoCleaning()
        p46.statueAttackMaidMap[p47] = nil
    end
end

function self.createFlamethrowerEffect(p48, p49, p50) -- line: 560
    -- upvalues: AnimationUtil (copy), AudioManager (copy), Maid (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
    if p49.Parent == nil then
        return nil
    end

    local v72 = Maid.new()
    local v73 = p50:WaitForChild("UpperTorso", 5)

    if v73 ~= nil then
        v73 = v73:WaitForChild("BodyFrontAttachment", 3)
    end

    if not v73 then
        error("Could not find targetAttachment")
    end

    local Descendants = p49.Rotating.Sheep.nose_mesh.FlameSourceAttachment:GetDescendants()
    local v74 = p48:getAnimator(p49)

    if v74 then
        local v75 = AnimationUtil:playAnimation(v74, GameAnimationUtil:getAssetId(AnimationType.FIRE_SHEEP_ATTACK))

        if v75 then
            v72:GiveTask(function() -- line: 579
                -- upvalues: v75 (copy)
                v75:Destroy()
            end)
        end
    end

    local v76 = p50 == Players.LocalPlayer.Character
    local v77 = AudioManager:playAudio(GameSound.FLAMETHROWER_USE, {
        looped = true,
        position = if v76 then nil else p49.Position
    })

    if v77 then
        v72:GiveTask(v77)
    end

    local t9 = {}

    for v78, v79 in Descendants do
        local _ = v78 - 1

        if v79:IsA("ParticleEmitter") then
            v79.Enabled = true
            table.insert(t9, v79)
            v72:GiveTask(function() -- line: 599
                -- upvalues: v79 (copy)
                v79.Enabled = false
            end)
        end
    end

    p48.statueEffectMap[p49] = t9
    v72:GiveTask(function() -- line: 624
        -- upvalues: p48 (copy), p49 (copy)
        local v80 = p48.statueEffectMap[p49]

        if v80 ~= nil then
            table.clear(v80)
        end
    end)
    p48.statueAttackMaidMap[p49] = v72
end

function self.getAnimator(_, p52) -- line: 636
    -- upvalues: make (copy)
    local v81 = p52.Rotating.Sheep:WaitForChild("AnimationController", 5)

    return if v81 then (if v81 == nil then v81 else v81:WaitForChild("Animator", 5)) or make("Animator", {
        Parent = v81
    }) else nil
end

function self.getAllFireSheepStatues(_) -- line: 653
    -- upvalues: CollectionService (copy)
    return CollectionService:GetTagged("FireSheepStatue")
end

KnitClient.CreateController(self.new())

return nil
