-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager, WatchCollectionTag = out.AudioCategory, out.AudioManager, out.WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, Workspace = services.Players, services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local MonsterType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "monster", "monster-type").MonsterType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "ChickenController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 36
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ChickenController"
end

function self.KnitStart(p2) -- line: 40
    -- upvalues: AudioCategory (copy), AudioManager (copy), WatchCollectionTag (copy), KnitClient (copy), KnitClient2 (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsKitSkinMeta (copy), ItemType (copy), MonsterType (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.ProjectileLaunched:connect(function(p3) -- line: 42
        -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsKitSkinMeta (copy), GameSound (copy)
        local projectile = p3.projectile

        if p3.projectileType ~= "deploy_chicken" then
            return nil
        end

        local v3 = projectile:WaitForChild("AnimationController", 3)

        if v3 ~= nil then
            v3 = v3:WaitForChild("Animator", 3)
        end

        if not v3 then
            return nil
        end

        v3:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.CHICKEN_FLAP)):Play()

        local taliyah = BedwarsKitSkinMeta[KnitClient.Controllers.KitController:getKitSkin(Players.LocalPlayer)].taliyah
        local CHICKEN_DEPLOY = GameSound.CHICKEN_DEPLOY
        local entity

        if taliyah ~= nil then
            entity = taliyah.entity

            if entity ~= nil then
                entity = entity.sounds

                if entity ~= nil then
                    entity = entity.deploy
                end
            end
        else
            entity = taliyah
        end

        if entity ~= "" and entity then
            CHICKEN_DEPLOY = taliyah.entity.sounds.deploy
        end

        AudioManager:createAudioPlayer(CHICKEN_DEPLOY, {
            looping = true,
            play = true,
            category = AudioCategory.EFFECTS,
            parent = p3.projectile.PrimaryPart
        })
    end)
    KnitClient.Controllers.CombatController:onEntityDeath(function(p4) -- line: 83
        -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), Players (copy), BedwarsKitSkinMeta (copy), MonsterType (copy), GameSound (copy)
        if p4.entityInstance:GetAttribute("MonsterType") ~= MonsterType.CHICKEN then
            return nil
        end

        local CHICKEN_DEATH = GameSound.CHICKEN_DEATH
        local PlacedByUserId = p4.entityInstance:GetAttribute("PlacedByUserId")
        local taliyah, entity
        local v5 = CHICKEN_DEATH

        if PlacedByUserId == 0 then
        elseif PlacedByUserId == PlacedByUserId and PlacedByUserId then
            local PlayerByUserId = Players:GetPlayerByUserId(PlacedByUserId)

            if PlayerByUserId then
                taliyah = BedwarsKitSkinMeta[KnitClient.Controllers.KitController:getKitSkin(PlayerByUserId)].taliyah

                if taliyah ~= nil then
                    entity = taliyah.entity

                    if entity ~= nil then
                        entity = entity.sounds

                        if entity ~= nil then
                            entity = entity.death
                        end
                    end
                else
                    entity = taliyah
                end

                if entity == "" then
                elseif entity then
                    v5 = taliyah.entity.sounds.death
                end
            end
        end

        AudioManager:playAudio(v5, {
            position = p4.cframe.Position,
            category = AudioCategory.EFFECTS
        })
    end)
    KnitClient.Controllers.CombatController:onEntityDeath(function(p5) -- line: 114
        -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), Players (copy), Workspace (copy), BedwarsKitSkinMeta (copy), GameSound (copy)
        if p5.entityInstance.Name ~= "EggEntity" then
            return nil
        end

        local cframePosition = p5.cframe.Position

        if p5.fromEntity and Players:GetPlayerFromCharacter(p5.fromEntity) == Players.LocalPlayer then
            cframePosition = nil
        end

        local CHICKEN_EGG_CRACK = GameSound.CHICKEN_EGG_CRACK
        local ReadyTime = p5.entityInstance:GetAttribute("ReadyTime")

        if ReadyTime ~= 0 and ReadyTime == ReadyTime then
            ReadyTime = ReadyTime and ReadyTime < Workspace:GetServerTimeNow()
        end

        if ReadyTime ~= 0 and ReadyTime == ReadyTime and ReadyTime then
            CHICKEN_EGG_CRACK = GameSound.CHICKEN_DEATH
        end

        local PlacedByUserId = p5.entityInstance:GetAttribute("PlacedByUserId")
        local taliyah, entity, v7

        if PlacedByUserId == 0 then
            v7 = CHICKEN_EGG_CRACK
        elseif PlacedByUserId == PlacedByUserId and PlacedByUserId then
            local PlayerByUserId = Players:GetPlayerByUserId(PlacedByUserId)

            if PlayerByUserId then
                taliyah = BedwarsKitSkinMeta[KnitClient.Controllers.KitController:getKitSkin(PlayerByUserId)].taliyah

                if taliyah ~= nil then
                    entity = taliyah.entity

                    if entity ~= nil then
                        entity = entity.sounds

                        if entity ~= nil then
                            entity = entity.eggCrack
                        end
                    end
                else
                    entity = taliyah
                end

                if entity ~= "" and entity then
                    CHICKEN_EGG_CRACK = taliyah.entity.sounds.eggCrack
                end

                local ReadyTime = p5.entityInstance:GetAttribute("ReadyTime")

                if ReadyTime ~= 0 and ReadyTime == ReadyTime then
                    ReadyTime = ReadyTime and ReadyTime < Workspace:GetServerTimeNow()
                end

                v7 = CHICKEN_EGG_CRACK

                local entity2

                if ReadyTime == 0 then
                elseif ReadyTime == ReadyTime and ReadyTime then
                    if taliyah ~= nil then
                        entity2 = taliyah.entity

                        if entity2 ~= nil then
                            entity2 = entity2.sounds

                            if entity2 ~= nil then
                                entity2 = entity2.death
                            end
                        end
                    else
                        entity2 = taliyah
                    end

                    if entity2 == "" then
                    elseif entity2 then
                        v7 = taliyah.entity.sounds.death
                    end
                end
            else
                v7 = CHICKEN_EGG_CRACK
            end
        else
            v7 = CHICKEN_EGG_CRACK
        end

        AudioManager:playAudio(v7, {
            position = cframePosition,
            category = AudioCategory.EFFECTS
        })
        p5.noKillSound = true
    end)
    WatchCollectionTag("Monster", function(p6) -- line: 181
        -- upvalues: p2 (copy), KnitClient (copy), KnitClient2 (copy), Players (copy), BedwarsKitSkinMeta (copy), MonsterType (copy), GameSound (copy)
        if p6:GetAttribute("MonsterType") ~= MonsterType.CHICKEN then
            return
        end

        task.defer(function() -- line: 183
            -- upvalues: p6 (copy), p2 (copy)
            return p2:followHelmetAnimation(p6)
        end)

        local v9 = {
            GameSound.CHICKEN_WALK_1,
            GameSound.CHICKEN_WALK_2,
            GameSound.CHICKEN_WALK_3,
            GameSound.CHICKEN_WALK_4
        }
        local PlacedByUserId = p6:GetAttribute("PlacedByUserId")

        if PlacedByUserId ~= 0 and PlacedByUserId == PlacedByUserId and PlacedByUserId then
            local PlayerByUserId = Players:GetPlayerByUserId(PlacedByUserId)

            if PlayerByUserId then
                local taliyah = BedwarsKitSkinMeta[KnitClient.Controllers.KitController:getKitSkin(PlayerByUserId)].taliyah
                local entity

                if taliyah ~= nil then
                    entity = taliyah.entity

                    if entity ~= nil then
                        entity = entity.sounds

                        if entity ~= nil then
                            entity = entity.walk
                        end
                    end
                else
                    entity = taliyah
                end

                if entity then
                    v9 = taliyah.entity.sounds.walk
                end
            end
        end

        task.spawn(function() -- line: 208
            -- upvalues: p6 (copy), v9 (ref), KnitClient2 (copy)
            KnitClient2.Controllers.FootstepsController:hookCharacter(nil, p6, {
                walk = v9,
                run = v9
            })
        end)
    end)
    WatchCollectionTag("HarvestableCrop", function(p7) -- line: 216
        -- upvalues: AudioManager (copy), ItemType (copy), GameSound (copy)
        if p7.Name ~= ItemType.CHICKEN_EGG_BLOCK then
            return nil
        end

        local Position = p7.Position

        if not Position then
            return nil
        end

        AudioManager:playAudio(GameSound.CHICKEN_EGG_CRACK, {
            position = Position
        })
    end)
