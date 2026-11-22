-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local GameQueryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").GameQueryUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, Workspace = services.CollectionService, services.Players, services.Workspace
local ProjectileHandler = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "combat", "projectile", "projectile-handler").ProjectileHandler
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local TurretId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "turret", "turret-id").TurretId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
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

function self.constructor(p1) -- line: 33
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "AutoTurretController"
    p1.turret = nil
    p1.lastShotTime = 0
    p1.turrets = {}
    p1.turretSet = {}
end

function self.KnitStart(p2) -- line: 41
    -- upvalues: default (copy), CollectionService (copy), Players (copy), KnitController (copy), TurretId (copy), default2 (copy)
    KnitController.KnitStart(p2)
    CollectionService:GetInstanceAddedSignal(TurretId.AUTO_TURRET):Connect(function(p3) -- line: 43
        -- upvalues: p2 (copy), default (copy), Players (copy), default2 (copy)
        if p3:GetAttribute("PlacedByUserId") ~= Players.LocalPlayer.UserId then
            return
        end

        table.insert(p2.turrets, p3)
        p2.turretSet[p3] = true

        local v3

        task.spawn(function() -- line: 53
            -- upvalues: p3 (copy), v3 (ref), p2 (copy), default (copy), Players (copy), default2 (copy)
            while true do
                local v4 = task.wait(1)

                if v4 == 0 then
                    break
                end

                local v5 = true

                if v4 ~= v4 or not v4 or p2.turretSet[p3] == nil then
                elseif p3 then
                    if v3 == nil or not p2:validateTarget(p3, v3) then
                        v3 = p2:findTarget(p3)
                    end

                    v5 = false
                end

                if v5 then
                    break
                end

                if v3 then
                    local v6 = v3

                    if v6 ~= nil then
                        v6 = v6:getInstance().PrimaryPart

                        if v6 ~= nil then
                            v6 = v6.Position
                        end
                    end

                    local v7 = p3:WaitForChild("Rotate", 3)

                    if v7 then
                        if v6 then
                            v7.CFrame = CFrame.lookAt(v7.Position, v6)
                            default2.Client:Get("AutoTurretFired"):SendToServer({
                                turret = p3,
                                targetPosition = v6
                            })
                        end

                        p2:fire(Players.LocalPlayer, p3, v3)
                    else
                        default.Warn("AutoTurretController: \"Rotate\" did not appear under " .. p3:GetFullName())
                    end
                end
            end
        end)
    end)
    CollectionService:GetInstanceRemovedSignal(TurretId.AUTO_TURRET):Connect(function(p4) -- line: 92
        -- upvalues: p2 (copy)
        p2.turretSet[p4] = nil
    end)
    default2.Client:Get("angleChanged"):Connect(function(p5) -- line: 97
        -- upvalues: default (copy)
        if not p5.targetPosition or not p5.turret then
            return nil
        end

        local v9 = p5.turret:WaitForChild("Rotate", 3)

        if v9 then
            v9.CFrame = CFrame.lookAt(v9.Position, p5.targetPosition)

            return
        end

        default.Warn("AutoTurretController: \"Rotate\" did not appear under " .. p5.turret:GetFullName())

        return nil
    end)
end

function self.fire(_, _, p8, p9) -- line: 109
    -- upvalues: KnitClient2 (copy), Workspace (copy), ProjectileHandler (copy), getItemMeta (copy), ItemType (copy)
    if not p8:IsDescendantOf(Workspace) then
        return nil
    end

    local block = getItemMeta(ItemType.AUTO_TURRET).block

    if block ~= nil then
        block = block.projectileSource
    end

    if not (block and p9) then
        return nil
    end

    local v10 = ProjectileHandler.new(1, 1, "autoTurretBullet", nil, p9:getInstance():GetPrimaryPartCFrame().Position, (Vector3.new(0, 0, 0)))

    KnitClient2.Controllers.ProjectileController:launchProjectile(ItemType.AUTO_TURRET, nil, v10, p8, block)
end

function self.findTarget(p10, p11) -- line: 124
    -- upvalues: Players (copy), GameWorldUtil (copy)
    local v11 = GameWorldUtil.getEntitiesWithinRadius(p11.Position, 50)

    if #v11 == 0 then
        return nil
    end

    local v12

    for _, v13 in v11 do
        if not Players:GetPlayerFromCharacter(v13:getInstance()) then
            if p10:validateTarget(p11, v13) then
                return v13
            end

            v12 = v13
        end
    end

    return v12
