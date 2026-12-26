-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ProjectileMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "projectile", "projectile-meta").ProjectileMeta
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local IdUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "id-util").IdUtil
local ProjectileHandler = RuntimeLib.import(script, script.Parent.Parent, "projectile-handler").ProjectileHandler
local QuickCastBulletPool = RuntimeLib.import(script, script.Parent, "quick-cast-bullet").QuickCastBulletPool
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "QuickCastBulletController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "QuickCastBulletController"
    p1.modelPools = {}
    p1.activeVisuals = {}
    p1.cooldown = -1
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: Players (copy), RunService (copy), Workspace (copy), KnitController (copy), ProjectileMeta (copy), default2 (copy)
    KnitController.KnitStart(p2)
    RunService.RenderStepped:Connect(function(p3) -- line: 39
        -- upvalues: p2 (copy)
        return p2:renderStep(p3)
    end)
    default2.Client:Get("ReplicateQuickCastBullet"):Connect(function(p4) -- line: 42
        -- upvalues: p2 (copy), Players (copy), Workspace (copy), ProjectileMeta (copy)
        if p4.shooter == Players.LocalPlayer then
            return nil
        end

        local v3 = p2.modelPools[p4.projectileType]

        if not v3 then
            v3 = p2:createModelPool(p4.projectileType)

            if not v3 then
                return nil
            end

            p2.modelPools[p4.projectileType] = v3
        end

        local v4 = v3:getModel()
        local position, position2, initialVelocity = p4.position, p4.position, p4.initialVelocity

        v4:PivotTo(CFrame.new(position, position2 + initialVelocity))
        v4.Parent = Workspace

        local gravitationalAcceleration = ProjectileMeta[p4.projectileType].gravitationalAcceleration

        if gravitationalAcceleration == nil then
            gravitationalAcceleration = 183
        end

        local t4 = {
            radius = 0,
            gravityMultiplier = 1,
            id = p4.projectileRefId,
            projectileType = p4.projectileType,
            shooter = p4.shooter,
            position = p4.position,
            velocity = p4.initialVelocity,
            startTime = p4.startTime,
            gravitationalAcceleration = gravitationalAcceleration
        }

        p2.activeVisuals[p4.projectileRefId] = {
            data = t4,
            model = v4
        }
    end)
    default2.Client:Get("QuickCastBulletHit"):Connect(function(p5) -- line: 91
        -- upvalues: p2 (copy)
        p2:destroyVisual(p5.id)
    end)
end

function self.fireLocalProjectile(p6, p7, p8, p9) -- line: 95
    -- upvalues: KnitClient (copy), Players (copy), Workspace (copy), ProjectileMeta (copy), default2 (copy), IdUtil (copy), ProjectileHandler (copy)
    if p6.cooldown > Workspace:GetServerTimeNow() then
        return nil
    end

    p6.cooldown = Workspace:GetServerTimeNow() + 0.08

    local v5 = ProjectileMeta[p7]
    local v6 = IdUtil.generateId(8)
    local v7 = KnitClient.Controllers.DefaultProjectileSourceController:getProjectileHandler()
    local v8 = if v7 == nil then v7 else v7.inputInfo
    local v9 = if v7 == nil then v7 else v7.targetPoint
    local CurrentCamera, v10

    if p9 then
        CurrentCamera = Workspace.CurrentCamera

        if CurrentCamera ~= nil then
            CurrentCamera = CurrentCamera.ViewportSize / 2 - Vector2.new(0, game:GetService("GuiService"):GetGuiInset().Y / 2)
        end
    else
        CurrentCamera = if v7 ~= nil then v7.lockedAimPoint else v7
        v10 = if v7 ~= nil then v7.startAtCenterOfCamera else v7
    end

    local v11 = ProjectileHandler.new(1, 1, p7, v8, v9, Vector3.new(0, 0, 0), 0, CurrentCamera, nil, v10)
    local v12 = KnitClient.Controllers.ProjectileController:calculateImportantLaunchValues(v11, false, p8)

    if not v12 then
        return nil
    end

    local t5 = {
        radius = 0,
        gravityMultiplier = 1,
        id = v6,
        projectileType = p7,
        shooter = Players.LocalPlayer,
        position = v12.positionFrom,
        velocity = v12.initialVelocity,
        startTime = Workspace:GetServerTimeNow()
    }
    local gravitationalAcceleration = v5.gravitationalAcceleration

    t5.gravitationalAcceleration = if gravitationalAcceleration == nil then 183 else gravitationalAcceleration
    default2.Client:Get("FireQuickCastBullet"):SendToServer({
        id = v6,
        projectileType = p7,
        fromPosition = v12.positionFrom,
        velocity = v12.initialVelocity,
        fireTime = Workspace:GetServerTimeNow()
    })

    local v13 = p6.modelPools[t5.projectileType]

    if not v13 then
        v13 = p6:createModelPool(t5.projectileType)

        if not v13 then
            return nil
        end

        p6.modelPools[t5.projectileType] = v13
    end

    local v14 = v13:getModel()
    local position, position2, velocity = t5.position, t5.position, t5.velocity

    v14:PivotTo(CFrame.new(position, position2 + velocity))
    p6.activeVisuals[t5.id] = {
        data = t5,
        model = v14
    }
end

function self.renderStep(p10, p11) -- line: 199
    -- upvalues: ProjectileMeta (copy)
    for _, v15 in p10.activeVisuals do
        local data = v15.data
        local v16 = ProjectileMeta[v15.data.projectileType]
        local v17 = data.velocity * p11
        local velocity = data.velocity
        local gravitationalAcceleration = v16.gravitationalAcceleration

        if gravitationalAcceleration == nil then
            gravitationalAcceleration = 183
        end

        data.velocity = velocity + Vector3.new(0, -(gravitationalAcceleration * data.gravityMultiplier) * p11, 0)
        data.position += v17

        local model = v15.model
        local position, position2, velocity2 = data.position, data.position, data.velocity

        model:PivotTo(CFrame.new(position, position2 + velocity2))
    end
end

function self.destroyVisual(p12, p13) -- line: 225
    local v19 = p12.activeVisuals[p13]

    if not v19 then
        return
    end

    local v20 = p12.modelPools[v19.data.projectileType]

    if v20 then
        v20:returnModel(v19.model)
    else
        v19.model:Destroy()
    end

    p12.activeVisuals[p13] = nil
end

function self.createModelPool(_, p15) -- line: 243
    -- upvalues: default (copy), ReplicatedStorage (copy), QuickCastBulletPool (copy)
    local v21 = ReplicatedStorage:WaitForChild("Assets", 10)

    if not v21 then
        default.Warn("[QuickCastBulletController] Timed out waiting for ReplicatedStorage.Assets")

        return nil
    end

    local v22 = v21:WaitForChild("Projectiles", 3)

    if not v22 then
        default.Warn("[QuickCastBulletController] Timed out waiting for ReplicatedStorage.Assets.Projectiles")

        return nil
    end

    local v23 = v22:WaitForChild(p15, 3)

    if v23 then
        return QuickCastBulletPool.new(v23)
    end

    default.Warn("[QuickCastBulletController] Timed out waiting for projectile model \"" .. p15 .. "\"")

    return nil
end

KnitClient.CreateController(self.new())

return nil