end

function self.followHelmetAnimation(_, p9) -- line: 229
    -- upvalues: RunService (copy), Workspace (copy)
    local Children = p9:GetChildren()

    local function v11(p10) -- line: 231
        return p10:GetAttribute("TaliyahHelmetBoneName") ~= nil
    end

    local v12

    for v13, v14 in Children do
        local _ = v13 - 1

        if v14:GetAttribute("TaliyahHelmetBoneName") ~= nil == true then
            v12 = v14
            break
        end

        v12 = nil
    end

    local v15 = os.clock() + 5

    while v12 == nil and p9.Parent ~= nil and os.clock() < v15 do
        task.wait()

        local Children = p9:GetChildren()

        local function v16(p11) -- line: 248
            return p11:GetAttribute("TaliyahHelmetBoneName") ~= nil
        end

        v12 = nil

        for v17, v18 in Children do
            local _ = v17 - 1

            if v18:GetAttribute("TaliyahHelmetBoneName") ~= nil == true then
                v12 = v18
                break
            end

            v12 = nil
        end
    end

    if not (if v12 == nil then v12 else v12:IsA("Accessory")) then
        return nil
    end

    local TaliyahHelmetBoneName = v12:GetAttribute("TaliyahHelmetBoneName")
    local TaliyahHelmetBoneOffset = v12:GetAttribute("TaliyahHelmetBoneOffset")
    local v19 = if type(TaliyahHelmetBoneName) == "string" then p9:FindFirstChild(TaliyahHelmetBoneName, true) else nil
    local v20 = typeof(TaliyahHelmetBoneOffset) ~= "CFrame"

    if not v20 then
        v20 = not (if v19 == nil then v19 else v19:IsA("Bone"))
    end

    if v20 then
        return nil
    end

    local Handle = v12:FindFirstChild("Handle")
    local v21 = if Handle == nil then Handle else Handle:FindFirstChild("HatAttachment")
    local v22 = not (if Handle == nil then Handle else Handle:IsA("BasePart"))

    if not v22 then
        v22 = not (if v21 == nil then v21 else v21:IsA("Attachment"))
    end

    if v22 then
        return nil
    end

    Handle.Anchored = false

    local clone = Handle:Clone()

    for _, descendant in v12:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.LocalTransparencyModifier = 1
        end
    end

    for _, descendant in clone:GetDescendants() do
        if descendant:IsA("JointInstance") or descendant:IsA("Constraint") then
            descendant:Destroy()
        end
    end

    clone.Anchored = true
    clone.CanCollide = false
    clone.CanQuery = false
    clone.CanTouch = false
    clone.LocalTransparencyModifier = 0
    clone.Parent = Workspace

    local v23 = v19.TransformedWorldCFrame * TaliyahHelmetBoneOffset
    local v24 = v19.TransformedWorldCFrame * v21.CFrame:Inverse()

    clone.CFrame = CFrame.new(v23.Position) * v24.Rotation

    local connection

    local function v25() -- line: 333
        -- upvalues: clone (copy), connection (ref)
        local connection2 = connection

        if connection2 ~= nil then
            connection2:Disconnect()
        end

        if clone.Parent ~= nil then
            clone:Destroy()
        end
    end

    connection = RunService.RenderStepped:Connect(function() -- line: 342
        -- upvalues: TaliyahHelmetBoneOffset (copy), v21 (copy), clone (copy), connection (ref), v19 (copy)
        if clone.Parent == nil or v19.Parent == nil then
            local connection2 = connection

            if connection2 ~= nil then
                connection2:Disconnect()
            end

            if clone.Parent ~= nil then
                clone:Destroy()
            end

            return nil
        end

        local v26 = v19.TransformedWorldCFrame * TaliyahHelmetBoneOffset
        local v27 = v19.TransformedWorldCFrame * v21.CFrame:Inverse()

        clone.CFrame = CFrame.new(v26.Position) * v27.Rotation
    end)
    p9.Destroying:Once(v25)
end

KnitClient.CreateController(self.new())

return nil
