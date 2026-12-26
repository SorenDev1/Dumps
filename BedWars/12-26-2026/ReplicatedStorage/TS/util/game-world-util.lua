-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local PhysicsService, Players, Workspace = services.PhysicsService, services.Players, services.Workspace
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local t1 = {}

function t1.getNearbyPlayers(p1, p2, p3, p4) -- line: 15
    -- upvalues: Players (copy)
    local v1 = p4

    if p4 == nil then
        v1 = true
    end

    local t2 = {}
    local Players2 = Players:GetPlayers()

    local function v2(p5) -- line: 21
        -- upvalues: v1 (ref), p1 (copy), p2 (copy), p3 (copy), t2 (copy)
        local v3 = p3 or {}
        local v4 = table.find(v3, p5) ~= nil
        local v5 = v1

        if v5 and v4 or not (v5 or v4) then
            return nil
        end

        local Character = p5.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end

        if Character and (p5.Character.PrimaryPart.Position - p1).Magnitude <= p2 then
            table.insert(t2, p5)
        end
    end

    for v6, player in Players2 do
        v2(player, v6 - 1, Players2)
    end

    return t2
end

function t1.getEntitiesWithinBox(p6, p7) -- line: 49
    -- upvalues: Workspace (copy), EntityUtil (copy)
    local v7 = OverlapParams.new()

    v7.FilterType = Enum.RaycastFilterType.Whitelist
    v7.FilterDescendantsInstances = EntityUtil:getAllEntityInstances()

    local PartBoundsInBox = Workspace:GetPartBoundsInBox(p6, p7, v7)
    local t3 = {}
    local t4 = {}
    local n1 = 0

    for v8, v9 in PartBoundsInBox do
        local _ = v8 - 1
        local v10 = EntityUtil:getEntity(v9)

        if v10 and t3[v10:getInstance()] == nil then
            t3[v10:getInstance()] = true

            if not v10:isAlive() then
                v10 = nil
            end
        else
            v10 = nil
        end

        if v10 ~= nil then
            n1 += 1
            t4[n1] = v10
        end
    end

    return t4
end

function t1.visualizeBoxRegion(p8, p9, p10, p11) -- line: 84
    local v11 = if p11 == nil then Color3.new(1, 0, 0) else p11
    local Part = Instance.new("Part")

    Part.Size = p9
    Part.CFrame = p8
    Part.Anchored = true
    Part.CanCollide = false
    Part.Transparency = 0.75
    Part.Color = v11
    Part.Parent = game.Workspace
    task.delay(p10, function() -- line: 96
        -- upvalues: Part (copy)
        return Part:Destroy()
    end)
end

local function hasQueryablePart(p12, p13) -- line: 101
    -- upvalues: PhysicsService (copy)
    local function v12(p14) -- line: 102
        -- upvalues: PhysicsService (copy)
        if p14.CanQuery or p14.CanCollide then
            local CollisionGroup = p14.CollisionGroup

            if CollisionGroup == "" or not CollisionGroup then
                CollisionGroup = "Default"
            end

            return PhysicsService:CollisionGroupsAreCollidable(CollisionGroup, "Default")
        end

        return false
    end

    local PhysicsService2, v13

    if p13.CanQuery or p13.CanCollide then
        PhysicsService2 = PhysicsService

        local CollisionGroup = p13.CollisionGroup

        v13 = CollisionGroup ~= "" and CollisionGroup or "Default"

        if PhysicsService2:CollisionGroupsAreCollidable(v13, "Default") then
            return true
        end
    end

    local Descendants = p12:GetDescendants()

    local function v14(p15) -- line: 117
        -- upvalues: PhysicsService (copy)
        local BasePart = p15:IsA("BasePart")

        if BasePart then
            if not (p15.CanQuery or p15.CanCollide) then
                return false
            end

            local CollisionGroup = p15.CollisionGroup

            if CollisionGroup == "" or not CollisionGroup then
                CollisionGroup = "Default"
            end

            BasePart = PhysicsService:CollisionGroupsAreCollidable(CollisionGroup, "Default")
        end

        return BasePart
    end

    for v15, v16 in Descendants do
        local _ = v15 - 1
        local BasePart = v16:IsA("BasePart")

        if BasePart then
            if v16.CanQuery or v16.CanCollide then
                local CollisionGroup = v16.CollisionGroup

                BasePart = PhysicsService:CollisionGroupsAreCollidable(CollisionGroup ~= "" and CollisionGroup or "Default", "Default")
            else
                BasePart = false
            end
        end

        if BasePart then
            return true
        end
    end

    return false
