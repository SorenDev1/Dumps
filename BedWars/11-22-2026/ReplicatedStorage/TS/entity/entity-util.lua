-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local GameQueryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").GameQueryUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, Workspace = services.CollectionService, services.Players, services.Workspace
local getPlayerTeamId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "team-util").getPlayerTeamId
local InventoryEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "inventory-entity").InventoryEntity
local PlayerEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "player-entity").PlayerEntity
local Entity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity").Entity
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.ReceivesDamageAsPlayer = "ReceivesDamageAsPlayer"
t1.ReceivesDamageAsPlayer = "ReceivesDamageAsPlayer"
self.DealsDamageAsPlayer = "DealsDamageAsPlayer"
t1.DealsDamageAsPlayer = "DealsDamageAsPlayer"
self.DiesAsPlayer = "DiesAsPlayer"
t1.DiesAsPlayer = "DiesAsPlayer"
self.KillsAsPlayer = "KillsAsPlayer"
t1.KillsAsPlayer = "KillsAsPlayer"
self.ReceivesHealingAsPlayer = "ReceivesHealingAsPlayer"
t1.ReceivesHealingAsPlayer = "ReceivesHealingAsPlayer"

local t4 = {}
local self2 = setmetatable({}, {
    __index = t4
})

self2.PartialPlayerValue = "PartialPlayerValue"
t4.PartialPlayerValue = "PartialPlayerValue"
self2.FullPlayerValue = "FullPlayerValue"
t4.FullPlayerValue = "FullPlayerValue"

local self3 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 45
        return "EntityUtil"
    end
})

self3.__index = self3

function self3.new(...) -- line: 50
    -- upvalues: self3 (copy)
    local self = setmetatable({}, self3)

    return self:constructor(...) or self
end

function self3.constructor(_) -- line: 54
end

function self3.getEntity(p2, p3) -- line: 56
    -- upvalues: CollectionService (copy), Players (copy), Workspace (copy), InventoryEntity (copy), PlayerEntity (copy), Entity (copy)
    if not p3 then
        return nil
    end

    local v6 = p2.entities[p3]

    if v6 then
        return v6
    end

    if p3.Parent == Workspace and p3:IsA("Model") then
        local v7 = Players:FindFirstChild(p3.Name)

        if if v7 == nil then v7 else v7:IsA("Player") then
            local v8 = PlayerEntity.new(v7, p3)

            p2.entities[p3] = v8
            p3.Destroying:Once(function() -- line: 80
                -- upvalues: p2 (copy), p3 (copy), v8 (copy)
                v8:cleanup()
                p2.entities[p3] = nil
            end)

            return v8
        end
    end

    if not (p3:IsA("Player") and p3.Character) then
        if CollectionService:HasTag(p3, "inventory-entity") then
            local v9 = InventoryEntity.new(p3)

            p2.entities[p3] = v9
            p3.Destroying:Once(function() -- line: 117
                -- upvalues: p2 (copy), p3 (copy), v9 (copy)
                v9:cleanup()
                p2.entities[p3] = nil
            end)

            return v9
        end

        if CollectionService:HasTag(p3, "entity") then
            local v10 = Entity.new(p3)

            p2.entities[p3] = v10
            p3.Destroying:Once(function() -- line: 130
                -- upvalues: p2 (copy), p3 (copy)
                p2.entities[p3] = nil
            end)

            return v10
        end

        if p3.Parent then
            return p2:getEntity(p3.Parent)
        end

        return nil
    end

    if not p3.Character then
        return nil
    end

    if p2.entities[p3.Character] ~= nil then
        return p2.entities[p3.Character]
    end

    local v11 = PlayerEntity.new(p3, p3.Character)

    p2.entities[p3.Character] = v11
    p3.Character.Destroying:Once(function() -- line: 102
        -- upvalues: p2 (copy), p3 (copy), v11 (copy)
        v11:cleanup()
        p2.entities[p3.Character] = nil
    end)

    return v11
end

function self3.getEntities(p4) -- line: 142
    -- upvalues: v1 (copy)
    return v1.values(p4.entities)
end

function self3.getPlayerFromEntity(_, p6) -- line: 145
    -- upvalues: RuntimeLib (copy), PlayerEntity (copy)
    if RuntimeLib.instanceof(p6, PlayerEntity) then
        return p6:getPlayer()
    end

    return nil
