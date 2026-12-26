-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit", "jellyfish", "jellyfish-kit-util")
local EnemyJellyfishColors, JellyfishBalance, JellyfishParts, JellyfishPlacement = v2.EnemyJellyfishColors, v2.JellyfishBalance, v2.JellyfishParts, v2.JellyfishPlacement
local SelfJellyfishColors, TeamJellyfishColors = v2.SelfJellyfishColors, v2.TeamJellyfishColors
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 29
        return "JellyfishHandItemController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 35
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 39
    -- upvalues: Maid (copy), Workspace (copy), HandKnitController (copy), default (copy)
    HandKnitController.constructor(p1)
    p1.Name = "JellyfishHandItemController"
    p1.maid = Maid.new()
    p1.camera = Workspace.CurrentCamera
    p1.targetPosition = nil
    p1.requestPlaceJellyfishRemote = default.Client:Get("RequestPlaceJellyfish")
end

function self.KnitStart(p2) -- line: 47
    -- upvalues: ClientSyncEvents (copy), HandKnitController (copy), ItemType (copy)
    HandKnitController.KnitStart(p2)
    ClientSyncEvents.PlaceBlock:connect(function(p3) -- line: 49
        -- upvalues: p2 (copy), ItemType (copy)
        if p3.blockType == ItemType.JELLYFISH_BLOCK_SNAPPING then
            p3:setCancelled(true)
            p2:requestPlaceJellyfish()
        end
    end)
end

function self.enableHandHighlight(p4) -- line: 56
    -- upvalues: DeviceUtil (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), JellyfishBalance (copy)
    local clone = ReplicatedStorage.Assets.Misc.JellyfishIndicator2:Clone()

    clone.Parent = Workspace
    p4.maid:GiveTask(clone)

    local function v5() -- line: 60
        -- upvalues: clone (copy)
        local Children = clone:GetChildren()

        local function v6(p5) -- line: 62
            if p5:IsA("MeshPart") then
                p5.LocalTransparencyModifier = 1
            end
        end

        for v7, v8 in Children do
            local _ = v7 - 1

            if v8:IsA("MeshPart") then
                v8.LocalTransparencyModifier = 1
            end
        end
    end

    local function v9() -- line: 71
        -- upvalues: clone (copy)
        local Children = clone:GetChildren()

        local function v10(p6) -- line: 73
            if p6:IsA("MeshPart") then
                p6.LocalTransparencyModifier = 0
            end
        end

        for v11, v12 in Children do
            local _ = v11 - 1

            if v12:IsA("MeshPart") then
                v12.LocalTransparencyModifier = 0
            end
        end
    end

    p4.maid:GiveTask(RunService.Heartbeat:Connect(function(_) -- line: 82
        -- upvalues: p4 (copy), clone (copy), v5 (copy), v9 (copy), DeviceUtil (copy), Players (copy), JellyfishBalance (copy)
        if p4:isEnabled() and p4.camera then
            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character = Character:GetPivot().Position
            end

            if Character then
                local UnitRay = Players.LocalPlayer:GetMouse().UnitRay
                local v13 = if DeviceUtil.isMobileControls() then p4.camera.CFrame.LookVector.Unit else UnitRay.Direction
                local v14 = p4:getSnappedPositionAboveBlock(p4.camera.CFrame.Position, v13, JellyfishBalance.DistancePlayerCanPlaceJellyfish * 1.5, Character)

                if v14 ~= nil then
                    v14 += JellyfishBalance.DistanceFromGround
                end

                if v14 then
                    if (v14 - Character).Magnitude > JellyfishBalance.DistancePlayerCanPlaceJellyfish or p4:jellyfishExistsAtLocation(v14) then
                        p4.targetPosition = nil
                        v5()

                        return nil
                    end

                    p4.targetPosition = v14

                    local v15 = p4:checkIndicatorPosition(v14)

                    p4:recolorJellyfishIndicator(clone, v15[1], v15[2])
                    v9()

                    local v18 = Vector3.new(p4.camera.CFrame.Position.X, p4.targetPosition.Y, p4.camera.CFrame.Position.Z)

                    clone:PivotTo(CFrame.lookAt(p4.targetPosition, v18) * CFrame.Angles(0, 3.141592653589793, 0))

                    return
                end

                p4.targetPosition = nil
                v5()
            end

            return nil
        end

        clone:Destroy()
        p4.maid:DoCleaning()

        return nil
    end))
end