end

function t1.getEntitiesWithinRadius(p16, p17) -- line: 135
    -- upvalues: Workspace (copy), EntityUtil (copy), hasQueryablePart (copy)
    local t5 = {}

    for _, v17 in EntityUtil:getAllEntityInstances() do
        if v17:IsA("Model") then
            local PrimaryPart = v17.PrimaryPart

            if PrimaryPart and (PrimaryPart.Position - p16).Magnitude <= p17 and v17:IsDescendantOf(Workspace) and hasQueryablePart(v17, PrimaryPart) then
                local v18 = EntityUtil:getEntity(v17)

                if if v18 == nil then v18 else v18:isAlive() then
                    table.insert(t5, v18)
                end
            end
        end
    end

    return t5
end

function t1.getEntitiesWithinCylinder(p18, p19, p20, p21) -- line: 169
    -- upvalues: EntityUtil (copy)
    local v19 = p21

    if p21 == nil then
        v19 = false
    end

    local v20 = Vector3.new(p18.X, 0, p18.Z)
    local v21 = p18.Y + p20
    local v22 = EntityUtil:getAliveEntityInstances()

    local function v23(p22) -- line: 176
        -- upvalues: v19 (ref), p18 (copy), p19 (copy), v20 (copy), v21 (copy)
        if not p22 then
            return false
        end

        local PrimaryPart = p22.PrimaryPart

        if not PrimaryPart then
            return false
        end

        local PrimaryPartPosition = PrimaryPart.Position
        local Magnitude = (Vector3.new(PrimaryPartPosition.X, 0, PrimaryPartPosition.Z) - v20).Magnitude
        local v24 = v19

        if not v24 and Magnitude == 0 or Magnitude == nil or p19 < Magnitude then
            return false
        end

        return not (PrimaryPartPosition.Y < p18.Y - 0.1 or PrimaryPartPosition.Y > v21)
    end

    local t6 = {}
    local n2 = 0

    for v25, v26 in v22 do
        if v23(v26, v25 - 1, v22) == true then
            n2 += 1
            t6[n2] = v26
        end
    end

    return t6
end

local function isPositionInFrontOfPlayer(p23, p24, p25, p26, p27) -- line: 212
    local Character = p23.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return false
    end

    local PrimaryPartPosition = p23.Character.PrimaryPart.Position
    local v27 = (if p27 == nil then p23.Character.PrimaryPart.CFrame.LookVector else p27):Dot((p24 - PrimaryPartPosition).Unit)

    if (p24 - PrimaryPartPosition).Magnitude <= p25 and math.cos((math.rad(p26))) < v27 then
        return true
    end

    return (p24 - PrimaryPartPosition).Magnitude <= 3
end

t1.isPositionInFrontOfPlayer = isPositionInFrontOfPlayer

local function getInstancesInFrontOfPlayer(p28, p29, p30) -- line: 234
    -- upvalues: Workspace (copy), EntityUtil (copy), isPositionInFrontOfPlayer (copy)
    local v29 = p30
    local Character = p28.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return {}
    end

    local Character2 = p28.Character

    if Character2 ~= nil then
        Character2 = Character2.PrimaryPart

        if Character2 ~= nil then
            Character2 = Character2.Position
        end
    end

    local v30

    if p30 ~= nil then
        v30 = p30
    else
        local Character = p28.Character

        if Character ~= nil then
            Character = Character.PrimaryPart.CFrame.LookVector.Unit
        end

        v30 = Character
        v29 = Character
    end

    local v31 = Character2 - v30 * 2
    local v32 = EntityUtil:getAliveEntityInstances()

    local function v33(p31) -- line: 261
        return p31.PrimaryPart
    end

    local t7 = {}
    local n3 = 0

    for v34, v35 in v32 do
        local _ = v34 - 1
        local PrimaryPart = v35.PrimaryPart

        if PrimaryPart ~= nil then
            n3 += 1
            t7[n3] = PrimaryPart
        end
    end

    local v36 = OverlapParams.new()

    v36.FilterType = Enum.RaycastFilterType.Whitelist
    v36.FilterDescendantsInstances = t7

    local PartBoundsInBox = Workspace:GetPartBoundsInBox(CFrame.new(v31), Vector3.new(p29 * 2, p29 * 2, p29 * 2), v36)
    local t8 = {}
    local n4 = 0

    for v41, v42 in PartBoundsInBox do
        local _ = v41 - 1

        if not not (v42:IsA("BasePart") and isPositionInFrontOfPlayer(p28, v42.Position, p29, 60, v29)) == true then
            n4 += 1
            t8[n4] = v42
        end
    end

    return t8