end

function self3.getPlayerFromEntityInstance(p7, p8) -- line: 152
    -- upvalues: RuntimeLib (copy), PlayerEntity (copy)
    local v12 = p7:getEntity(p8)

    if RuntimeLib.instanceof(v12, PlayerEntity) then
        return v12:getPlayer()
    end

    return nil
end

function self3.getLocalPlayerEntity(p9) -- line: 160
    -- upvalues: Players (copy)
    return p9:getEntity(Players.LocalPlayer)
end

function self3.getAllEntityInstances(p10) -- line: 163
    -- upvalues: CollectionService (copy)
    if not p10.isWatchingEntityTag then
        p10.isWatchingEntityTag = true

        local function v13() -- line: 168
            -- upvalues: p10 (copy)
            p10.entityInstancesCache = nil

            return p10.entityInstancesCache
        end

        CollectionService:GetInstanceAddedSignal("entity"):Connect(v13)
        CollectionService:GetInstanceRemovedSignal("entity"):Connect(v13)
    end

    if not p10.entityInstancesCache then
        p10.entityInstancesCache = CollectionService:GetTagged("entity")
    end

    return p10.entityInstancesCache
end

function self3.getAliveEntityInstances(p11) -- line: 180
    -- upvalues: self3 (copy)
    local t10 = {}
    local n1 = 0

    for v14, v15 in (p11:getAllEntityInstances()) do
        local _ = v14 - 1
        local v16 = self3:getEntity(v15)

        if v16 ~= nil then
            v16 = v16:isAlive()
        end

        if v16 == true then
            n1 += 1
            t10[n1] = v15
        end
    end

    return t10
end

function self3.getAliveEnemyEntityInstances(p12, p13) -- line: 201
    local v17 = p12:getAliveEntityInstances()
    local t11 = {}
    local n2 = 0

    for v18, v19 in v17 do
        local _ = v18 - 1
        local v20 = p12:getEntity(v19)

        if not not (v20 and p13:canAttack(v20)) == true then
            n2 += 1
            t11[n2] = v19
        end
    end

    return t11
end

function self3.getAlivePlayers(_) -- line: 226
    -- upvalues: Players (copy), self3 (copy)
    local t12 = {}
    local n3 = 0

    for v21, player in (Players:GetPlayers()) do
        local _ = v21 - 1
        local v22 = self3:getEntity(player)

        if v22 ~= nil then
            v22 = v22:isAlive()
        end

        if v22 == true then
            n3 += 1
            t12[n3] = player
        end
    end

    return t12
end

