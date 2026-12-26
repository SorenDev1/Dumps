-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local FishGroup = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit", "fisherman", "fisherman-drops").FishGroup
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent, "kit", "base-kit-controller").BaseKitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "FishermanKitController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 25
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 29
    -- upvalues: AnimationType (copy), BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.FISHERMAN, {
        animations = {
            AnimationType.FISHING_ROD_CAST,
            AnimationType.FISHING_ROD_CATCH_FAIL,
            AnimationType.FISHING_ROD_CATCH_SUCCESS,
            AnimationType.FISHING_ROD_IDLE,
            AnimationType.FISHING_ROD_PULLING
        }
    })
    p1.Name = "FishermanKitController"
    p1.groupMap = {}
end

function self.KnitStart(p2) -- line: 36
    -- upvalues: default (copy), BaseKitController (copy)
    BaseKitController.KnitStart(p2)
    default.Client:Get("FishGroupSpawn"):Connect(function(p3) -- line: 38
        -- upvalues: p2 (copy)
        p2:createFishGroupVisual(p3.position, p3.tier)
    end)
    default.Client:Get("FishGroupDespawn"):Connect(function(p4) -- line: 41
        -- upvalues: p2 (copy)
        local v3 = p2.groupMap[p4.position]

        if v3 ~= nil then
            v3:Destroy()
        end

        p2.groupMap[p4.position] = nil
    end)
end

function self.onKitLocalActivated(_, _) -- line: 54
end

function self.onKitLocalDeactivated(_) -- line: 56
end

function self.onKitReplicationActivated(_, _) -- line: 58
end

function self.onKitReplicationDeactivated(_) -- line: 60
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 62
end

function self.onAbilityUsed(_, _, _) -- line: 64
end

function self.createFishGroupVisual(p17, p18, p19) -- line: 66
    -- upvalues: KnitClient (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), BedwarsKitSkinMeta (copy), FishGroup (copy)
    local FishPondOne = ReplicatedStorage.Assets.Effects.FishPondOne
    local fisherman = BedwarsKitSkinMeta[KnitClient.Controllers.KitController:getKitSkin(Players.LocalPlayer)].fisherman
    local v5 = if not (if fisherman == nil then fisherman else fisherman.tier_one_pond) then FishPondOne elseif fisherman == nil then fisherman else fisherman.tier_one_pond
    local clone = (if p19 ~= FishGroup.PURPLE then v5 elseif if fisherman == nil then fisherman else fisherman.tier_two_pond then fisherman.tier_two_pond else ReplicatedStorage.Assets.Effects.FishPondTwo):Clone()

    clone:PivotTo(CFrame.new(p18) * CFrame.Angles(0, 0, 1.5707963267948966))
    clone.Parent = Workspace

    local PrimaryPart = clone.PrimaryPart

    p17.groupMap[p18] = clone
    p17:spawnSwimmingFish(PrimaryPart, p19)
end

function self.getRandomPointInCylinder(_, p21) -- line: 104
    local X = p21.X
    local v6 = p21.Y / 2
    local v8 = math.max(1, X - 4)
    local v10 = math.max(1, v6 - 2)
    local v11 = (math.random() - 0.5) * v8
    local v13 = v10 * math.sqrt((math.random()))
    local v14 = math.random() * 3.141592653589793 * 2

    return (Vector3.new(v11, v13 * math.cos(v14), v13 * math.sin(v14)))
end

function self.spawnSwimmingFish(p22, p23, p24) -- line: 122
    -- upvalues: ReplicatedStorage (copy), RunService (copy), FishGroup (copy)
    local Fisherman = ReplicatedStorage.Assets.Misc.Fisherman
    local Children = Fisherman:GetChildren()

    if #Children == 0 then
        return nil
    end

    local function v17(p25) -- line: 129
        return p25.Name ~= "shark"
    end

    local t4 = {}
    local n1 = 0

    for v18, v19 in Children do
        local _ = v18 - 1

        if v19.Name ~= "shark" == true then
            n1 += 1
            t4[n1] = v19
        end
    end

    local v20 = math.random(4, 8)
    local t5 = {}
    local v21 = false
    local n2 = 0

    while true do
        if v21 then
            n2 += 1
        else
            v21 = true
        end

        if n2 < v20 then
            local clone = t4[math.random(0, #t4 - 1) + 1]:Clone()

            clone.PivotOffset = CFrame.Angles(0, 1.5707963267948966, 0)
            clone.Anchored = true
            clone.CanCollide = false
            clone.Parent = p23
            table.insert(t5, {
                part = clone,
                currentLocalPos = p22:getRandomPointInCylinder(p23.Size),
                targetLocalPos = p22:getRandomPointInCylinder(p23.Size),
                speed = math.random(40, 80) / 10,
                turnSpeed = math.random(15, 30) / 10
            })
            continue
        end

        break
    end

    if p24 == FishGroup.PURPLE then
        local shark = Fisherman:FindFirstChild("shark")

        if shark then
            local clone = shark:Clone()

            clone.PivotOffset = CFrame.Angles(0, -1.5707963267948966, 0)
            clone.Anchored = true
            clone.CanCollide = false
            clone.Parent = p23
            table.insert(t5, {
                part = clone,
                currentLocalPos = p22:getRandomPointInCylinder(p23.Size),
                targetLocalPos = p22:getRandomPointInCylinder(p23.Size),
                speed = math.random(40, 80) / 10,
                turnSpeed = math.random(15, 30) / 10
            })
        end
    end

    local connection

    connection = RunService.Heartbeat:Connect(function(p26) -- line: 196
        -- upvalues: p22 (copy), p23 (copy), t5 (copy), connection (ref)
        if not p23.Parent then
            connection:Disconnect()

            return nil
        end

        for _, v22 in t5 do
            if (v22.targetLocalPos - v22.currentLocalPos).Magnitude < 2 then
                v22.targetLocalPos = p22:getRandomPointInCylinder(p23.Size)
                v22.speed = math.random(40, 80) / 10
            end

            local Unit = (v22.targetLocalPos - v22.currentLocalPos).Unit

            v22.currentLocalPos += Unit * (v22.speed * p26)

            local v23 = p23.CFrame:PointToWorldSpace(v22.currentLocalPos)
            local v24 = p23.CFrame:PointToWorldSpace(v22.currentLocalPos + Unit)
            local v25 = CFrame.new(v23, v24)

            v22.part:PivotTo(v25)
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