end

t1.getInstancesInFrontOfPlayer = getInstancesInFrontOfPlayer

function t1.getEntitiesInFrontOfPlayer(p32, p33, p34) -- line: 302
    -- upvalues: EntityUtil (copy), getInstancesInFrontOfPlayer (copy)
    local v43 = getInstancesInFrontOfPlayer(p32, p33, p34)

    local function v44(p35) -- line: 304
        -- upvalues: EntityUtil (copy)
        local v45 = EntityUtil:getEntity(p35)

        if v45 and v45:getInstance().PrimaryPart == p35 then
            return v45
        end
    end

    local t9 = {}
    local n5 = 0

    for v46, v47 in v43 do
        local _ = v46 - 1
        local v48 = EntityUtil:getEntity(v47)

        if not v48 or v48:getInstance().PrimaryPart ~= v47 then
            v48 = nil
        end

        if v48 ~= nil then
            n5 += 1
            t9[n5] = v48
        end
    end

    return t9
end

local getInstancesInFrontOfPosition

function t1.getEntitiesInFrontOfPosition(p36, p37, p38) -- line: 325
    -- upvalues: EntityUtil (copy), getInstancesInFrontOfPosition (ref)
    local v49 = getInstancesInFrontOfPosition(p36, p37, p38)

    local function v50(p39) -- line: 327
        -- upvalues: EntityUtil (copy)
        local v51 = EntityUtil:getEntity(p39)

        if v51 and v51:getInstance().PrimaryPart == p39 then
            return v51
        end
    end

    local t10 = {}
    local n6 = 0

    for v52, v53 in v49 do
        local _ = v52 - 1
        local v54 = EntityUtil:getEntity(v53)

        if not v54 or v54:getInstance().PrimaryPart ~= v53 then
            v54 = nil
        end

        if v54 ~= nil then
            n6 += 1
            t10[n6] = v54
        end
    end

    return t10
end

local isPositionInFrontOfPosition

function getInstancesInFrontOfPosition(p40, p41, p42) -- line: 348
    -- upvalues: Workspace (copy), EntityUtil (copy), isPositionInFrontOfPosition (ref)
    local v55 = EntityUtil:getAliveEntityInstances()

    local function v56(p43) -- line: 350
        return p43.PrimaryPart
    end

    local t11 = {}
    local n7 = 0

    for v57, v58 in v55 do
        local _ = v57 - 1
        local PrimaryPart = v58.PrimaryPart

        if PrimaryPart ~= nil then
            n7 += 1
            t11[n7] = PrimaryPart
        end
    end

    local v59 = OverlapParams.new()

    v59.FilterType = Enum.RaycastFilterType.Whitelist
    v59.FilterDescendantsInstances = t11

    local PartBoundsInBox = Workspace:GetPartBoundsInBox(CFrame.new(p40), Vector3.new(p41 * 2, p41 * 2, p41 * 2), v59)
    local t12 = {}
    local n8 = 0

    for v64, v65 in PartBoundsInBox do
        local _ = v64 - 1

        if not not (v65:IsA("BasePart") and isPositionInFrontOfPosition(p40, v65.Position, p41, 60, p42)) == true then
            n8 += 1
            t12[n8] = v65
        end
    end

    return t12
end

t1.getInstancesInFrontOfPosition = getInstancesInFrontOfPosition

function isPositionInFrontOfPosition(p44, p45, p46, p47, p48) -- line: 391
    local v66 = p48:Dot((p45 - p44).Unit)
    local v67 = (p45 - p44).Magnitude <= p46

    v67 = v67 and math.cos((math.rad(p47))) < v66

    if v67 then
        return true
    end

    return (p45 - p44).Magnitude <= 3