function self3.getAlivePlayerEntityInstances(p15) -- line: 247
    local v23 = p15:getAlivePlayerEntities()

    local function v24(p16) -- line: 249
        return p16:getInstance()
    end

    local v25 = table.create(#v23)

    for v26, v27 in v23 do
        local _ = v26 - 1

        v25[v26] = v27:getInstance()
    end

    return v25
end

function self3.getAlivePlayerEntities(p17) -- line: 260
    -- upvalues: RuntimeLib (copy), CollectionService (copy), Players (copy), PlayerEntity (copy)
    local Players2 = Players:GetPlayers()

    local function v28(p18) -- line: 263
        -- upvalues: p17 (copy), RuntimeLib (copy), CollectionService (copy), PlayerEntity (copy)
        local Character = p18.Character

        if Character and CollectionService:HasTag(Character, "entity") then
            local v29 = p17:getEntity(Character)

            return if RuntimeLib.instanceof(v29, PlayerEntity) and v29:isAlive() then v29 else nil
        end

        return nil
    end

    local t13 = {}
    local n4 = 0

    for v30, player in Players2 do
        local v31 = v28(player, v30 - 1, Players2)

        if v31 ~= nil then
            n4 += 1
            t13[n4] = v31
        end
    end

    return t13
end

function self3.getEntityFromDescendant(p19, p20) -- line: 287
    -- upvalues: CollectionService (copy)
    if not p20 then
        return nil
    end

    if table.find(CollectionService:GetTags(p20), "entity") == nil then
        return p19:getEntityFromDescendant(p20.Parent)
    end

    return p19:getEntity(p20)
end

function self3.getEntityInstanceFromDescendant(p21, p22) -- line: 296
    local v32 = p21:getEntityFromDescendant(p22)

    if v32 then
        return v32:getInstance()
    end

    return nil
end

function self3.getEntitiesNearPosition(p23, p24, p25, p26, p27) -- line: 303
    -- upvalues: BlockEngine (copy), GameQueryUtil (copy), self3 (copy)
    local v33 = p26
    local v34 = p27

    if p26 == nil then
        v33 = true
    end

    if p27 == nil then
        v34 = true
    end

    local v35 = p23:getAllEntityInstances()

    local function v36(p28) -- line: 311
        -- upvalues: v33 (ref), v34 (ref), p24 (copy), p25 (copy), BlockEngine (copy), GameQueryUtil (copy), self3 (copy)
        if not p28.PrimaryPart or (p28.PrimaryPart.Position - p24).Magnitude > p25 then
            return false
        end

        local v37 = self3:getEntity(p28)

        if v37 ~= nil then
            v37 = v37:isAlive()
        end

        if not v37 then
            return false
        end

        if not (v33 and v34) then
            local v38 = RaycastParams.new()

            v38.CollisionGroup = "Players"

            local v39 = GameQueryUtil:raycast(p24, p28.PrimaryPart.Position - p24, v38)

            if if v39 == nil then v39 else v39.Instance then
                local v40 = not v33

                v40 = v40 and BlockEngine:getBlockInstanceFromChild(if v39 == nil then v39 else v39.Instance)

                local v42, v43

                if v40 then
                    v43 = true
                else
                    v42 = not v34

                    if v42 then
                        v42 = if v39 ~= nil then v39.Instance else v39
                    end

                    v43 = false
                end

                if v43 or v42 then
                    return false
                end
            end
        end

        return true
    end

    local t14 = {}
    local n5 = 0

    for v44, v45 in v35 do
        if v36(v45, v44 - 1, v35) == true then
            n5 += 1
            t14[n5] = v45
        end
    end

    return t14
end

function self3.getLagCompensationHitboxes(_, p30) -- line: 381
    -- upvalues: Workspace (copy)
    local v46 = "hitbox-" .. p30.Name
    local CurrentCamera = Workspace.CurrentCamera

    if CurrentCamera ~= nil then
        CurrentCamera = CurrentCamera:GetChildren()
    end

    if CurrentCamera == nil then
        CurrentCamera = {}
    end

    local t15 = {}
    local n6 = 0

    for v47, v48 in CurrentCamera do
        local _ = v47 - 1

        if v48.Name == v46 == true then
            n6 += 1
            t15[n6] = v48
        end
    end

    return t15
end

function self3.disableHitbox(p31, p32, p33) -- line: 407
    -- upvalues: GameQueryUtil (copy)
    local v49 = p31:getLagCompensationHitboxes(p32)

    if #v49 > 1 then
        warn("Cannot disable hitbox of entity instance that is not uniquely identifiable by name: " .. p32.Name)

        return false
    end

    GameQueryUtil:setQueryIgnored(p32, true)
    p32:SetAttribute("IgnoreProjectileCollision", true)

    local v50 = if if p33 == nil then p33 else p33.recursive then p32:GetDescendants() else p32:GetChildren()

    for _, v51 in v50 do
        GameQueryUtil:setQueryIgnored(v51, true)
        v51:SetAttribute("IgnoreProjectileCollision", true)
    end

    local v52 = v49[1]

    if v52 then
        GameQueryUtil:setQueryIgnored(v52, true)
        v52:SetAttribute("IgnoreProjectileCollision", true)
    end

    return true
end

function self3.enableHitbox(p34, p35, p36) -- line: 432
    -- upvalues: GameQueryUtil (copy), CollectionService (copy)
    local v53 = p34:getLagCompensationHitboxes(p35)

    if #v53 > 1 then
        warn("Cannot enable hitbox of entity instance that is not uniquely identifiable by name: " .. p35.Name)

        return false
    end

    GameQueryUtil:setQueryIgnored(p35, false)
    p35:SetAttribute("IgnoreProjectileCollision", false)
    CollectionService:RemoveTag(p35, "ProjectilesIgnored")

    local v54 = if if p36 == nil then p36 else p36.recursive then p35:GetDescendants() else p35:GetChildren()

    for _, v55 in v54 do
        GameQueryUtil:setQueryIgnored(v55, false)
        v55:SetAttribute("IgnoreProjectileCollision", false)
        CollectionService:RemoveTag(v55, "ProjectilesIgnored")
    end

    local v56 = v53[1]

    if v56 then
        GameQueryUtil:setQueryIgnored(v56, false)
        v56:SetAttribute("IgnoreProjectileCollision", false)
        CollectionService:RemoveTag(v56, "ProjectilesIgnored")
    end

    return true
end

function self3.getEntityTeamId(_, p38) -- line: 460
    -- upvalues: RuntimeLib (copy), getPlayerTeamId (copy), PlayerEntity (copy)
    if RuntimeLib.instanceof(p38, PlayerEntity) then
        return getPlayerTeamId(p38:getPlayer())
    end

    local v57 = p38:getInstance()

    if v57 then
        return v57:GetAttribute("Team")
    end

    return nil
end

function self3.isEntityOnSameTeamAsPlayer(p39, p40, p41) -- line: 471
    -- upvalues: getPlayerTeamId (copy)
    if p41 then
        return p39:getEntityTeamId(p40) == getPlayerTeamId(p41)
    end

    return false
end

function self3.entityIsAPlayer(_, p43) -- line: 479
    -- upvalues: RuntimeLib (copy), PlayerEntity (copy)
    return RuntimeLib.instanceof(p43, PlayerEntity)
end

function self3.entityInstanceIsAPlayer(p44, p45) -- line: 482
    -- upvalues: RuntimeLib (copy), PlayerEntity (copy)
    return RuntimeLib.instanceof(p44:getEntity(p45), PlayerEntity)
end

function self3.getAttributeFromPlayerOrNonPlayerEntity(_, p47, p48) -- line: 485
    -- upvalues: RuntimeLib (copy), PlayerEntity (copy)
    if RuntimeLib.instanceof(p47, PlayerEntity) then
        return p47:getPlayer():GetAttribute(p48)
    end

    if p47:getInstance() then
        return p47:getInstance():GetAttribute(p48)
    end

    return nil
end

function self3.entityHasAsPlayerAttributeOrIsPlayer(_, p50, p51) -- line: 493
    if p50:isPlayer() then
        return true
    end

    return p50:getInstance():GetAttribute(p51)
end

function self3.entityHasAsPlayerAttributesOrIsPlayer(_, p53, p54) -- line: 499
    if p53:isPlayer() then
        return true
    end

    for _, v58 in p54 do
        local Attribute = p53:getInstance():GetAttribute(v58)

        if Attribute == 0 or Attribute ~= Attribute or Attribute == "" or not Attribute then
            return false
        end
    end

    return true
end

function self3.getEntityAsPlayerAttributeTier(_, p56, p57) -- line: 511
    -- upvalues: self2 (copy)
    if p56:isPlayer() then
        return self2.FullPlayerValue
    end

    return p56:getInstance():GetAttribute(p57 .. "Tier")
end

function self3.setEntityWithAsPlayerAttributes(_, p59, p60) -- line: 517
    -- upvalues: RuntimeLib (copy), Entity (copy)
    local v59 = if RuntimeLib.instanceof(p59, Entity) then p59:getInstance() else p59

    if not v59 then
        return nil
    end

    for _, v60 in p60 do
        v59:SetAttribute(v60.attributeType, true)
        v59:SetAttribute(v60.attributeType .. "Tier", v60.tier)
    end
end

function self3.entityReceivesDamageAsPlayer(p61, p62) -- line: 532
    -- upvalues: self (copy)
    return p61:getEntityAsPlayerAttributeTier(p62, self.ReceivesDamageAsPlayer) ~= nil
end

function self3.getEntityReceivesDamageAsPlayerTier(p63, p64) -- line: 535
    -- upvalues: self (copy)
    return p63:getEntityAsPlayerAttributeTier(p64, self.ReceivesDamageAsPlayer)
end

function self3.entityDealsDamageAsPlayer(p65, p66) -- line: 538
    -- upvalues: self (copy)
    return p65:getEntityAsPlayerAttributeTier(p66, self.DealsDamageAsPlayer) ~= nil
end

function self3.getEntityDealsDamageAsPlayerTier(p67, p68) -- line: 541
    -- upvalues: self (copy)
    return p67:getEntityAsPlayerAttributeTier(p68, self.DealsDamageAsPlayer)
end

function self3.entityDiesAsPlayer(p69, p70) -- line: 544
    -- upvalues: self (copy)
    return p69:getEntityAsPlayerAttributeTier(p70, self.DiesAsPlayer) ~= nil
end

function self3.getEntityDiesAsPlayerTier(p71, p72) -- line: 547
    -- upvalues: self (copy)
    return p71:getEntityAsPlayerAttributeTier(p72, self.DiesAsPlayer)
end

function self3.entityKillsAsPlayer(p73, p74) -- line: 550
    -- upvalues: self (copy)
    return p73:getEntityAsPlayerAttributeTier(p74, self.KillsAsPlayer) ~= nil
end

function self3.getEntityKillsAsPlayerTier(p75, p76) -- line: 553
    -- upvalues: self (copy)
    return p75:getEntityAsPlayerAttributeTier(p76, self.KillsAsPlayer)
end

function self3.entityReceivesHealingAsPlayer(p77, p78) -- line: 556
    -- upvalues: self (copy)
    return p77:getEntityAsPlayerAttributeTier(p78, self.ReceivesHealingAsPlayer) ~= nil
end

function self3.getEntityReceivesHealingAsPlayerTier(p79, p80) -- line: 559
    -- upvalues: self (copy)
    return p79:getEntityAsPlayerAttributeTier(p80, self.ReceivesHealingAsPlayer)
end

function self3.getAllPlayersWithAnyBodyPartsTouchingObject(_, p82) -- line: 562
    -- upvalues: Players (copy), Workspace (copy), self3 (copy)
    local v61 = self3:getAlivePlayers()
    local t16 = {}

    local function v62(p83) -- line: 565
        -- upvalues: t16 (copy)
        local Character = p83.Character

        if Character == nil then
            return nil
        end

        local Children = Character:GetChildren()

        local function v63(p84) -- line: 571
            return p84:IsA("MeshPart")
        end

        local t17 = {}
        local n7 = 0

        for v64, v65 in Children do
            local _ = v64 - 1

            if v65:IsA("MeshPart") == true then
                n7 += 1
                t17[n7] = v65
            end
        end

        for v66, v67 in t17 do
            local _ = v66 - 1

            table.insert(t16, v67)
        end
    end

    for v68, v69 in v61 do
        v62(v69, v68 - 1, v61)
    end

    local v70 = OverlapParams.new()

    v70.FilterDescendantsInstances = t16
    v70.FilterType = Enum.RaycastFilterType.Include

    local PartsInPart = Workspace:GetPartsInPart(p82, v70)
    local t18 = {}

    for v71, v72 in PartsInPart do
        local _ = v71 - 1
        local PlayerFromCharacter = Players:GetPlayerFromCharacter((v72:FindFirstAncestorOfClass("Model")))

        if PlayerFromCharacter and t18[PlayerFromCharacter] == nil then
            t18[PlayerFromCharacter] = true
        end
    end

    return t18
end

function self3.canPlayerSeeEntity(_, p86, p87) -- line: 617
    -- upvalues: GameQueryUtil (copy), CollectionService (copy)
    local Character = p86.Character

    if not Character or not p87 then
        return false
    end

    local Humanoid = Character:FindFirstChildWhichIsA("Humanoid")

    if Humanoid ~= nil then
        Humanoid = Humanoid:FindFirstChild("BodyHeightScale")
    end

    if Humanoid ~= nil then
        Humanoid = Humanoid.Value
    end

    if Humanoid == nil then
        Humanoid = 1
    end

    local v73 = 5 * Humanoid

    local function getBottomPosition(p88) -- line: 639
        if not p88.PrimaryPart then
            return nil
        end

        local Humanoid = p88:FindFirstChildWhichIsA("Humanoid")
        local v74 = if Humanoid then Humanoid.HipHeight else 0

        return p88.PrimaryPart.Position + Vector3.new(0, -1 * (v74 + p88.PrimaryPart.Size.Y / 2), 0)
    end

    local v76

    if Character.PrimaryPart then
        local Humanoid = Character:FindFirstChildWhichIsA("Humanoid")
        local v77 = if Humanoid then Humanoid.HipHeight else 0

        v76 = Character.PrimaryPart.Position + Vector3.new(0, -1 * (v77 + Character.PrimaryPart.Size.Y / 2), 0)
    end

    local v79 = p87:getInstance()
    local v80

    if v79.PrimaryPart then
        local Humanoid = v79:FindFirstChildWhichIsA("Humanoid")
        local v81 = if Humanoid then Humanoid.HipHeight else 0

        v80 = v79.PrimaryPart.Position + Vector3.new(0, -1 * (v81 + v79.PrimaryPart.Size.Y / 2), 0)
    end

    if not (v76 and v80) then
        return false
    end

    local v83 = v76 + Vector3.new(0, v73, 0)
    local v84 = v80 + Vector3.new(0, v73, 0)

    local function isRayBlocked(p89, p90, p91) -- line: 661
        -- upvalues: GameQueryUtil (copy)
        local v85 = RaycastParams.new()

        v85.FilterDescendantsInstances = p91
        v85.FilterType = Enum.RaycastFilterType.Blacklist

        return GameQueryUtil:raycast(p89, p90 - p89, v85) ~= nil
    end

    local function isLineSegmentBlocked(p92, p93, p94) -- line: 672
        -- upvalues: GameQueryUtil (copy)
        local v86 = RaycastParams.new()

        v86.FilterDescendantsInstances = p94
        v86.FilterType = Enum.RaycastFilterType.Blacklist

        local v87 = GameQueryUtil:raycast(p92, p93 - p92, v86) ~= nil

        if not v87 then
            local v88 = RaycastParams.new()

            v88.FilterDescendantsInstances = p94
            v88.FilterType = Enum.RaycastFilterType.Blacklist
            v87 = GameQueryUtil:raycast(p93, p92 - p93, v88) ~= nil
        end

        return v87
    end

    local t19 = {
        Character,
        p87:getInstance()
    }
    local v89 = #t19
    local DontBlockSwordRaycast = CollectionService:GetTagged("DontBlockSwordRaycast")

    table.move(DontBlockSwordRaycast, 1, #DontBlockSwordRaycast, v89 + 1, t19)

    local v90 = RaycastParams.new()

    v90.FilterDescendantsInstances = t19
    v90.FilterType = Enum.RaycastFilterType.Blacklist

    local v91 = GameQueryUtil:raycast(v76, v80 - v76, v90) ~= nil

    if not v91 then
        local v92 = RaycastParams.new()

        v92.FilterDescendantsInstances = t19
        v92.FilterType = Enum.RaycastFilterType.Blacklist
        v91 = GameQueryUtil:raycast(v80, v76 - v80, v92) ~= nil
    end

    local v93 = not v91

    if v93 then
        return v93
    end

    local v94 = RaycastParams.new()

    v94.FilterDescendantsInstances = t19
    v94.FilterType = Enum.RaycastFilterType.Blacklist

    local v95 = GameQueryUtil:raycast(v83, v84 - v83, v94) ~= nil

    if not v95 then
        local v96 = RaycastParams.new()

        v96.FilterDescendantsInstances = t19
        v96.FilterType = Enum.RaycastFilterType.Blacklist
        v95 = GameQueryUtil:raycast(v84, v83 - v84, v96) ~= nil
    end

    local v97 = not v95

    if v97 then
        return v97
    end

    local v98 = (v76 + v83) / 2
    local v99 = (v80 + v84) / 2
    local v100 = RaycastParams.new()

    v100.FilterDescendantsInstances = t19
    v100.FilterType = Enum.RaycastFilterType.Blacklist

    local v101 = GameQueryUtil:raycast(v98, v99 - v98, v100) ~= nil

    if not v101 then
        local v102 = RaycastParams.new()

        v102.FilterDescendantsInstances = t19
        v102.FilterType = Enum.RaycastFilterType.Blacklist
        v101 = GameQueryUtil:raycast(v99, v98 - v99, v102) ~= nil
    end

    return not v101
end

self3.entities = {}
self3.isWatchingEntityTag = false

return {
    EntityAsPlayerAttributeType = self,
    EntityAsPlayerAttributeTier = self2,
    EntityUtil = self3
}
