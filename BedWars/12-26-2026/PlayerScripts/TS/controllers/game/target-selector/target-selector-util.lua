-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ConstantManager, GameQueryUtil = out.ConstantManager, out.GameQueryUtil
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local PlayerEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "player-entity").PlayerEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local GameWorldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "game-world-util").GameWorldUtil
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.TEAMMATES = 0
t1[0] = "TEAMMATES"
self.ENEMY = 1
t1[1] = "ENEMY"
self.ALL = 2
t1[2] = "ALL"
self.ENTITY = 3
t1[3] = "ENTITY"

local v2 = ConstantManager.registerConstants(script, {
    RayDistance = 60,
    Origin = 30
})
local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 39
        return "TargetSelector"
    end
})

self2.__index = self2

function self2.new(...) -- line: 44
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(_) -- line: 48
end

function self2.enableTargetSelector(p2, p3, p4) -- line: 50
    -- upvalues: RuntimeLib (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), PlayerEntity (copy), EntityUtil (copy), v2 (copy)
    p2.maid:DoCleaning()
    p2.targetBillboard = ReplicatedStorage.Assets.Misc.TargetSelectorBillboard:Clone()
    p2.maid:GiveTask(p2.targetBillboard)
    p2.maid:GiveTask(RunService.Heartbeat:Connect(function() -- line: 54
        -- upvalues: p2 (copy), p3 (copy), p4 (copy), RuntimeLib (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), ClientSyncEvents (copy), PlayerEntity (copy), EntityUtil (copy), v2 (copy)
        local CurrentCamera = Workspace.CurrentCamera

        if CurrentCamera ~= nil then
            CurrentCamera = CurrentCamera.CFrame
        end

        if not (CurrentCamera and EntityUtil:getLocalPlayerEntity()) then
            p2:removeTarget()

            return nil
        end

        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character.PrimaryPart

            if Character ~= nil then
                Character = Character.Position
            end
        end

        if not Character then
            return nil
        end

        local v5 = p4

        if p4 ~= nil then
            v5 = p4.overrideOriginDistance
        end

        if v5 == nil then
            v5 = v2.Origin
        end

        local v7 = CurrentCamera * Vector3.new(0, 0, -1 * v5)
        local v8 = p2:getTargets(p3, (v7 - Character).Magnitude, v7)
        local Unit = Ray.new(CurrentCamera.Position, CurrentCamera.LookVector).Unit
        local n1 = 1e999
        local v9

        for _, v10 in v8 do
            if RuntimeLib.instanceof(v10, PlayerEntity) then
                local v11 = v10:getPlayer()

                if v11 ~= nil then
                    v11 = v11:HasTag("PlayerHidden")
                end

                if not v11 then
                    local PrimaryPart = v10:getInstance().PrimaryPart

                    if PrimaryPart then
                        local PrimaryPartPosition = PrimaryPart.Position
                        local v12 = Unit:ClosestPoint(PrimaryPartPosition)
                        local Magnitude = (PrimaryPartPosition - v12).Magnitude

                        if not (v2.RayDistance < Magnitude) then
                            local v13 = p4

                            if p4 ~= nil then
                                v13 = p4.distance
                            end

                            if v13 ~= 0 and v13 == v13 and v13 then
                                v13 = (Character - PrimaryPartPosition).Magnitude > p4.distance
                            end

                            if v13 == 0 or v13 ~= v13 or not v13 then
                                local v14 = p4

                                if p4 ~= nil then
                                    v14 = p4.requireSight
                                end

                                if not v14 or p2:canSee(v10) then
                                    local v15 = p4

                                    if p4 ~= nil then
                                        v15 = p4.callback
                                    end

                                    if not v15 or p4.callback(v10) then
                                        local v16 = p4

                                        if p4 ~= nil then
                                            v16 = p4.positionDistanceOnly
                                        end

                                        if v16 then
                                            local Magnitude = (PrimaryPartPosition - Character).Magnitude

                                            if Magnitude < n1 then
                                                v9 = v10
                                                n1 = Magnitude
                                            end
                                        else
                                            local v17 = Magnitude + (Unit.Origin - v12).Magnitude / 3

                                            if v17 < n1 then
                                                v9 = v10
                                                n1 = v17
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            else
                local PrimaryPart = v10:getInstance().PrimaryPart

                if PrimaryPart then
                    local PrimaryPartPosition = PrimaryPart.Position
                    local v18 = Unit:ClosestPoint(PrimaryPartPosition)
                    local Magnitude = (PrimaryPartPosition - v18).Magnitude

                    if not (v2.RayDistance < Magnitude) then
                        local v19 = p4

                        if p4 ~= nil then
                            v19 = p4.distance
                        end

                        if v19 ~= 0 and v19 == v19 and v19 then
                            v19 = (Character - PrimaryPartPosition).Magnitude > p4.distance
                        end

                        if v19 == 0 or v19 ~= v19 or not v19 then
                            local v20 = p4

                            if p4 ~= nil then
                                v20 = p4.requireSight
                            end

                            if not v20 or p2:canSee(v10) then
                                local v21 = p4

                                if p4 ~= nil then
                                    v21 = p4.callback
                                end

                                if not v21 or p4.callback(v10) then
                                    local v22 = p4

                                    if p4 ~= nil then
                                        v22 = p4.positionDistanceOnly
                                    end

                                    if v22 then
                                        local Magnitude = (PrimaryPartPosition - Character).Magnitude

                                        if Magnitude < n1 then
                                            v9 = v10
                                            n1 = Magnitude
                                        end
                                    else
                                        local v23 = Magnitude + (Unit.Origin - v18).Magnitude / 3

                                        if v23 < n1 then
                                            v9 = v10
                                            n1 = v23
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end

        local v24 = true

        if p2.target == v9 then
            v24 = false
        else
            p2:removeTarget()

            if v9 and v9:getInstance().PrimaryPart then
                local v25 = Color3.fromRGB(255, 0, 0)
                local v26 = EntityUtil:getLocalPlayerEntity()

                if not v26 then
                    return nil
                end

                local v27 = if v9:canAttack(v26) then v25 else Color3.fromRGB(0, 255, 13)

                if not p2.targetBillboard then
                    p2.targetBillboard = ReplicatedStorage.Assets.Misc.TargetSelectorBillboard:Clone()
                end

                p2.targetBillboard.Adornee = v9:getInstance()
                p2.targetBillboard.ResetOnSpawn = false
                p2.targetBillboard.Parent = Players.LocalPlayer:WaitForChild("PlayerGui", 5)
                p2.targetBillboard.Enabled = true

                if not p2.customBillboard then
                    p2.targetBillboard.ImageLabel.ImageColor3 = v27
                end
            end
        end

        p2.target = v9

        if v24 then
            ClientSyncEvents.NewSelectorTarget:fire(v9)
        end
    end))
