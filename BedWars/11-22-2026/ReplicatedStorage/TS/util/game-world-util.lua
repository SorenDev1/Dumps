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
            return PhysicsService:CollisionGroupsAreCollidable(p14.CollisionGroup, "Default")
        end

        return false
    end

    if (p13.CanQuery or p13.CanCollide) and PhysicsService:CollisionGroupsAreCollidable(p13.CollisionGroup, "Default") then
        return true
    end

    local Descendants = p12:GetDescendants()

    local function v13(p15) -- line: 112
        -- upvalues: PhysicsService (copy)
        local BasePart = p15:IsA("BasePart")

        if BasePart then
            if not p15.CanQuery and not p15.CanCollide then
                return false
            end

            BasePart = PhysicsService:CollisionGroupsAreCollidable(p15.CollisionGroup, "Default")
        end

        return BasePart
    end

    for v14, v15 in Descendants do
        local _ = v14 - 1
        local BasePart = v15:IsA("BasePart") and (if v15.CanQuery or v15.CanCollide then PhysicsService:CollisionGroupsAreCollidable(v15.CollisionGroup, "Default") else false)

        if BasePart then
            return true
        end
    end

    return false
end

function t1.getEntitiesWithinRadius(p16, p17) -- line: 130
    -- upvalues: Workspace (copy), EntityUtil (copy), hasQueryablePart (copy)
    local t5 = {}

    for _, v16 in EntityUtil:getAllEntityInstances() do
        if v16:IsA("Model") then
            local PrimaryPart = v16.PrimaryPart

            if PrimaryPart and not (p17 < (PrimaryPart.Position - p16).Magnitude) and v16:IsDescendantOf(Workspace) and hasQueryablePart(v16, PrimaryPart) then
                local v17 = EntityUtil:getEntity(v16)

                if if v17 == nil then v17 else v17:isAlive() then
                    table.insert(t5, v17)
                end
            end
        end
    end

    return t5
end

function t1.getEntitiesWithinCylinder(p18, p19, p20, p21) -- line: 164
    -- upvalues: EntityUtil (copy)
    local v18 = p21

    if p21 == nil then
        v18 = false
    end

    local v19 = Vector3.new(p18.X, 0, p18.Z)
    local v20 = p18.Y + p20
    local v21 = EntityUtil:getAliveEntityInstances()

    local function v22(p22) -- line: 171
        -- upvalues: v18 (ref), p18 (copy), p19 (copy), v19 (copy), v20 (copy)
        if not p22 then
            return false
        end

        local PrimaryPart = p22.PrimaryPart

        if not PrimaryPart then
            return false
        end

        local PrimaryPartPosition = PrimaryPart.Position
        local Magnitude = (Vector3.new(PrimaryPartPosition.X, 0, PrimaryPartPosition.Z) - v19).Magnitude
        local v23 = v18

        if not v23 and Magnitude == 0 or Magnitude == nil or p19 < Magnitude then
            return false
        end

        return not (PrimaryPartPosition.Y < p18.Y - 0.1 or PrimaryPartPosition.Y > v20)
    end

    local t6 = {}
    local n2 = 0

    for v24, v25 in v21 do
        if v22(v25, v24 - 1, v21) == true then
            n2 += 1
            t6[n2] = v25
        end
    end

    return t6
end

local function isPositionInFrontOfPlayer(p23, p24, p25, p26, p27) -- line: 207
    local Character = p23.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return false
    end

    local PrimaryPartPosition = p23.Character.PrimaryPart.Position
    local v26 = (if p27 == nil then p23.Character.PrimaryPart.CFrame.LookVector else p27):Dot((p24 - PrimaryPartPosition).Unit)

    if (p24 - PrimaryPartPosition).Magnitude <= p25 and math.cos((math.rad(p26))) < v26 then
        return true
    end

    return (p24 - PrimaryPartPosition).Magnitude <= 3
end

t1.isPositionInFrontOfPlayer = isPositionInFrontOfPlayer