end

function self.validateTarget(p12, p13, p14) -- line: 141
    if not p12:canSee(p13, p14) or not p14 or (if p14 == nil then p14 else p14:isDead()) then
        return false
    end

    return not ((p14:getInstance():GetPrimaryPartCFrame().Position - p13.Position).Magnitude > 50)
end

function self.canSee(_, p16, p17) -- line: 163
    -- upvalues: GameQueryUtil (copy)
    if not p17 then
        return false
    end

    local function getBottomPosition(p18) -- line: 168
        local Humanoid = p18:FindFirstChildWhichIsA("Humanoid")

        return if p18.PrimaryPart and Humanoid then p18.PrimaryPart.Position + Vector3.new(0, -1 * (Humanoid.HipHeight + p18.PrimaryPart.Size.Y / 2), 0) else nil
    end

    local v15 = p16.Position - Vector3.new(0, 1.5, 0)
    local v16 = p17:getInstance()
    local Humanoid = v16:FindFirstChildWhichIsA("Humanoid")
    local v17 = if v16.PrimaryPart and Humanoid then v16.PrimaryPart.Position + Vector3.new(0, -1 * (Humanoid.HipHeight + v16.PrimaryPart.Size.Y / 2), 0) else nil

    if not (v15 and v17) then
        return false
    end

    local v19 = v15 + Vector3.new(0, 4, 0)
    local v20 = v17 + Vector3.new(0, 4, 0)

    local function isRayBlocked(p19, p20, p21) -- line: 191
        -- upvalues: GameQueryUtil (copy)
        local v21 = RaycastParams.new()

        v21.FilterDescendantsInstances = p21
        v21.FilterType = Enum.RaycastFilterType.Blacklist

        return GameQueryUtil:raycast(p19, p20 - p19, v21) ~= nil
    end

    local function isLineSegmentBlocked(p22, p23, p24) -- line: 201
        -- upvalues: GameQueryUtil (copy)
        local v22 = RaycastParams.new()

        v22.FilterDescendantsInstances = p24
        v22.FilterType = Enum.RaycastFilterType.Blacklist

        local v23 = GameQueryUtil:raycast(p22, p23 - p22, v22) ~= nil

        if not v23 then
            local v24 = RaycastParams.new()

            v24.FilterDescendantsInstances = p24
            v24.FilterType = Enum.RaycastFilterType.Blacklist
            v23 = GameQueryUtil:raycast(p23, p22 - p23, v24) ~= nil
        end

        return v23
    end

    local t4 = {
        p16,
        p17:getInstance()
    }
    local v25 = RaycastParams.new()

    v25.FilterDescendantsInstances = t4
    v25.FilterType = Enum.RaycastFilterType.Blacklist

    local v26 = GameQueryUtil:raycast(v15, v17 - v15, v25) ~= nil

    if not v26 then
        local v27 = RaycastParams.new()

        v27.FilterDescendantsInstances = t4
        v27.FilterType = Enum.RaycastFilterType.Blacklist
        v26 = GameQueryUtil:raycast(v17, v15 - v17, v27) ~= nil
    end

    local v28 = not v26

    if v28 then
        return v28
    end

    local v29 = RaycastParams.new()

    v29.FilterDescendantsInstances = t4
    v29.FilterType = Enum.RaycastFilterType.Blacklist

    local v30 = GameQueryUtil:raycast(v19, v20 - v19, v29) ~= nil

    if not v30 then
        local v31 = RaycastParams.new()

        v31.FilterDescendantsInstances = t4
        v31.FilterType = Enum.RaycastFilterType.Blacklist
        v30 = GameQueryUtil:raycast(v20, v19 - v20, v31) ~= nil
    end

    local v32 = not v30

    if v32 then
        return v32
    end

    local v33 = (v15 + v19) / 2
    local v34 = (v17 + v20) / 2
    local v35 = RaycastParams.new()

    v35.FilterDescendantsInstances = t4
    v35.FilterType = Enum.RaycastFilterType.Blacklist

    local v36 = GameQueryUtil:raycast(v33, v34 - v33, v35) ~= nil

    if not v36 then
        local v37 = RaycastParams.new()

        v37.FilterDescendantsInstances = t4
        v37.FilterType = Enum.RaycastFilterType.Blacklist
        v36 = GameQueryUtil:raycast(v34, v33 - v34, v37) ~= nil
    end

    return not v36
end

KnitClient.CreateController(self.new())

return nil