end

function self2.getBillboard(p5) -- line: 202
    return p5.targetBillboard
end

function self2.setCustomBillboard(p6, p7) -- line: 205
    local targetBillboard = p6.targetBillboard

    if targetBillboard ~= nil then
        targetBillboard:Destroy()
    end

    p6.targetBillboard = p7
    p6.maid:GiveTask(p7)
    p6.customBillboard = true
end

function self2.removeCustomBillboard(p8) -- line: 214
    local targetBillboard = p8.targetBillboard

    if targetBillboard ~= nil then
        targetBillboard:Destroy()
    end

    p8.targetBillboard = nil
    p8.customBillboard = false
end

function self2.setTargetIcon(p9, p10) -- line: 222
    if p9.targetBillboard then
        p9.targetBillboard.ImageLabel.Image = p10
    end
end

function self2.disableTargetSelector(p11) -- line: 227
    p11:removeTarget()
    p11.maid:DoCleaning()
    p11.targetBillboard = nil
end

function self2.getTargets(_, p13, p14, p15) -- line: 232
    -- upvalues: RuntimeLib (copy), Players (copy), PlayerEntity (copy), EntityUtil (copy), GameWorldUtil (copy), self (copy)
    local t7 = {}
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    local v28 = EntityUtil:getLocalPlayerEntity()

    if Character then
        for _, v29 in GameWorldUtil.getEntitiesWithinRadius(p15, p14) do
            if not RuntimeLib.instanceof(v29, PlayerEntity) or v29:getPlayer() ~= Players.LocalPlayer then
                local PrimaryPart = v29:getInstance().PrimaryPart

                if PrimaryPart ~= nil then
                    PrimaryPart = PrimaryPart.Position
                end

                if PrimaryPart then
                    local v37 = if p14 == 0 then p14 elseif p14 == p14 and p14 then p15 and p14 < (p15 - PrimaryPart).Magnitude else p14

                    if v37 == 0 then
                        if p13 == self.ALL or p13 == self.TEAMMATES and RuntimeLib.instanceof(v29, PlayerEntity) and Players.LocalPlayer.Team == v29:getPlayer().Team then
                            table.insert(t7, v29)
                        elseif p13 ~= self.ENEMY or not RuntimeLib.instanceof(v29, PlayerEntity) or Players.LocalPlayer.Team == v29:getPlayer().Team then
                            local v39 = p13 == self.ENTITY and (if v28 ~= nil then v28:canAttack(v29) else v28)

                            if v39 then
                                table.insert(t7, v29)
                            end
                        else
                            table.insert(t7, v29)
                        end
                    elseif v37 ~= v37 or not v37 then
                        if p13 == self.ALL or p13 == self.TEAMMATES and RuntimeLib.instanceof(v29, PlayerEntity) and Players.LocalPlayer.Team == v29:getPlayer().Team then
                            table.insert(t7, v29)
                        elseif p13 ~= self.ENEMY or not RuntimeLib.instanceof(v29, PlayerEntity) or Players.LocalPlayer.Team == v29:getPlayer().Team then
                            local v43 = p13 == self.ENTITY and (if v28 ~= nil then v28:canAttack(v29) else v28)

                            if v43 then
                                table.insert(t7, v29)
                            end
                        else
                            table.insert(t7, v29)
                        end
                    end
                end
            end
        end
    end

    return t7
end