end

t1.isPositionInFrontOfPosition = isPositionInFrontOfPosition

local v69 = Random.new()

function t1.randomUnitVector(p49, p50) -- line: 414
    -- upvalues: v69 (copy)
    local v70 = CFrame.lookAt(Vector3.new(), p49)
    local v71 = CFrame.Angles(0, 0, v69:NextNumber(0, 6.283185307179586))
    local v73 = CFrame.Angles(math.acos((v69:NextNumber(math.cos(p50), 1))), 0, 0)

    return (v70 * v71 * v73).LookVector
end

function t1.getTerrainPositionBelow(p51, p52) -- line: 421
    -- upvalues: Workspace (copy)
    local v74 = if p52 == nil then 1000 else p52
    local v75 = RaycastParams.new()

    v75.FilterDescendantsInstances = { Workspace.Terrain }
    v75.FilterType = Enum.RaycastFilterType.Whitelist

    local v77 = Workspace:Raycast(p51, Vector3.new(0, -v74, 0), v75)

    return if v77 then v77.Position else nil
end

local function raycastWithOnlyWorldCollision(p53, p54, p55) -- line: 435
    -- upvalues: Workspace (copy)
    local v78 = RaycastParams.new()

    v78.FilterDescendantsInstances = { Workspace.Map }
    v78.FilterType = Enum.RaycastFilterType.Include

    return Workspace:Raycast(p53, p54 * p55, v78)
end

t1.raycastWithOnlyWorldCollision = raycastWithOnlyWorldCollision

local function raycastDownToClosestFloor(p56, p57) -- line: 446
    -- upvalues: Workspace (copy)
    local v79 = if p57 == nil then 1e999 else p57
    local v80 = RaycastParams.new()

    v80.CollisionGroup = "Blocks"
    v80.FilterDescendantsInstances = { Workspace.Map }
    v80.FilterType = Enum.RaycastFilterType.Include

    return (Workspace:Raycast(p56, Vector3.new(0, -v79, 0), v80))
end

t1.raycastDownToClosestFloor = raycastDownToClosestFloor

function t1.getFarthestSafePositionOnLine(p58, p59, p60, p61, p62, p63) -- line: 461
    -- upvalues: raycastWithOnlyWorldCollision (copy), raycastDownToClosestFloor (copy)
    local v82 = if p60 == nil then 12 else p60
    local v83 = if p61 == nil then 1 else p61
    local v84 = p62 == nil or p62
    local v85 = if p63 == nil then 2 else p63
    local Unit, Magnitude = (p59 - p58).Unit, (p59 - p58).Magnitude

    if v84 then
        local v86 = raycastWithOnlyWorldCollision(p58, Unit, Magnitude)

        if v86 then
            Magnitude = math.max(0, v86.Distance - v85)

            local _ = p58 + Unit * Magnitude
        end
    end

    local v88 = false
    local v89

    repeat
        if v88 then
            Magnitude -= v83
        else
            v88 = true
        end

        if not (Magnitude > 0) or Magnitude <= 0 then
            return p58
        end

        v89 = p58 + Unit * Magnitude

        local v90 = raycastDownToClosestFloor(v89, v82)
    until v90 and v90.Distance <= v82

    return v89
end

function t1.getNearbyEnemyPlayers(p64, p65, p66) -- line: 521
    -- upvalues: EntityUtil (copy)
    local v91 = EntityUtil:getEntity(p64)

    if not v91 then
        return {}
    end

    local v92 = EntityUtil:getAliveEnemyEntityInstances(v91)
    local t13 = {}
    local n9 = 0

    for v93, v94 in v92 do
        local _ = v93 - 1
        local v95 = false

        if EntityUtil:getPlayerFromEntityInstance(v94) then
            local PrimaryPart = v94.PrimaryPart

            if PrimaryPart then
                v95 = (p65 - PrimaryPart.Position).Magnitude < p66
            end
        end

        if v95 == true then
            n9 += 1
            t13[n9] = v94
        end
    end

    local t14 = {}

    for v96, v97 in t13 do
        local _ = v96 - 1
        local v98 = EntityUtil:getPlayerFromEntityInstance(v97)

        if v98 then
            table.insert(t14, v98)
        end
    end

    return t14
end

return {
    GameWorldUtil = t1
}
