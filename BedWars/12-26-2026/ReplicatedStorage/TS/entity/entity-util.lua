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

    if p3:IsA("Player") then
        local Character = p3.Character

        if not Character then
            return nil
        end

        local v9 = p2.entities[Character]

        if v9 then
            return v9
        end

        local v10 = PlayerEntity.new(p3, Character)

        p2.entities[Character] = v10
        Character.Destroying:Once(function() -- line: 101
            -- upvalues: p2 (copy), Character (copy), v10 (copy)
            v10:cleanup()
            p2.entities[Character] = nil
        end)

        return v10
    end

    if CollectionService:HasTag(p3, "inventory-entity") then
        local v11 = InventoryEntity.new(p3)

        p2.entities[p3] = v11
        p3.Destroying:Once(function() -- line: 112
            -- upvalues: p2 (copy), p3 (copy), v11 (copy)
            v11:cleanup()
            p2.entities[p3] = nil
        end)

        return v11
    end

    if CollectionService:HasTag(p3, "entity") then
        local v12 = Entity.new(p3)

        p2.entities[p3] = v12
        p3.Destroying:Once(function() -- line: 125
            -- upvalues: p2 (copy), p3 (copy)
            p2.entities[p3] = nil
        end)

        return v12
    end

    if p3.Parent then
        return p2:getEntity(p3.Parent)
    end

    return nil
end

function self3.getEntities(p4) -- line: 137
    -- upvalues: v1 (copy)
    return v1.values(p4.entities)
end

function self3.getPlayerFromEntity(_, p6) -- line: 140
    -- upvalues: RuntimeLib (copy), PlayerEntity (copy)
    if RuntimeLib.instanceof(p6, PlayerEntity) then
        return p6:getPlayer()
    end

    return nil
end

function self3.getPlayerFromEntityInstance(p7, p8) -- line: 147
    -- upvalues: RuntimeLib (copy), PlayerEntity (copy)
    local v13 = p7:getEntity(p8)

    if RuntimeLib.instanceof(v13, PlayerEntity) then
        return v13:getPlayer()
    end

    return nil
end

function self3.getLocalPlayerEntity(p9) -- line: 155
    -- upvalues: Players (copy)
    return p9:getEntity(Players.LocalPlayer)
end

function self3.getAllEntityInstances(p10) -- line: 158
    -- upvalues: CollectionService (copy)
    if not p10.isWatchingEntityTag then
        p10.isWatchingEntityTag = true

        local function v14() -- line: 163
            -- upvalues: p10 (copy)
            p10.entityInstancesCache = nil

            return p10.entityInstancesCache
        end

        CollectionService:GetInstanceAddedSignal("entity"):Connect(v14)
        CollectionService:GetInstanceRemovedSignal("entity"):Connect(v14)
    end

    if not p10.entityInstancesCache then
        p10.entityInstancesCache = CollectionService:GetTagged("entity")
    end

    return p10.entityInstancesCache
end

function self3.getAliveEntityInstances(p11) -- line: 175
    -- upvalues: self3 (copy)
    local t10 = {}
    local n1 = 0

    for v15, v16 in (p11:getAllEntityInstances()) do
        local _ = v15 - 1
        local v17 = self3:getEntity(v16)

        if v17 ~= nil then
            v17 = v17:isAlive()
        end

        if v17 == true then
            n1 += 1
            t10[n1] = v16
        end
    end

    return t10
end

function self3.getAliveEnemyEntityInstances(p12, p13) -- line: 196
    local v18 = p12:getAliveEntityInstances()
    local t11 = {}
    local n2 = 0

    for v19, v20 in v18 do
        local _ = v19 - 1
        local v21 = p12:getEntity(v20)

        if not not (v21 and p13:canAttack(v21)) == true then
            n2 += 1
            t11[n2] = v20
        end
    end

    return t11
end

function self3.getAlivePlayers(_) -- line: 221
    -- upvalues: Players (copy), self3 (copy)
    local t12 = {}
    local n3 = 0

    for v22, player in (Players:GetPlayers()) do
        local _ = v22 - 1
        local v23 = self3:getEntity(player)

        if v23 ~= nil then
            v23 = v23:isAlive()
        end

        if v23 == true then
            n3 += 1
            t12[n3] = player
        end
    end

    return t12
end

