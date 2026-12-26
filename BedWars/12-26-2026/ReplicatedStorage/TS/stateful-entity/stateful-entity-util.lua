-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local GameQueryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").GameQueryUtil
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Debris, Players, RunService = services.CollectionService, services.Debris, services.Players, services.RunService
local TweenService, Workspace = services.TweenService, services.Workspace
local WatchAttribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "attribute", "attribute-util").WatchAttribute
local PlayerEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "player-entity").PlayerEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "StatefulEntityUtil"
    end
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 27
end

function self.generateUUID(p2) -- line: 29
    -- upvalues: self (copy)
    self.uuid += 1

    return (tostring(p2.uuid))
end

function self.createEntityHitbox(_, p4, p5, p6, p7) -- line: 33
    -- upvalues: make (copy)
    local v3 = p5 ~= nil and p5
    local v4 = if p6 == nil then Enum.PartType.Block else p6
    local v5 = make("Part", {
        Name = if p7 == nil then "EntityHitbox" else p7,
        Size = p4,
        Shape = v4,
        Transparency = v3 and 0.5 or 1,
        Color = Color3.fromRGB(0, 0, 255),
        Material = Enum.Material.Plastic,
        CastShadow = false,
        Anchored = true,
        CanCollide = false,
        CanTouch = false
    })
    local t5 = {
        Name = if p7 == nil then "EntityHitbox" else p7,
        PrimaryPart = v5
    }

    t5.Children = {
        v5,
        make("Humanoid", {})
    }

    local v6 = make("Model", t5)

    v6:SetAttribute("NoNametag", true)

    return v6
end