function self2.getTargetEntity(p16) -- line: 292
    return p16.target
end

function self2.removeTarget(p17) -- line: 295
    p17.target = nil

    if p17.targetBillboard then
        p17.targetBillboard.Enabled = false
    end
end

function self2.canSee(_, p19) -- line: 301
    -- upvalues: GameQueryUtil (copy), CollectionService (copy), Players (copy)
    local Character = Players.LocalPlayer.Character

    if not Character or not p19 then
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

    local v44 = 5 * Humanoid

    local function getBottomPosition(p20) -- line: 323
        if not p20.PrimaryPart then
            return nil
        end

        local Humanoid = p20:FindFirstChildWhichIsA("Humanoid")
        local v45 = if Humanoid then Humanoid.HipHeight else 0

        return p20.PrimaryPart.Position + Vector3.new(0, -1 * (v45 + p20.PrimaryPart.Size.Y / 2), 0)
    end

    local v47

    if Character.PrimaryPart then
        local Humanoid = Character:FindFirstChildWhichIsA("Humanoid")
        local v48 = if Humanoid then Humanoid.HipHeight else 0

        v47 = Character.PrimaryPart.Position + Vector3.new(0, -1 * (v48 + Character.PrimaryPart.Size.Y / 2), 0)
    end

    local v50 = p19:getInstance()
    local v51

    if v50.PrimaryPart then
        local Humanoid = v50:FindFirstChildWhichIsA("Humanoid")
        local v52 = if Humanoid then Humanoid.HipHeight else 0

        v51 = v50.PrimaryPart.Position + Vector3.new(0, -1 * (v52 + v50.PrimaryPart.Size.Y / 2), 0)
    end

    if not (v47 and v51) then
        return false
    end

    local v54 = v47 + Vector3.new(0, v44, 0)
    local v55 = v51 + Vector3.new(0, v44, 0)

    local function isRayBlocked(p21, p22, p23) -- line: 345
        -- upvalues: GameQueryUtil (copy)
        local v56 = RaycastParams.new()

        v56.FilterDescendantsInstances = p23
        v56.FilterType = Enum.RaycastFilterType.Blacklist

        return GameQueryUtil:raycast(p21, p22 - p21, v56) ~= nil
    end

    local function isLineSegmentBlocked(p24, p25, p26) -- line: 356
        -- upvalues: GameQueryUtil (copy)
        local v57 = RaycastParams.new()

        v57.FilterDescendantsInstances = p26
        v57.FilterType = Enum.RaycastFilterType.Blacklist

        local v58 = GameQueryUtil:raycast(p24, p25 - p24, v57) ~= nil

        if not v58 then
            local v59 = RaycastParams.new()

            v59.FilterDescendantsInstances = p26
            v59.FilterType = Enum.RaycastFilterType.Blacklist
            v58 = GameQueryUtil:raycast(p25, p24 - p25, v59) ~= nil
        end

        return v58
    end

    local t8 = {
        Character,
        p19:getInstance()
    }
    local v60 = #t8
    local DontBlockSwordRaycast = CollectionService:GetTagged("DontBlockSwordRaycast")

    table.move(DontBlockSwordRaycast, 1, #DontBlockSwordRaycast, v60 + 1, t8)

    local v61 = RaycastParams.new()

    v61.FilterDescendantsInstances = t8
    v61.FilterType = Enum.RaycastFilterType.Blacklist

    local v62 = GameQueryUtil:raycast(v47, v51 - v47, v61) ~= nil

    if not v62 then
        local v63 = RaycastParams.new()

        v63.FilterDescendantsInstances = t8
        v63.FilterType = Enum.RaycastFilterType.Blacklist
        v62 = GameQueryUtil:raycast(v51, v47 - v51, v63) ~= nil
    end

    local v64 = not v62

    if v64 then
        return v64
    end

    local v65 = RaycastParams.new()

    v65.FilterDescendantsInstances = t8
    v65.FilterType = Enum.RaycastFilterType.Blacklist

    local v66 = GameQueryUtil:raycast(v54, v55 - v54, v65) ~= nil

    if not v66 then
        local v67 = RaycastParams.new()

        v67.FilterDescendantsInstances = t8
        v67.FilterType = Enum.RaycastFilterType.Blacklist
        v66 = GameQueryUtil:raycast(v55, v54 - v55, v67) ~= nil
    end

    local v68 = not v66

    if v68 then
        return v68
    end

    local v69 = (v47 + v54) / 2
    local v70 = (v51 + v55) / 2
    local v71 = RaycastParams.new()

    v71.FilterDescendantsInstances = t8
    v71.FilterType = Enum.RaycastFilterType.Blacklist

    local v72 = GameQueryUtil:raycast(v69, v70 - v69, v71) ~= nil

    if not v72 then
        local v73 = RaycastParams.new()

        v73.FilterDescendantsInstances = t8
        v73.FilterType = Enum.RaycastFilterType.Blacklist
        v72 = GameQueryUtil:raycast(v70, v69 - v70, v73) ~= nil
    end

    return not v72
end

self2.maid = Maid.new()

return {
    TargetType = self,
    TargetSelector = self2
}
