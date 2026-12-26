-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local GameQueryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").GameQueryUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, Workspace = services.CollectionService, services.Players, services.Workspace
local ProjectileHandler = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "combat", "projectile", "projectile-handler").ProjectileHandler
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local TurretId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "turret", "turret-id").TurretId
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local ProjectileMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "projectile", "projectile-meta").ProjectileMeta
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameWorldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "game-world-util").GameWorldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "AutoTurretController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 33
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "AutoTurretController"
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: CollectionService (copy), Players (copy), KnitController (copy), TurretId (copy), default (copy)
    KnitController.KnitStart(p2)

    local t4 = {}

    local function v3(p3) -- line: 40
        -- upvalues: p2 (copy), t4 (copy), Players (copy)
        if t4[p3] ~= nil or p3:GetAttribute("PlacedByUserId") ~= Players.LocalPlayer.UserId then
            return nil
        end

        t4[p3] = task.spawn(function() -- line: 45
            -- upvalues: p3 (copy), p2 (copy)
            local v5

            while true do
                local v6 = task.wait(1)

                if v6 ~= 0 and v6 == v6 and v6 then
                    v5 = p2:tryFire(p3, v5)
                    continue
                end

                break
            end
        end)
    end

    CollectionService:GetInstanceAddedSignal(TurretId.AUTO_TURRET):Connect(v3)
    CollectionService:GetInstanceRemovedSignal(TurretId.AUTO_TURRET):Connect(function(p4) -- line: 58
        -- upvalues: t4 (copy)
        local v7 = t4[p4]

        if v7 then
            task.cancel(v7)
        end

        t4[p4] = nil
    end)

    for _, v8 in CollectionService:GetTagged(TurretId.AUTO_TURRET) do
        v3(v8)
    end

    default.Client:Get("angleChanged"):Connect(function(p5) -- line: 69
        local turret = p5.turret

        if turret ~= nil then
            turret = turret:FindFirstChild("Rotate")
        end

        if not (if turret == nil then turret else turret:IsA("BasePart")) or not p5.targetPosition then
            return nil
        end

        turret.CFrame = CFrame.lookAt(turret.Position, p5.targetPosition)
    end)
end

function self.tryFire(p6, p7, p8) -- line: 89
    -- upvalues: KnitClient (copy), Players (copy), Workspace (copy), ProjectileHandler (copy), EntityUtil (copy), getItemMeta (copy), ItemType (copy), default (copy), GameWorldUtil (copy)
    if not p7:IsDescendantOf(Workspace) or p7:GetAttribute("PlacedByUserId") ~= Players.LocalPlayer.UserId then
        return nil
    end

    local Rotate = p7:FindFirstChild("Rotate")
    local Head = p7:FindFirstChild("Head")

    if Head ~= nil then
        Head = Head:FindFirstChild("BulletOrigin")
    end

    local v9 = EntityUtil:getLocalPlayerEntity()
    local block = getItemMeta(ItemType.AUTO_TURRET).block

    if block ~= nil then
        block = block.projectileSource
    end

    local v10 = not (if Rotate == nil then Rotate else Rotate:IsA("BasePart"))

    if not v10 then
        v10 = not (if Head == nil then Head else Head:IsA("Attachment")) or not v9 or not block
    end

    if not v10 then
        local t5 = {}

        for _, v11 in GameWorldUtil.getEntitiesWithinRadius(p7.Position, 50) do
            local v12 = v11:getInstance()
            local PrimaryPart = v12.PrimaryPart

            if PrimaryPart and (v12:HasTag("SurvivalPenguin") or v12:HasTag("PenguinShip")) and v9:canAttack(v11) then
                local Magnitude = (PrimaryPart.Position - p7.Position).Magnitude

                table.insert(t5, {
                    entity = v11,
                    position = PrimaryPart.Position,
                    distance = if v11 == p8 then -1 else Magnitude
                })
            end
        end

        local function v13(p9, p10) -- line: 144
            return p9.distance < p10.distance
        end

        table.sort(t5, v13)

        local _CFrame = Rotate.CFrame
        local v14 = RaycastParams.new()

        v14.FilterType = Enum.RaycastFilterType.Exclude

        for _, v15 in t5 do
            local entity, position = v15.entity, v15.position

            if not ((position - Rotate.Position).Magnitude < 0.01) then
                Rotate.CFrame = CFrame.lookAt(Rotate.Position, position)
                v14.FilterDescendantsInstances = {
                    p7,
                    entity:getInstance(),
                    v9:getInstance()
                }

                if p6:clearShot(Rotate.Position, Head.WorldPosition, position, v14) then
                    default.Client:Get("AutoTurretFired"):SendToServer({
                        turret = p7,
                        targetPosition = position
                    })

                    local v16 = ProjectileHandler.new(1, 1, "autoTurretBullet", nil, position, (Vector3.new(0, 0, 0)))

                    KnitClient.Controllers.ProjectileController:launchProjectile(ItemType.AUTO_TURRET, nil, v16, p7, block)

                    return entity
                end

                Rotate.CFrame = _CFrame
            end
        end
    end

    return nil
end

function self.clearShot(_, p12, p13, p14, p15) -- line: 175
    -- upvalues: GameQueryUtil (copy), ProjectileMeta (copy)
    local v17 = p14 - p13
    local autoTurretBullet = ProjectileMeta.autoTurretBullet
    local Magnitude = v17.Magnitude
    local launchVelocity = autoTurretBullet.launchVelocity

    if launchVelocity == nil then
        launchVelocity = 100
    end

    local v18 = Magnitude / launchVelocity
    local v19 = v17.Magnitude < 0.01

    if not v19 then
        local lifetimeSec = autoTurretBullet.lifetimeSec

        if lifetimeSec == nil then
            lifetimeSec = 3
        end

        v19 = lifetimeSec < v18
    end

    if v19 then
        return false
    end

    local function v20(p16, p17) -- line: 197
        -- upvalues: p15 (copy), GameQueryUtil (copy)
        return GameQueryUtil:raycast(p16, p17, p15, {
            ignorePart = function(p18) -- ignorePart | line: 199
                return p18:HasTag("ProjectilesIgnore") or p18:GetAttribute("IgnoreProjectileCollision") == true
            end
        }) ~= nil
    end

    local v21 = p13 - p12

    if v21.Magnitude > 0.01 and v20(p12, v21) or v20(p13, v17) then
        return false
    end

    local gravitationalAcceleration = autoTurretBullet.gravitationalAcceleration

    if gravitationalAcceleration == nil then
        gravitationalAcceleration = 196.2
    end

    local v22 = gravitationalAcceleration * v18 * v18 * 0.5
    local v25 = v17 * 0.5 - Vector3.new(0, v22 * 0.25, 0)

    return not v20(p13, v25) and not v20(p13 + v25, v17 - Vector3.new(0, v22, 0) - v25)
end

KnitClient.CreateController(self.new())

return nil