local function getInstancesInFrontOfPlayer(p28, p29, p30) -- line: 229
    -- upvalues: Workspace (copy), EntityUtil (copy), isPositionInFrontOfPlayer (copy)
    local v28 = p30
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

    local v29

    if p30 ~= nil then
        v29 = p30
    else
        local Character = p28.Character

        if Character ~= nil then
            Character = Character.PrimaryPart.CFrame.LookVector.Unit
        end

        v29 = Character
        v28 = Character
    end

    local v30 = Character2 - v29 * 2
    local v31 = EntityUtil:getAliveEntityInstances()

    local function v32(p31) -- line: 256
        return p31.PrimaryPart
    end

    local t7 = {}
    local n3 = 0

    for v33, v34 in v31 do
        local _ = v33 - 1
        local PrimaryPart = v34.PrimaryPart

        if PrimaryPart ~= nil then
            n3 += 1
            t7[n3] = PrimaryPart
        end
    end

    local v35 = OverlapParams.new()

    v35.FilterType = Enum.RaycastFilterType.Whitelist
    v35.FilterDescendantsInstances = t7

    local PartBoundsInBox = Workspace:GetPartBoundsInBox(CFrame.new(v30), Vector3.new(p29 * 2, p29 * 2, p29 * 2), v35)
    local t8 = {}
    local n4 = 0

    for v40, v41 in PartBoundsInBox do
        local _ = v40 - 1

        if not not (v41:IsA("BasePart") and isPositionInFrontOfPlayer(p28, v41.Position, p29, 60, v28)) == true then
            n4 += 1
            t8[n4] = v41
        end
    end

    return t8
end

t1.getInstancesInFrontOfPlayer = getInstancesInFrontOfPlayer

function t1.getEntitiesInFrontOfPlayer(p32, p33, p34) -- line: 297
    -- upvalues: EntityUtil (copy), getInstancesInFrontOfPlayer (copy)
    local v42 = getInstancesInFrontOfPlayer(p32, p33, p34)

    local function v43(p35) -- line: 299
        -- upvalues: EntityUtil (copy)
        local v44 = EntityUtil:getEntity(p35)

        if v44 and v44:getInstance().PrimaryPart == p35 then
            return v44
        end
    end

    local t9 = {}
    local n5 = 0

    for v45, v46 in v42 do
        local _ = v45 - 1
        local v47 = EntityUtil:getEntity(v46)

        if not v47 or v47:getInstance().PrimaryPart ~= v46 then
            v47 = nil
        end

        if v47 ~= nil then
            n5 += 1
            t9[n5] = v47
        end
    end

    return t9
end

local getInstancesInFrontOfPosition

function t1.getEntitiesInFrontOfPosition(p36, p37, p38) -- line: 320
    -- upvalues: EntityUtil (copy), getInstancesInFrontOfPosition (ref)
    local v48 = getInstancesInFrontOfPosition(p36, p37, p38)

    local function v49(p39) -- line: 322
        -- upvalues: EntityUtil (copy)
        local v50 = EntityUtil:getEntity(p39)

        if v50 and v50:getInstance().PrimaryPart == p39 then
            return v50
        end
    end

    local t10 = {}
    local n6 = 0

    for v51, v52 in v48 do
        local _ = v51 - 1
        local v53 = EntityUtil:getEntity(v52)

        if not v53 or v53:getInstance().PrimaryPart ~= v52 then
            v53 = nil
        end

        if v53 ~= nil then
            n6 += 1
            t10[n6] = v53
        end
    end

    return t10
end

local isPositionInFrontOfPosition

function getInstancesInFrontOfPosition(p40, p41, p42) -- line: 343
    -- upvalues: Workspace (copy), EntityUtil (copy), isPositionInFrontOfPosition (ref)
    local v54 = EntityUtil:getAliveEntityInstances()

    local function v55(p43) -- line: 345
        return p43.PrimaryPart
    end

    local t11 = {}
    local n7 = 0

    for v56, v57 in v54 do
        local _ = v56 - 1
        local PrimaryPart = v57.PrimaryPart

        if PrimaryPart ~= nil then
            n7 += 1
            t11[n7] = PrimaryPart
        end
    end

    local v58 = OverlapParams.new()

    v58.FilterType = Enum.RaycastFilterType.Whitelist
    v58.FilterDescendantsInstances = t11

    local PartBoundsInBox = Workspace:GetPartBoundsInBox(CFrame.new(p40), Vector3.new(p41 * 2, p41 * 2, p41 * 2), v58)
    local t12 = {}
    local n8 = 0

    for v63, v64 in PartBoundsInBox do
        local _ = v63 - 1

        if not not (v64:IsA("BasePart") and isPositionInFrontOfPosition(p40, v64.Position, p41, 60, p42)) == true then
            n8 += 1
            t12[n8] = v64
        end
    end

    return t12
end

t1.getInstancesInFrontOfPosition = getInstancesInFrontOfPosition