function self.jellyfishExistsAtLocation(_, p9) -- line: 133
    -- upvalues: CollectionService (copy), Players (copy)
    local jellyfish = CollectionService:GetTagged("jellyfish")

    local function v19(p10) -- line: 135
        -- upvalues: Players (copy)
        return Players.LocalPlayer.UserId == p10:GetAttribute("PlacedByUserId")
    end

    local t4 = {}
    local n1 = 0

    for v20, v21 in jellyfish do
        local _ = v20 - 1

        if Players.LocalPlayer.UserId == v21:GetAttribute("PlacedByUserId") == true then
            n1 += 1
            t4[n1] = v21
        end
    end

    for v22, v23 in t4 do
        local _ = v22 - 1

        if v23:GetAttribute("CenteredPosition") == p9 == true then
            return v23
        end
    end

    return nil
end

function self.checkIndicatorPosition(_, p12) -- line: 163
    -- upvalues: CollectionService (copy), Players (copy), JellyfishBalance (copy), JellyfishPlacement (copy)
    local jellyfish = CollectionService:GetTagged("jellyfish")

    local function v24(p13) -- line: 165
        -- upvalues: Players (copy)
        return Players.LocalPlayer.UserId == p13:GetAttribute("PlacedByUserId")
    end

    local t5 = {}
    local n2 = 0

    for v25, v26 in jellyfish do
        local _ = v25 - 1

        if Players.LocalPlayer.UserId == v26:GetAttribute("PlacedByUserId") == true then
            n2 += 1
            t5[n2] = v26
        end
    end

    local v27

    for v28, v29 in t5 do
        local _ = v28 - 1

        if (v29:GetAttribute("CenteredPosition") - p12).Magnitude < JellyfishBalance.JellyfishMinDistance == true then
            v27 = v29
            break
        end

        v27 = nil
    end

    local v30 = v27 == nil and not JellyfishPlacement.jellyfishHasBlockOverlap(p12)
    local v31

    for v32, v33 in t5 do
        local _ = v32 - 1

        if (v33:GetAttribute("CenteredPosition") - p12).Magnitude < JellyfishBalance.MaxReplicationRadius == true then
            v31 = v33
            break
        end

        v31 = nil
    end

    return {
        v30,
        v31 ~= nil
    }
end

function self.recolorJellyfishIndicator(_, p15, p16, p17) -- line: 215
    -- upvalues: v1 (copy), EnemyJellyfishColors (copy), JellyfishParts (copy), SelfJellyfishColors (copy), TeamJellyfishColors (copy)
    local v34 = if p16 and p17 then SelfJellyfishColors elseif p17 or not p16 then EnemyJellyfishColors else TeamJellyfishColors
    local v35 = v1.keys(JellyfishParts)

    for v36, descendant in (p15:GetDescendants()) do
        local _ = v36 - 1
        local MeshPart = descendant:IsA("MeshPart")

        if MeshPart then
            local Name = descendant.Name

            MeshPart = table.find(v35, Name) ~= nil
        end

        if MeshPart then
            descendant.Color = v34[descendant.Name]
        end
    end
end

function self.getSnappedPositionAboveBlock(_, p19, p20, p21, p22) -- line: 233
    -- upvalues: BlockEngine (copy), CollectionService (copy), JellyfishBalance (copy)
    local v37 = RaycastParams.new()

    v37.FilterType = Enum.RaycastFilterType.Include
    v37.FilterDescendantsInstances = CollectionService:GetTagged("block")

    local v38 = BlockEngine:serverRaycast(p19, p20 * p21, v37)

    return if v38 and not ((p22 - v38.Position).Magnitude > JellyfishBalance.DistancePlayerCanPlaceJellyfish) then BlockEngine:getWorldPosition(BlockEngine:snapPosition(BlockEngine:getBlockPosition(v38.Position))) else nil
end

function self.requestPlaceJellyfish(p23) -- line: 253
    -- upvalues: Players (copy), JellyfishBalance (copy)
    if p23.targetPosition == nil then
        return nil
    end

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:GetPivot().Position
    end

    if not Character then
        return nil
    end

    if (p23.targetPosition - Character).Magnitude > JellyfishBalance.DistancePlayerCanPlaceJellyfish then
        return false
    end

    p23.requestPlaceJellyfishRemote:CallServer(p23.targetPosition)
end

function self.onEnable(p24, _, _) -- line: 270
    p24:enableHandHighlight()
end

function self.onDisable(p27) -- line: 273
    p27.maid:DoCleaning()
end

function self.isRelevantItem(_, p29) -- line: 276
    -- upvalues: ItemType (copy)
    return p29.itemType == ItemType.JELLYFISH
end

KnitClient.CreateController(self.new())

return nil