function self3.getAlivePlayerEntityInstances(p15) -- line: 242
    local v24 = p15:getAlivePlayerEntities()

    local function v25(p16) -- line: 244
        return p16:getInstance()
    end

    local v27 = table.create(#v24)

    for v28, v29 in v24 do
        local _ = v28 - 1

        v27[v28] = v29:getInstance()
    end

    return v27
end

function self3.getAlivePlayerEntities(p17) -- line: 255
    -- upvalues: RuntimeLib (copy), CollectionService (copy), Players (copy), PlayerEntity (copy)
    local Players2 = Players:GetPlayers()

    local function v30(p18) -- line: 258
        -- upvalues: p17 (copy), RuntimeLib (copy), CollectionService (copy), PlayerEntity (copy)
        local Character = p18.Character

        if Character and CollectionService:HasTag(Character, "entity") then
            local v31 = p17:getEntity(Character)

            return if RuntimeLib.instanceof(v31, PlayerEntity) and v31:isAlive() then v31 else nil
        end

        return nil
    end

    local t13 = {}
    local n4 = 0

    for v32, player in Players2 do
        local v33 = v30(player, v32 - 1, Players2)

        if v33 ~= nil then
            n4 += 1
            t13[n4] = v33
        end
    end

    return t13
end

function self3.getEntityFromDescendant(p19, p20) -- line: 282
    -- upvalues: CollectionService (copy)
    while true do
        if p20 then
            if CollectionService:HasTag(p20, "entity") then
                break
            end

            p20 = p20.Parent
            continue
        end

        return
    end

    return p19:getEntity(p20)
end

function self3.getEntityInstanceFromDescendant(p21, p22) -- line: 290
    local v35 = p21:getEntityFromDescendant(p22)

    if v35 then
        return v35:getInstance()
    end

    return nil
end

function self3.getEntitiesNearPosition(p23, p24, p25, p26, p27) -- line: 297
    -- upvalues: BlockEngine (copy), GameQueryUtil (copy), self3 (copy)
    local v36 = p26
    local v37 = p27

    if p26 == nil then
        v36 = true
    end

    if p27 == nil then
        v37 = true
    end

    local v38 = p23:getAllEntityInstances()

    local function v39(p28) -- line: 305
        -- upvalues: v36 (ref), v37 (ref), p24 (copy), p25 (copy), BlockEngine (copy), GameQueryUtil (copy), self3 (copy)
        if not p28.PrimaryPart or not ((p28.PrimaryPart.Position - p24).Magnitude <= p25) then
            return false
        end

        local v40 = self3:getEntity(p28)

        if v40 ~= nil then
            v40 = v40:isAlive()
        end

        if not v40 then
            return false
        end

        if not (v36 and v37) then
            local v41 = RaycastParams.new()

            v41.CollisionGroup = "Players"

            local v42 = GameQueryUtil:raycast(p24, p28.PrimaryPart.Position - p24, v41)

            if if v42 == nil then v42 else v42.Instance then
                local v43 = not v36

                v43 = v43 and BlockEngine:getBlockInstanceFromChild(if v42 == nil then v42 else v42.Instance)

                local v45, v46

                if v43 then
                    v46 = true
                else
                    v45 = not v37

                    if v45 then
                        v45 = if v42 ~= nil then v42.Instance else v42
                    end

                    v46 = false
                end

                if v46 or v45 then
                    return false
                end
            end
        end

        return true
    end

    local t14 = {}
    local n5 = 0

    for v47, v48 in v38 do
        if v39(v48, v47 - 1, v38) == true then
            n5 += 1
            t14[n5] = v48
        end
    end

    return t14
end

function self3.getLagCompensationHitboxes(_, p30) -- line: 375
    -- upvalues: Workspace (copy)
    local v49 = "hitbox-" .. p30.Name
    local CurrentCamera = Workspace.CurrentCamera

    if CurrentCamera ~= nil then
        CurrentCamera = CurrentCamera:GetChildren()
    end

    if CurrentCamera == nil then
        CurrentCamera = {}
    end

    local t15 = {}
    local n6 = 0

    for v50, v51 in CurrentCamera do
        local _ = v50 - 1

        if v51.Name == v49 == true then
            n6 += 1
            t15[n6] = v51
        end
    end

    return t15
end

function self3.disableHitbox(p31, p32, p33) -- line: 401
    -- upvalues: GameQueryUtil (copy)
    local v52 = p31:getLagCompensationHitboxes(p32)

    if #v52 > 1 then
        warn("Cannot disable hitbox of entity instance that is not uniquely identifiable by name: " .. p32.Name)

        return false
    end

    GameQueryUtil:setQueryIgnored(p32, true)
    p32:SetAttribute("IgnoreProjectileCollision", true)

    local v53 = if if p33 == nil then p33 else p33.recursive then p32:GetDescendants() else p32:GetChildren()

    for _, v54 in v53 do
        GameQueryUtil:setQueryIgnored(v54, true)
        v54:SetAttribute("IgnoreProjectileCollision", true)
    end

    local v55 = v52[1]

    if v55 then
        GameQueryUtil:setQueryIgnored(v55, true)
        v55:SetAttribute("IgnoreProjectileCollision", true)
    end

    return true
end

function self3.enableHitbox(p34, p35, p36) -- line: 426
    -- upvalues: GameQueryUtil (copy), CollectionService (copy)
    local v56 = p34:getLagCompensationHitboxes(p35)

    if #v56 > 1 then
        warn("Cannot enable hitbox of entity instance that is not uniquely identifiable by name: " .. p35.Name)

        return false
    end

    GameQueryUtil:setQueryIgnored(p35, false)
    p35:SetAttribute("IgnoreProjectileCollision", false)
    CollectionService:RemoveTag(p35, "ProjectilesIgnored")

    local v57 = if if p36 == nil then p36 else p36.recursive then p35:GetDescendants() else p35:GetChildren()

    for _, v58 in v57 do
        GameQueryUtil:setQueryIgnored(v58, false)
        v58:SetAttribute("IgnoreProjectileCollision", false)
        CollectionService:RemoveTag(v58, "ProjectilesIgnored")
    end

    local v59 = v56[1]

    if v59 then
        GameQueryUtil:setQueryIgnored(v59, false)
        v59:SetAttribute("IgnoreProjectileCollision", false)
        CollectionService:RemoveTag(v59, "ProjectilesIgnored")
    end

    return true
end

function self3.getEntityTeamId(_, p38) -- line: 454
    -- upvalues: RuntimeLib (copy), getPlayerTeamId (copy), PlayerEntity (copy)
    if RuntimeLib.instanceof(p38, PlayerEntity) then
        return getPlayerTeamId(p38:getPlayer())
    end

    local v60 = p38:getInstance()

    if v60 then
        return v60:GetAttribute("Team")
    end

    return nil
end

function self3.isEntityOnSameTeamAsPlayer(p39, p40, p41) -- line: 465
    -- upvalues: getPlayerTeamId (copy)
    if p41 then
        return p39:getEntityTeamId(p40) == getPlayerTeamId(p41)
    end

    return false
end

function self3.entityIsAPlayer(_, p43) -- line: 473
    -- upvalues: RuntimeLib (copy), PlayerEntity (copy)
    return RuntimeLib.instanceof(p43, PlayerEntity)
end

function self3.entityInstanceIsAPlayer(p44, p45) -- line: 476
    -- upvalues: RuntimeLib (copy), PlayerEntity (copy)
    return RuntimeLib.instanceof(p44:getEntity(p45), PlayerEntity)
end

function self3.getAttributeFromPlayerOrNonPlayerEntity(_, p47, p48) -- line: 479
    -- upvalues: RuntimeLib (copy), PlayerEntity (copy)
    if RuntimeLib.instanceof(p47, PlayerEntity) then
        return p47:getPlayer():GetAttribute(p48)
    end

    if p47:getInstance() then
        return p47:getInstance():GetAttribute(p48)
    end

    return nil
end

function self3.entityHasAsPlayerAttributeOrIsPlayer(_, p50, p51) -- line: 487
    if p50:isPlayer() then
        return true
    end

    return p50:getInstance():GetAttribute(p51)
end

function self3.entityHasAsPlayerAttributesOrIsPlayer(_, p53, p54) -- line: 493
    if p53:isPlayer() then
        return true
    end

    for _, v61 in p54 do
        local Attribute = p53:getInstance():GetAttribute(v61)

        if Attribute == 0 or Attribute ~= Attribute or Attribute == "" or not Attribute then
            return false
        end
    end

    return true
end

function self3.getEntityAsPlayerAttributeTier(_, p56, p57) -- line: 505
    -- upvalues: self2 (copy)
    if p56:isPlayer() then
        return self2.FullPlayerValue
    end

    return p56:getInstance():GetAttribute(p57 .. "Tier")
end

function self3.setEntityWithAsPlayerAttributes(_, p59, p60) -- line: 511
    -- upvalues: RuntimeLib (copy), Entity (copy)
    local v62 = if RuntimeLib.instanceof(p59, Entity) then p59:getInstance() else p59

    if not v62 then
        return nil
    end

    for _, v63 in p60 do
        v62:SetAttribute(v63.attributeType, true)
        v62:SetAttribute(v63.attributeType .. "Tier", v63.tier)
    end
end

function self3.entityReceivesDamageAsPlayer(p61, p62) -- line: 526
    -- upvalues: self (copy)
    return p61:getEntityAsPlayerAttributeTier(p62, self.ReceivesDamageAsPlayer) ~= nil
end

function self3.getEntityReceivesDamageAsPlayerTier(p63, p64) -- line: 529
    -- upvalues: self (copy)
    return p63:getEntityAsPlayerAttributeTier(p64, self.ReceivesDamageAsPlayer)
end

function self3.entityDealsDamageAsPlayer(p65, p66) -- line: 532
    -- upvalues: self (copy)
    return p65:getEntityAsPlayerAttributeTier(p66, self.DealsDamageAsPlayer) ~= nil
end

function self3.getEntityDealsDamageAsPlayerTier(p67, p68) -- line: 535
    -- upvalues: self (copy)
    return p67:getEntityAsPlayerAttributeTier(p68, self.DealsDamageAsPlayer)
end

function self3.entityDiesAsPlayer(p69, p70) -- line: 538
    -- upvalues: self (copy)
    return p69:getEntityAsPlayerAttributeTier(p70, self.DiesAsPlayer) ~= nil
end

function self3.getEntityDiesAsPlayerTier(p71, p72) -- line: 541
    -- upvalues: self (copy)
    return p71:getEntityAsPlayerAttributeTier(p72, self.DiesAsPlayer)
end

function self3.entityKillsAsPlayer(p73, p74) -- line: 544
    -- upvalues: self (copy)
    return p73:getEntityAsPlayerAttributeTier(p74, self.KillsAsPlayer) ~= nil
end

function self3.getEntityKillsAsPlayerTier(p75, p76) -- line: 547
    -- upvalues: self (copy)
    return p75:getEntityAsPlayerAttributeTier(p76, self.KillsAsPlayer)
end

function self3.entityReceivesHealingAsPlayer(p77, p78) -- line: 550
    -- upvalues: self (copy)
    return p77:getEntityAsPlayerAttributeTier(p78, self.ReceivesHealingAsPlayer) ~= nil
end

function self3.getEntityReceivesHealingAsPlayerTier(p79, p80) -- line: 553
    -- upvalues: self (copy)
    return p79:getEntityAsPlayerAttributeTier(p80, self.ReceivesHealingAsPlayer)
end

function self3.getAllPlayersWithAnyBodyPartsTouchingObject(_, p82) -- line: 556
    -- upvalues: Players (copy), Workspace (copy), self3 (copy)
    local v64 = self3:getAlivePlayers()
    local t16 = {}

    local function v65(p83) -- line: 559
        -- upvalues: t16 (copy)
        local Character = p83.Character

        if Character == nil then
            return nil
        end

        local Children = Character:GetChildren()

        local function v66(p84) -- line: 565
            return p84:IsA("MeshPart")
        end

        local t17 = {}
        local n7 = 0

        for v67, v68 in Children do
            local _ = v67 - 1

            if v68:IsA("MeshPart") == true then
                n7 += 1
                t17[n7] = v68
            end
        end

        for v69, v70 in t17 do
            local _ = v69 - 1

            table.insert(t16, v70)
        end
    end

    for v71, v72 in v64 do
        v65(v72, v71 - 1, v64)
    end

    local v73 = OverlapParams.new()

    v73.FilterDescendantsInstances = t16
    v73.FilterType = Enum.RaycastFilterType.Include

    local PartsInPart = Workspace:GetPartsInPart(p82, v73)
    local t18 = {}

    for v74, v75 in PartsInPart do
        local _ = v74 - 1
        local PlayerFromCharacter = Players:GetPlayerFromCharacter((v75:FindFirstAncestorOfClass("Model")))

        if PlayerFromCharacter and t18[PlayerFromCharacter] == nil then
            t18[PlayerFromCharacter] = true
        end
    end

    return t18
end

function self3.canPlayerSeeEntity(_, p86, p87) -- line: 611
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

    local v76 = 5 * Humanoid

    local function getBottomPosition(p88) -- line: 633
        if not p88.PrimaryPart then
            return nil
        end

        local Humanoid = p88:FindFirstChildWhichIsA("Humanoid")
        local v77 = if Humanoid then Humanoid.HipHeight else 0

        return p88.PrimaryPart.Position + Vector3.new(0, -1 * (v77 + p88.PrimaryPart.Size.Y / 2), 0)
    end

    local v79

    if Character.PrimaryPart then
        local Humanoid = Character:FindFirstChildWhichIsA("Humanoid")
        local v80 = if Humanoid then Humanoid.HipHeight else 0

        v79 = Character.PrimaryPart.Position + Vector3.new(0, -1 * (v80 + Character.PrimaryPart.Size.Y / 2), 0)
    end

    local v82 = p87:getInstance()
    local v83

    if v82.PrimaryPart then
        local Humanoid = v82:FindFirstChildWhichIsA("Humanoid")
        local v84 = if Humanoid then Humanoid.HipHeight else 0

        v83 = v82.PrimaryPart.Position + Vector3.new(0, -1 * (v84 + v82.PrimaryPart.Size.Y / 2), 0)
    end

    if not (v79 and v83) then
        return false
    end

    local v86 = v79 + Vector3.new(0, v76, 0)
    local v87 = v83 + Vector3.new(0, v76, 0)

    local function isRayBlocked(p89, p90, p91) -- line: 655
        -- upvalues: GameQueryUtil (copy)
        local v88 = RaycastParams.new()

        v88.FilterDescendantsInstances = p91
        v88.FilterType = Enum.RaycastFilterType.Blacklist

        return GameQueryUtil:raycast(p89, p90 - p89, v88) ~= nil
    end

    local function isLineSegmentBlocked(p92, p93, p94) -- line: 666
        -- upvalues: GameQueryUtil (copy)
        local v89 = RaycastParams.new()

        v89.FilterDescendantsInstances = p94
        v89.FilterType = Enum.RaycastFilterType.Blacklist

        local v90 = GameQueryUtil:raycast(p92, p93 - p92, v89) ~= nil

        if not v90 then
            local v91 = RaycastParams.new()

            v91.FilterDescendantsInstances = p94
            v91.FilterType = Enum.RaycastFilterType.Blacklist
            v90 = GameQueryUtil:raycast(p93, p92 - p93, v91) ~= nil
        end

        return v90
    end

    local t19 = {
        Character,
        p87:getInstance()
    }
    local v92 = #t19
    local DontBlockSwordRaycast = CollectionService:GetTagged("DontBlockSwordRaycast")

    table.move(DontBlockSwordRaycast, 1, #DontBlockSwordRaycast, v92 + 1, t19)

    local v93 = RaycastParams.new()

    v93.FilterDescendantsInstances = t19
    v93.FilterType = Enum.RaycastFilterType.Blacklist

    local v94 = GameQueryUtil:raycast(v79, v83 - v79, v93) ~= nil

    if not v94 then
        local v95 = RaycastParams.new()

        v95.FilterDescendantsInstances = t19
        v95.FilterType = Enum.RaycastFilterType.Blacklist
        v94 = GameQueryUtil:raycast(v83, v79 - v83, v95) ~= nil
    end

    local v96 = not v94

    if v96 then
        return v96
    end

    local v97 = RaycastParams.new()

    v97.FilterDescendantsInstances = t19
    v97.FilterType = Enum.RaycastFilterType.Blacklist

    local v98 = GameQueryUtil:raycast(v86, v87 - v86, v97) ~= nil

    if not v98 then
        local v99 = RaycastParams.new()

        v99.FilterDescendantsInstances = t19
        v99.FilterType = Enum.RaycastFilterType.Blacklist
        v98 = GameQueryUtil:raycast(v87, v86 - v87, v99) ~= nil
    end

    local v100 = not v98

    if v100 then
        return v100
    end

    local v101 = (v79 + v86) / 2
    local v102 = (v83 + v87) / 2
    local v103 = RaycastParams.new()

    v103.FilterDescendantsInstances = t19
    v103.FilterType = Enum.RaycastFilterType.Blacklist

    local v104 = GameQueryUtil:raycast(v101, v102 - v101, v103) ~= nil

    if not v104 then
        local v105 = RaycastParams.new()

        v105.FilterDescendantsInstances = t19
        v105.FilterType = Enum.RaycastFilterType.Blacklist
        v104 = GameQueryUtil:raycast(v102, v101 - v102, v105) ~= nil
    end

    return not v104
end

self3.entities = {}
self3.isWatchingEntityTag = false

return {
    EntityAsPlayerAttributeType = self,
    EntityAsPlayerAttributeTier = self2,
    EntityUtil = self3
}