function isPositionInFrontOfPosition(p44, p45, p46, p47, p48) -- line: 386
    local v65 = p48:Dot((p45 - p44).Unit)
    local v66 = (p45 - p44).Magnitude <= p46

    v66 = v66 and math.cos((math.rad(p47))) < v65

    if v66 then
        return true
    end

    return (p45 - p44).Magnitude <= 3
end

t1.isPositionInFrontOfPosition = isPositionInFrontOfPosition

local v68 = Random.new()

function t1.randomUnitVector(p49, p50) -- line: 409
    -- upvalues: v68 (copy)
    local v69 = CFrame.lookAt(Vector3.new(), p49)
    local v70 = CFrame.Angles(0, 0, v68:NextNumber(0, 6.283185307179586))
    local v72 = CFrame.Angles(math.acos((v68:NextNumber(math.cos(p50), 1))), 0, 0)

    return (v69 * v70 * v72).LookVector
end

function t1.getTerrainPositionBelow(p51, p52) -- line: 416
    -- upvalues: Workspace (copy)
    local v73 = if p52 == nil then 1000 else p52
    local v74 = RaycastParams.new()

    v74.FilterDescendantsInstances = { Workspace.Terrain }
    v74.FilterType = Enum.RaycastFilterType.Whitelist

    local v76 = Workspace:Raycast(p51, Vector3.new(0, -v73, 0), v74)

    return if v76 then v76.Position else nil
end

local function raycastWithOnlyWorldCollision(p53, p54, p55) -- line: 430
    -- upvalues: Workspace (copy)
    local v77 = RaycastParams.new()

    v77.FilterDescendantsInstances = { Workspace.Map }
    v77.FilterType = Enum.RaycastFilterType.Include

    return Workspace:Raycast(p53, p54 * p55, v77)
end

t1.raycastWithOnlyWorldCollision = raycastWithOnlyWorldCollision

local function raycastDownToClosestFloor(p56, p57) -- line: 441
    -- upvalues: Workspace (copy)
    local v78 = if p57 == nil then 1e999 else p57
    local v79 = RaycastParams.new()

    v79.CollisionGroup = "Blocks"
    v79.FilterDescendantsInstances = { Workspace.Map }
    v79.FilterType = Enum.RaycastFilterType.Include

    return (Workspace:Raycast(p56, Vector3.new(0, -v78, 0), v79))
end

t1.raycastDownToClosestFloor = raycastDownToClosestFloor

function t1.getFarthestSafePositionOnLine(p58, p59, p60, p61, p62, p63) -- line: 456
    -- upvalues: raycastWithOnlyWorldCollision (copy), raycastDownToClosestFloor (copy)
    local v81 = if p60 == nil then 12 else p60
    local v82 = if p61 == nil then 1 else p61
    local v83 = p62 == nil or p62
    local v84 = if p63 == nil then 2 else p63
    local Unit, Magnitude = (p59 - p58).Unit, (p59 - p58).Magnitude

    if v83 then
        local v85 = raycastWithOnlyWorldCollision(p58, Unit, Magnitude)

        if v85 then
            Magnitude = math.max(0, v85.Distance - v84)

            local _ = p58 + Unit * Magnitude
        end
    end

    local v87 = false
    local v88

    repeat
        if v87 then
            Magnitude -= v82
        else
            v87 = true
        end

        if not (Magnitude > 0) or Magnitude <= 0 then
            return p58
        end

        v88 = p58 + Unit * Magnitude

        local v89 = raycastDownToClosestFloor(v88, v81)
    until v89 and v89.Distance <= v81

    return v88
end

function t1.getNearbyEnemyPlayers(p64, p65, p66) -- line: 516
    -- upvalues: EntityUtil (copy)
    local v90 = EntityUtil:getEntity(p64)

    if not v90 then
        return {}
    end

    local v91 = EntityUtil:getAliveEnemyEntityInstances(v90)
    local t13 = {}
    local n9 = 0

    for v92, v93 in v91 do
        local _ = v92 - 1
        local v94 = false

        if EntityUtil:getPlayerFromEntityInstance(v93) then
            local PrimaryPart = v93.PrimaryPart

            if PrimaryPart then
                v94 = (p65 - PrimaryPart.Position).Magnitude < p66
            end
        end

        if v94 == true then
            n9 += 1
            t13[n9] = v93
        end
    end

    local t14 = {}

    for v95, v96 in t13 do
        local _ = v95 - 1
        local v97 = EntityUtil:getPlayerFromEntityInstance(v96)

        if v97 then
            table.insert(t14, v97)
        end
    end

    return t14
end

return {
    GameWorldUtil = t1
}
