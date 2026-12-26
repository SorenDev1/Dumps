-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, TweenService = services.Players, services.ReplicatedStorage, services.RunService, services.TweenService
local Workspace = services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "mage", "mage-kit-util")
local MageElement, MageKitUtil = v1.MageElement, v1.MageKitUtil
local BannerConnection = ReplicatedStorage.Assets.Effects.BannerConnection
local v2 = TweenInfo.new(0.33, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut, 1e999, true)
local colorSequence = MageKitUtil.MageElementMeta[MageElement.NATURE].colorSequence
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "MageNatureController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 37
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "MageNatureController"
    p1.playerBeamMap = {}
    p1.hitTimeMap = {}
end

function self.KnitStart(p2) -- line: 43
    -- upvalues: ClientSyncEvents (copy), KnitController (copy), EntityUtil (copy), MageElement (copy), MageKitUtil (copy)
    KnitController.KnitStart(p2)
    p2:beamCleanupTicker()
    ClientSyncEvents.ProjectileHit:connect(function(p3) -- line: 46
        -- upvalues: p2 (copy), EntityUtil (copy), MageElement (copy), MageKitUtil (copy)
        if p3:isCancelled() or p3.projectileType ~= "mage_spell_nature" or p3.shooter == nil then
            return nil
        end

        local v5 = p3.shooter:getInstance()

        if not v5 then
            return nil
        end

        local v6 = EntityUtil:getPlayerFromEntityInstance(v5)

        if not v6 then
            return nil
        end

        local hitEntity = p3.hitEntity

        if hitEntity ~= nil then
            hitEntity = hitEntity:getInstance()
        end

        if not hitEntity then
            return nil
        end

        if MageKitUtil.hasUnlockedMageElement(v6, MageElement.NATURE) then
            p2:playLifeStealEffect(v5, hitEntity)
        end
    end)
end

function self.isLocal(_, p5) -- line: 77
    -- upvalues: Players (copy)
    return p5 == Players.LocalPlayer.Character
end

function self.playLifeStealEffect(p6, p7, p8) -- line: 80
    -- upvalues: default (copy), TweenService (copy), Workspace (copy), BannerConnection (copy), v2 (copy), colorSequence (copy)
    if not (p6:isLocal(p7) or p6:isLocal(p8)) then
        return
    end

    local v7 = p7:WaitForChild("UpperTorso", 1)

    if not v7 then
        default.Warn("Timed out waiting for " .. p7:GetFullName() .. ".UpperTorso")

        return nil
    end

    local v8 = v7:WaitForChild("BodyFrontAttachment", 1)

    if not v8 then
        default.Warn("Timed out waiting for " .. v7:GetFullName() .. ".BodyFrontAttachment")

        return nil
    end

    local v9 = p8:WaitForChild("UpperTorso", 1)

    if not v9 then
        default.Warn("Timed out waiting for " .. p8:GetFullName() .. ".UpperTorso")

        return nil
    end

    local v10 = v9:WaitForChild("BodyFrontAttachment", 1)

    if not v10 then
        default.Warn("Timed out waiting for " .. v9:GetFullName() .. ".BodyFrontAttachment")

        return nil
    end

    if not (p7:IsDescendantOf(Workspace) and p8:IsDescendantOf(Workspace)) then
        return nil
    end

    local v11 = p6.playerBeamMap[p7]
    local v12

    if v11 ~= nil then
        for v13, v14 in v11 do
            local _ = v13 - 1

            if v14.target == p8 == true then
                v12 = v14
                break
            end

            v12 = nil
        end
    else
        v12 = v11
    end

    if not v12 then
        local clone = BannerConnection.Beam1:Clone()
        local clone2 = BannerConnection.Beam2:Clone()

        clone.Color = colorSequence
        clone.Attachment0 = v8
        clone.Attachment1 = v10

        if p6:isLocal(p7) then
            clone.Parent = Workspace
        else
            clone.Parent = p7
        end

        clone2.Color = ColorSequence.new(Color3.fromRGB(252, 245, 176))
        clone2.Attachment0 = v8
        clone2.Attachment1 = v10

        if p6:isLocal(p7) then
            clone2.Parent = Workspace
        else
            clone2.Parent = p7
        end

        TweenService:Create(clone, v2, {
            CurveSize0 = -1.25,
            CurveSize1 = 1.25,
            Width0 = 1.4,
            Width1 = 1.4
        }):Play()
        TweenService:Create(clone2, v2, {
            CurveSize0 = 1.25,
            CurveSize1 = -1.25,
            Width0 = 1.2,
            Width1 = 1.2
        }):Play()

        if v11 then
            table.insert(v11, {
                target = p8,
                front = clone,
                back = clone2
            })
        else
            p6.playerBeamMap[p7] = {
                {
                    target = p8,
                    front = clone,
                    back = clone2
                }
            }
        end
    end

    local v15 = p6.hitTimeMap[p7]

    if v15 then
        v15[p8] = Workspace:GetServerTimeNow()
    else
        local t5 = {}

        t5[p8] = Workspace:GetServerTimeNow()
        p6.hitTimeMap[p7] = t5
    end
end

function self.beamCleanupTicker(p9) -- line: 189
    -- upvalues: RunService (copy), Workspace (copy), BalanceFile (copy)
    RunService.Heartbeat:Connect(function() -- line: 190
        -- upvalues: p9 (copy), Workspace (copy), BalanceFile (copy)
        local hitTimeMap = p9.hitTimeMap

        local function v16(p10, p11) -- line: 192
            -- upvalues: p9 (copy), Workspace (copy), BalanceFile (copy)
            local function v17(p12, p13) -- line: 194
                -- upvalues: p10 (copy), p11 (copy), p9 (copy), Workspace (copy), BalanceFile (copy)
                if not (Workspace:GetServerTimeNow() - p12 >= BalanceFile.MAGE_LIFE_STEAL_DURATION) and p11:IsDescendantOf(Workspace) and p13:IsDescendantOf(Workspace) then
                    return
                end

                local v18 = p9.playerBeamMap[p11]
                local v19

                if v18 ~= nil then
                    for v20, v21 in v18 do
                        local _ = v20 - 1

                        if v21.target == p13 == true then
                            v19 = v21
                            break
                        end

                        v19 = nil
                    end
                else
                    v19 = v18
                end

                if v18 ~= nil then
                    local t6 = {}
                    local n1 = 0

                    for v22, v23 in v18 do
                        local _ = v22 - 1

                        if v23.target ~= p13 == true then
                            n1 += 1
                            t6[n1] = v23
                        end
                    end

                    v18 = t6
                end

                if v18 then
                    if #v18 == 0 then
                        p9.playerBeamMap[p11] = nil
                    else
                        p9.playerBeamMap[p11] = v18
                    end
                end

                if v19 then
                    v19.front:Destroy()
                    v19.front.Parent = nil
                    v19.back:Destroy()
                    v19.back.Parent = nil
                end

                p10[p13] = nil

                if next(p10) == nil then
                    p9.hitTimeMap[p11] = nil
                end
            end

            for v24, v25 in p10 do
                v17(v25, v24, p10)
            end
        end

        for v26, v27 in hitTimeMap do
            v16(v27, v26, hitTimeMap)
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