function self.createAttackHitboxAndComputeHits(_, p9, p10, p11, p12, p13) -- line: 76
    -- upvalues: make (copy), Debris (copy), Players (copy), Workspace (copy), EntityUtil (copy)
    local v7 = p11 ~= nil and p11
    local v8 = if p12 == nil then Enum.PartType.Block else p12
    local v9 = if p13 == nil then 1 else p13
    local v10

    if v7 then
        local t6 = {
            Name = "EntityAttackHitbox",
            Anchored = true,
            CanCollide = false,
            CFrame = p10 + Vector3.new(0, p9.Y / 2, 0)
        }

        t6.Size = p9
        t6.Shape = v8
        t6.Transparency = 0.5
        t6.Color = Color3.fromRGB(255, 0, 0)
        t6.Material = Enum.Material.Plastic
        t6.CastShadow = false
        t6.CanQuery = false
        t6.Parent = Workspace
        v10 = make("Part", t6)
    end

    local v12 = OverlapParams.new()
    local t7

    if v7 then
        local PartsInPart = Workspace:GetPartsInPart(v10, v12)

        local function v13(p14) -- line: 112
            return p14:IsA("BasePart") and p14:GetAttribute("IsPlayer")
        end

        t7 = {}

        local n1 = 0

        for v14, v15 in PartsInPart do
            local _ = v14 - 1

            if v13(v15) == true then
                n1 += 1
                t7[n1] = v15
            end
        end

        Debris:AddItem(v10, v9)
    else
        local PartBoundsInBox = Workspace:GetPartBoundsInBox(p10, p9, v12)

        local function v16(p15) -- line: 128
            return p15:IsA("BasePart") and p15:GetAttribute("IsPlayer")
        end

        t7 = {}

        local n2 = 0

        for v17, v18 in PartBoundsInBox do
            local _ = v17 - 1

            if v16(v18) == true then
                n2 += 1
                t7[n2] = v18
            end
        end
    end

    local function v19(p16) -- line: 149
        return string.split(p16.Name, "-")[2]
    end

    local v21 = table.create(#t7)

    for v22, v23 in t7 do
        local _ = v22 - 1

        v21[v22] = v19(v23)
    end

    local function v24(p17) -- line: 160
        -- upvalues: Players (copy)
        return Players:FindFirstChild(p17)
    end

    local t8 = {}
    local n3 = 0

    for v25, v26 in v21 do
        local _ = v25 - 1
        local v27 = Players:FindFirstChild(v26)

        if v27 ~= nil then
            n3 += 1
            t8[n3] = v27
        end
    end

    local function v28(p18) -- line: 174
        -- upvalues: EntityUtil (copy)
        return EntityUtil:getEntity(p18)
    end

    local t9 = {}
    local n4 = 0

    for v29, v30 in t8 do
        local _ = v29 - 1
        local v31 = EntityUtil:getEntity(v30)

        if v31 ~= nil then
            n4 += 1
            t9[n4] = v31
        end
    end

    return t9
end

function self.createAttackHitboxAndComputeTargetHits(_, p20, p21, p22, p23, p24) -- line: 190
    -- upvalues: Workspace (copy), EntityUtil (copy), self (copy)
    local v32 = p22 ~= nil and p22
    local v33 = if p23 == nil then Enum.PartType.Block else p23
    local v34 = if p24 == nil then 1 else p24
    local t10 = {}
    local v35 = #t10
    local v36 = self:createAttackHitboxAndComputeHits(p20, p21, v32, v33, v34)

    table.move(v36, 1, #v36, v35 + 1, t10)

    local v37 = self:getBossTargetableInstances()

    if #v37 ~= 0 then
        local v38 = OverlapParams.new()

        v38.FilterType = Enum.RaycastFilterType.Include
        v38.FilterDescendantsInstances = v37

        local t11 = {}

        for _, v39 in Workspace:GetPartBoundsInBox(p21, p20, v38) do
            ({})[1] = v39

            local v40

            for v41, v42 in v37 do
                local _ = v41 - 1

                if v39:IsDescendantOf(v42) == true then
                    v40 = v42
                    break
                end

                v40 = nil
            end

            if v40 and t11[v40] == nil then
                t11[v40] = true

                local v43 = EntityUtil:getEntity(v40)

                if v43 then
                    table.insert(t10, v43)
                end
            end
        end
    end

    return t10
end

function self.getBossTargetableInstances(_) -- line: 238
    -- upvalues: CollectionService (copy), Workspace (copy), EntityUtil (copy), self (copy)
    local t12 = {}

    for _, v44 in CollectionService:GetTagged(self.BOSS_TARGETABLE_TAG) do
        if v44:IsA("Model") and v44:IsDescendantOf(Workspace) then
            local v45 = EntityUtil:getEntity(v44)

            if v45 ~= nil then
                v45 = v45:isAlive()
            end

            if v45 then
                table.insert(t12, v44)
            end
        end
    end

    return t12
end

function self.getBlocksInRegion(_, p27, p28, p29, p30) -- line: 254
    -- upvalues: make (copy), Debris (copy), Workspace (copy)
    local v46 = p29

    if p29 == nil then
        v46 = true
    end

    local v47 = p30 ~= nil and p30
    local t13 = {
        Name = "BlockRegionBox",
        Anchored = true,
        CanCollide = false,
        CFrame = p27 + Vector3.new(0, p28.Y / 2, 0)
    }

    t13.Size = p28
    t13.Transparency = v47 and 0.5 or 1
    t13.Color = Color3.fromRGB(255, 255, 0)
    t13.Material = Enum.Material.Plastic
    t13.CastShadow = false
    t13.CanQuery = false
    t13.Parent = Workspace

    local v49 = make("Part", t13)
    local v50 = OverlapParams.new()
    local t14 = {}
    local n5 = 0

    for v51, v52 in (Workspace:GetPartsInPart(v49, v50)) do
        local _ = v51 - 1
        local BasePart = v52:IsA("BasePart") and v52:GetAttribute("BlockUUID") ~= nil and v52:GetAttribute("PlacedByUserId") > (if v46 then 0 else -1)

        if BasePart == true then
            n5 += 1
            t14[n5] = v52
        end
    end

    Debris:AddItem(v49, 1)

    return t14
end

function self.setEntityIgnoreQuery(_, p32) -- line: 299
    -- upvalues: GameQueryUtil (copy)
    local Descendants = p32:GetDescendants()

    local function v53(p33) -- line: 301
        -- upvalues: GameQueryUtil (copy)
        if p33:IsA("BasePart") then
            GameQueryUtil:setQueryIgnored(p33, true)
        end
    end

    for v54, v55 in Descendants do
        local _ = v54 - 1

        if v55:IsA("BasePart") then
            GameQueryUtil:setQueryIgnored(v55, true)
        end
    end
end

function self.setClientEntityNotCollidable(_, p35) -- line: 310
    -- upvalues: RunService (copy)
    if not RunService:IsClient() then
        return nil
    end

    local Descendants = p35:GetDescendants()

    local function v56(p36) -- line: 315
        if p36:IsA("BasePart") then
            p36.CanCollide = false
        end
    end

    for v57, v58 in Descendants do
        local _ = v57 - 1

        if v58:IsA("BasePart") then
            v58.CanCollide = false
        end
    end
end

function self.showStatefulEntity(_, p38) -- line: 324
    if p38:IsA("Model") then
        local Descendants = p38:GetDescendants()

        local function v59(p39) -- line: 328
            local TransparencyOverride = p39:GetAttribute("TransparencyOverride")

            if TransparencyOverride == nil then
                TransparencyOverride = 0
            end

            if p39:IsA("BasePart") and p39.Name ~= "RootPart" and p39.Name ~= "Head" then
                p39.Transparency = TransparencyOverride
            end

            if p39:IsA("PointLight") then
                p39.Enabled = true
            end
        end

        for v60, v61 in Descendants do
            v59(v61, v60 - 1, Descendants)
        end
    else
        local TransparencyOverride = p38:GetAttribute("TransparencyOverride")

        p38.Transparency = if TransparencyOverride == nil then 0 else TransparencyOverride
    end
end

function self.hideStatefulEntity(_, p41) -- line: 353
    if not p41:IsA("Model") then
        p41.Transparency = 1

        return
    end

    local Descendants = p41:GetDescendants()

    local function v62(p42) -- line: 357
        if p42:IsA("BasePart") and p42.Name ~= "RootPart" then
            p42.Transparency = 1
        end

        if p42:IsA("PointLight") then
            p42.Enabled = false
        end
    end

    for v63, v64 in Descendants do
        local _ = v63 - 1

        if v64:IsA("BasePart") and v64.Name ~= "RootPart" then
            v64.Transparency = 1
        end

        if v64:IsA("PointLight") then
            v64.Enabled = false
        end
    end
end

function self.registerEntity(_, p44, p45, p46, p47) -- line: 372
    -- upvalues: CollectionService (copy), EntityUtil (copy)
    CollectionService:AddTag(p44, "entity")

    if p45 == nil then
        return nil
    end

    local v65 = EntityUtil:getEntity(p44)

    if not v65 then
        return nil
    end

    v65:setBaseMaxHealth(p45)
    v65:setHealth(p45)

    if p46 then
        CollectionService:AddTag(p44, p46)
    end

    if p47 ~= "" and p47 then
        p44:SetAttribute("EntityUUID", p47)
    end

    p44:SetAttribute("IsStatefulEntity", true)
end

function self.getGameEntityCFrame(_, p49) -- line: 395
    if p49:IsA("Model") then
        return p49:GetPivot()
    end

    return p49.CFrame
end

function self.getEntityFloorCFrame(_, p51) -- line: 401
    local BoundingBox, BoundingBox2

    if p51:IsA("Model") then
        if not p51.PrimaryPart then
            p51:GetPropertyChangedSignal("PrimaryPart"):Wait()
        end

        BoundingBox, BoundingBox2 = p51:GetBoundingBox()
    else
        BoundingBox = p51.CFrame
        BoundingBox2 = p51.Size
    end

    return BoundingBox - BoundingBox2 * Vector3.new(0, 0.5, 0)
end

function self.normalizeSpawnBoundingBox(_, p53, p54) -- line: 419
    local Position = p54.Position
    local v67 = Vector3.new(0, p53.PrimaryPart.Size.Y / 2, 0)

    return CFrame.new(Position + v67)
end

function self.serverMoveTo(_, p56, p57, p58, p59, p60, p61, p62, p63) -- line: 424
    -- upvalues: RuntimeLib (copy), RunService (copy), self (copy)
    return RuntimeLib.Promise.new(function(p64, p65) -- line: 425
        -- upvalues: p56 (copy), p57 (copy), p58 (copy), p59 (copy), p60 (copy), p61 (copy), p62 (ref), p63 (copy), RunService (copy), self (copy)
        if p62 == nil then
            p62 = true
        end

        if not RunService:IsServer() then
            p65()

            return nil
        end

        task.spawn(function() -- line: 434
            -- upvalues: p64 (copy), p65 (copy), p56 (copy), p57 (copy), p58 (copy), p59 (copy), p60 (copy), p61 (copy), p62 (ref), p63 (copy), self (copy)
            if not (p56 and p56.Parent) then
                p65()

                return nil
            end

            local v68 = self:getGameEntityCFrame(p56)
            local v69 = if p56:IsA("Model") then p56.PrimaryPart else p56
            local v70 = if typeof(p57) == "Vector3" then { p57 } else p57

            for _, v71 in v70 do
                local v72 = Vector3.new(v71.X, if p62 then v68.Position.Y else v71.Y, v71.Z)

                if not self:steppedMove(v69, v72, self:getMoveToTweenInfo(p56, v72, p58, p59, p60, p61), p63) then
                    return nil
                end
            end

            p64()
        end)
    end)
end

function self.steppedMove(_, p67, p68, p69, p70) -- line: 459
    -- upvalues: TweenService (copy)
    local Position = p67.Position
    local elapsed = os.clock()

    while true do
        if not p67.Parent then
            return false
        end

        local v74 = if p69.Time > 0 then math.min((os.clock() - elapsed) / p69.Time, 1) else 1

        p67.Position = Position:Lerp(p68, (TweenService:GetValue(v74, p69.EasingStyle, p69.EasingDirection)))

        if v74 >= 1 then
            break
        end

        task.wait(if p70 == nil then nil else 1 / p70)
    end

    return true
end

function self.clientMoveTo(_, p72, p73, p74, p75, p76, p77, p78) -- line: 473
    -- upvalues: RuntimeLib (copy), RunService (copy), TweenService (copy), self (copy)
    local v76 = self:getGameEntityCFrame(p72)
    local v77 = if p72:IsA("Model") then p72.PrimaryPart else p72

    return RuntimeLib.Promise.new(function(p79, p80) -- line: 476
        -- upvalues: p72 (copy), p73 (copy), p74 (copy), p75 (copy), p76 (copy), p77 (copy), p78 (ref), v76 (copy), v77 (copy), RunService (copy), TweenService (copy), self (copy)
        if p78 == nil then
            p78 = true
        end

        if not RunService:IsClient() then
            p80()

            return nil
        end

        task.spawn(function() -- line: 485
            -- upvalues: p79 (copy), p80 (copy), p72 (copy), p73 (copy), p74 (copy), p75 (copy), p76 (copy), p77 (copy), p78 (ref), v76 (copy), v77 (copy), TweenService (copy), self (copy)
            if not (p72 and p72.Parent) then
                p80()

                return nil
            end

            local v78 = CFrame.new((Vector3.new(p73.X, if p78 then v76.Position.Y else p73.Y, p73.Z)))
            local t15 = { CFrame.lookAt(v76.Position, v78.Position):ToEulerAnglesYXZ() }
            local v79 = v78 * CFrame.Angles(0, t15[2], 0)
            local v80 = p75

            if p75 == nil then
                v80 = 0.25
            end

            local v81 = v76:Lerp(v79, v80)
            local v82 = v79 - v79.Position
            local v83 = CFrame.new(v81.Position) * v82
            local v84 = self:getMoveToTweenInfo(p72, v83.Position, p74, 0, p76, p77)

            if v84.Time == 0 then
                p79()

                return nil
            end

            local v85 = TweenService:Create(v77, v84, {
                CFrame = v83
            })

            v85.Completed:Connect(function() -- line: 525
                -- upvalues: v79 (copy), p79 (copy), p72 (copy), p74 (copy), p76 (copy), p77 (copy), v77 (copy), TweenService (copy), self (copy)
                local v87 = TweenService:Create(v77, self:getMoveToTweenInfo(p72, v79.Position, p74, 0, p76, p77), {
                    CFrame = v79
                })

                v87:Play()
                v87.Completed:Wait()
                p79()
            end)
            v85:Play()
        end)
    end)
end

function self.rotateTo(_, p82, p83, p84, p85, p86) -- line: 539
    -- upvalues: RuntimeLib (copy), TweenService (copy), WatchAttribute (copy), self (copy)
    return RuntimeLib.Promise.new(function(p87, p88) -- line: 540
        -- upvalues: p82 (copy), p83 (copy), p84 (copy), p85 (copy), p86 (copy), TweenService (copy), WatchAttribute (copy), self (copy)
        local v88 = self:getGameEntityCFrame(p82)
        local v89 = Vector3.new(p83.X, v88.Position.Y, p83.Z)
        local t16 = { CFrame.lookAt(v88.Position, v89):ToEulerAnglesYXZ() }
        local v90 = CFrame.new(v88.Position) * CFrame.Angles(0, t16[2], 0)
        local v91, v92

        if p84 == 0 then
            v92 = true
        elseif p84 == p84 and p84 then
            v91 = if p82:IsA("Model") then p82.PrimaryPart else p82
            v92 = false
        else
            v92 = true
        end

        if v92 then
            p82:PivotTo(v90)
            p87()

            return
        end

        if not v91 then
            p88()

            return nil
        end

        local v95 = TweenService:Create(v91, TweenInfo.new(p84, p85 or Enum.EasingStyle.Sine, p86 or Enum.EasingDirection.InOut), {
            CFrame = v90
        })

        v95:Play()

        local v96 = WatchAttribute(p82, "Dead", function(p89) -- line: 564
            -- upvalues: p87 (copy), v95 (copy)
            if p89 ~= 0 and p89 == p89 and p89 ~= "" and p89 then
                v95:Cancel()
                p87()
            end
        end)

        v95.Completed:Connect(function() -- line: 571
            -- upvalues: p87 (copy), v96 (copy)
            v96:Destroy()
            p87()
        end)
    end)
end

function self.getMoveToTweenInfo(_, p91, p92, p93, p94, p95, p96) -- line: 578
    -- upvalues: self (copy)
    local v97 = self:getMoveToDuration(p91, p92, p93, p94)

    return TweenInfo.new(v97, p95 or Enum.EasingStyle.Sine, p96 or Enum.PoseEasingDirection.InOut)
end

function self.getMoveToDuration(_, p98, p99, p100, p101) -- line: 582
    -- upvalues: self (copy)
    if p98 and p98.Parent then
        return math.abs((self:getGameEntityCFrame(p98).Position - p99).Magnitude / p100) * (1 - (if p101 == nil then 0 else p101))
    end

    return 0
end

function self.getNearbyPlayerEntities(_, p103, p104) -- line: 596
    -- upvalues: RuntimeLib (copy), PlayerEntity (copy), EntityUtil (copy), self (copy)
    local v100 = EntityUtil:getEntitiesNearPosition(if typeof(p103) == "Vector3" then p103 else self:getGameEntityCFrame(p103).Position, p104)

    local function v101(p105) -- line: 600
        -- upvalues: RuntimeLib (copy), PlayerEntity (copy), EntityUtil (copy)
        local v102 = EntityUtil:getEntity(p105)

        if not (v102 and RuntimeLib.instanceof(v102, PlayerEntity)) then
            return
        end

        return v102
    end

    local t17 = {}
    local n6 = 0

    for v103, v104 in v100 do
        local _ = v103 - 1
        local v105 = EntityUtil:getEntity(v104)

        if not (v105 and RuntimeLib.instanceof(v105, PlayerEntity)) then
            v105 = nil
        end

        if v105 ~= nil then
            n6 += 1
            t17[n6] = v105
        end
    end

    return t17
end

function self.getNearbyTargetEntities(_, p107, p108) -- line: 619
    -- upvalues: EntityUtil (copy), self (copy)
    local v106 = if typeof(p107) == "Vector3" then p107 else self:getGameEntityCFrame(p107).Position
    local t18 = {}
    local v107 = #t18
    local v108 = self:getNearbyPlayerEntities(v106, p108)

    table.move(v108, 1, #v108, v107 + 1, t18)

    for _, v109 in self:getBossTargetableInstances() do
        if not (p108 < (v109:GetPivot().Position - v106).Magnitude) then
            local v110 = EntityUtil:getEntity(v109)

            if v110 then
                table.insert(t18, v110)
            end
        end
    end

    return t18
end

function self.localPlayerDistanceFromEntity(_, p110) -- line: 638
    -- upvalues: Players (copy), RunService (copy), self (copy)
    if RunService:IsClient() then
        local Character = Players.LocalPlayer.Character

        if Character then
            return (Character:GetPivot().Position - self:getGameEntityCFrame(p110).Position).Magnitude
        end
    end

    return nil
end

function self.getGameEntity(p111, p112) -- line: 650
    return p111.uuidToClientEntity[p112]
end

self.BOSS_TARGETABLE_TAG = "BossTargetable"
self.uuidToClientEntity = {}
self.uuid = 0

return {
    StatefulEntityUtil = self
}
