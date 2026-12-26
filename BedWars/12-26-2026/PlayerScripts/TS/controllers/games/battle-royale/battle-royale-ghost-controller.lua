-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ExpireList, GameQueryUtil, AudioManager, WatchCollectionTag = out.ExpireList, out.GameQueryUtil, out.AudioManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local PlayerEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "player-entity").PlayerEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "BattleRotaleGhostController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 37
    -- upvalues: ExpireList (copy), Workspace (copy), GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.BATTLE_ROYALE })
    p1.Name = "BattleRotaleGhostController"
    p1.camera = Workspace.CurrentCamera
    p1.isGhost = false
    p1.ghostMap = {}
    p1.cooldownList = ExpireList.new(1)
end

function self.KnitStart(p2) -- line: 45
    -- upvalues: RuntimeLib (copy), GameQueryUtil (copy), WatchCollectionTag (copy), KnitClient (copy), Players (copy), ClientSyncEvents (copy), GameKnitController (copy), AnimationType (copy), GameAnimationUtil (copy), PlayerEntity (copy), EntityUtil (copy), default (copy)
    GameKnitController.KnitStart(p2)
    default.Client:Get("BeconeGhost"):Connect(function(p3) -- line: 47
        -- upvalues: p2 (copy)
        p2.isGhost = true
        p2:becomesGhost(p3.ghostModel)
        p2:showOtherGhost()
    end)
    default.Client:Get("ReviveEffect"):Connect(function(p4) -- line: 52
        -- upvalues: p2 (copy), KnitClient (copy), Players (copy)
        if p4.player == Players.LocalPlayer then
            p2.isGhost = false
            p2:disableFirstPersonController()
            KnitClient.Controllers.RoyaleBedController:enableAllPrompts()
            p2:hideOtherGhost()
        end

        p2:reviveEffect(p4.position)
    end)
    ClientSyncEvents.ProjectileHit:connect(function(p5) -- line: 61
        -- upvalues: RuntimeLib (copy), PlayerEntity (copy)
        if p5:isCancelled() then
            return nil
        end

        if RuntimeLib.instanceof(p5.hitEntity, PlayerEntity) then
            local Character = p5.hitEntity:getPlayer().Character

            if Character ~= nil then
                Character = Character:GetAttribute("GhostForm")
            end

            if Character ~= 0 and Character == Character and Character ~= "" and Character then
                p5:setCancelled(true)

                return nil
            end
        end
    end)
    WatchCollectionTag("ghost-player", function(p6) -- line: 77
        -- upvalues: p2 (copy), GameQueryUtil (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy)
        local PlayerByUserId = Players:GetPlayerByUserId(p6:GetAttribute("PlayerID"))

        if PlayerByUserId then
            p2.ghostMap[PlayerByUserId] = p6
        end

        for v3, descendant in (p6:GetDescendants()) do
            local _ = v3 - 1

            if descendant:IsA("BasePart") then
                GameQueryUtil:setQueryIgnored(p6, true)
            end
        end

        local v4 = p6:WaitForChild("Head", 2)

        if v4 ~= nil then
            local v5 = v4:WaitForChild("Nametag", 2)

            if v5 ~= nil then
                local v6 = v5:WaitForChild("EntityStateInfo", 5)

                if v6 ~= nil then
                    v6:Destroy()
                end
            end
        end

        task.delay(1, function() -- line: 104
            -- upvalues: p6 (copy), PlayerByUserId (copy), p2 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy)
            local Descendants = p6:GetDescendants()

            local function v7(p7) -- line: 106
                if p7:IsA("MeshPart") then
                    p7:SetAttribute("OriginalTrans", p7.Transparency)
                end
            end

            for v8, v9 in Descendants do
                local _ = v8 - 1

                if v9:IsA("MeshPart") then
                    v9:SetAttribute("OriginalTrans", v9.Transparency)
                end
            end

            if PlayerByUserId and PlayerByUserId.Team ~= Players.LocalPlayer.Team and not p2.isGhost then
                local v10 = EntityUtil:getEntity(PlayerByUserId)

                if v10 then
                    v10:hideNametag()
                end

                local Descendants = p6:GetDescendants()

                local function v11(p8) -- line: 120
                    if p8:IsA("MeshPart") or p8:IsA("Part") then
                        p8.Transparency = 1
                    end
                end

                for v12, v13 in Descendants do
                    local _ = v12 - 1

                    if v13:IsA("MeshPart") or v13:IsA("Part") then
                        v13.Transparency = 1
                    end
                end
            end

            if PlayerByUserId == Players.LocalPlayer then
                p2:enableFirstPersonController(p6)
            end

            GameAnimationUtil:playAnimation(p6, AnimationType.GHOST_IDLE)
        end)
    end)
end

function self.becomesGhost(_, p10) -- line: 136
    -- upvalues: Workspace (copy)
    local CurrentCamera = Workspace.CurrentCamera

    if CurrentCamera and p10.PrimaryPart then
        CurrentCamera.CameraSubject = p10.PrimaryPart
    end
end

function self.enableFirstPersonController(p11, p12) -- line: 142
    -- upvalues: RunService (copy), Workspace (copy)
    local Descendants = p12:GetDescendants()

    local function v14(p13) -- line: 144
        return p13:IsA("MeshPart")
    end

    local t4 = {}
    local n1 = 0

    for v15, v16 in Descendants do
        local _ = v15 - 1

        if v16:IsA("MeshPart") == true then
            n1 += 1
            t4[n1] = v16
        end
    end

    local Descendants2 = p12:GetDescendants()

    local function v17(p14) -- line: 159
        if p14:IsA("MeshPart") then
            p14:SetAttribute("OriginalTransparency", p14.Transparency)
        end
    end

    for v18, v19 in Descendants2 do
        local _ = v18 - 1

        if v19:IsA("MeshPart") then
            v19:SetAttribute("OriginalTransparency", v19.Transparency)
        end
    end

    p11.FirstPersonController = RunService.Heartbeat:Connect(function() -- line: 167
        -- upvalues: p11 (copy), p12 (copy), t4 (copy), Workspace (copy)
        local camera = p11.camera

        if camera ~= nil then
            camera = (camera.Focus.Position - p11.camera.CFrame.Position).Magnitude
        end

        if camera == 0
            or camera ~= camera
            or not camera
            or not p12
            or not t4
            or p12.Parent ~= Workspace then
            p11:disableFirstPersonController()

            return nil
        end

        if camera < 0.6 then
            print(62)

            local function v20(p15) -- line: 181
                if p15:IsA("MeshPart") then
                    p15.Transparency = 1
                end
            end

            for v21, v22 in t4 do
                local _ = v21 - 1

                if v22:IsA("MeshPart") then
                    v22.Transparency = 1
                end
            end

            p12:SetAttribute("FirstPerson", true)

            local v23 = CFrame.new(p12.PrimaryPart.Position)
            local Rotation = p11.camera.CFrame.Rotation

            p12.PrimaryPart.CFrame = v23 * Rotation
        else
            p12:SetAttribute("FirstPerson", false)

            local function v24(p16) -- line: 195
                if p16:IsA("MeshPart") or p16:IsA("Decal") then
                    p16.Transparency = p16:GetAttribute("OriginalTransparency")
                end
            end

            for v25, v26 in t4 do
                local _ = v25 - 1

                if v26:IsA("MeshPart") or v26:IsA("Decal") then
                    v26.Transparency = v26:GetAttribute("OriginalTransparency")
                end
            end
        end
    end)
end

function self.disableFirstPersonController(p17) -- line: 206
    local FirstPersonController = p17.FirstPersonController

    if FirstPersonController ~= nil then
        FirstPersonController:Disconnect()
    end
end

function self.hideOtherGhost(p18) -- line: 212
    -- upvalues: Players (copy), EntityUtil (copy)
    local ghostMap = p18.ghostMap

    local function v27(p19, p20) -- line: 214
        -- upvalues: Players (copy), EntityUtil (copy)
        if p20.Team == Players.LocalPlayer.Team then
            return nil
        end

        local v28 = EntityUtil:getEntity(p20)

        if v28 then
            v28:hideNametag()
        end

        local Descendants = p19:GetDescendants()

        local function v29(p21) -- line: 223
            if p21:IsA("MeshPart") or p21:IsA("Part") then
                p21.Transparency = 1
            end
        end

        for v30, v31 in Descendants do
            local _ = v30 - 1

            if v31:IsA("MeshPart") or v31:IsA("Part") then
                v31.Transparency = 1
            end
        end
    end

    for v32, v33 in ghostMap do
        v27(v33, v32, ghostMap)
    end
end

function self.showOtherGhost(p22) -- line: 236
    -- upvalues: Players (copy)
    local ghostMap = p22.ghostMap

    local function v34(p23, p24) -- line: 238
        -- upvalues: Players (copy)
        for v35, descendant in (p23:GetDescendants()) do
            local _ = v35 - 1

            if p24.Team ~= Players.LocalPlayer.Team and descendant:IsA("MeshPart") then
                descendant.Transparency = descendant:GetAttribute("OriginalTrans")
            end
        end
    end

    for v36, v37 in ghostMap do
        v34(v37, v36, ghostMap)
    end
end

function self.reviveEffect(p25, p26) -- line: 257
    -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
    if p25.cooldownList:has(p26) then
        return nil
    end

    p25.cooldownList:add(p26)

    local clone = ReplicatedStorage.Assets.Effects.BedReviveEffect:Clone()

    clone:PivotTo(CFrame.new(p26))
    clone.Parent = Workspace

    local Descendants = clone:GetDescendants()

    local function v38(p27) -- line: 267
        if p27:IsA("ParticleEmitter") then
            p27:Emit(1)
        end
    end

    for v39, v40 in Descendants do
        local _ = v39 - 1

        if v40:IsA("ParticleEmitter") then
            v40:Emit(1)
        end
    end

    AudioManager:playAudio(GameSound.LANI_ASCEND, {
        rollOffMaxDistance = 60,
        position = p26
    })
    task.delay(1, function() -- line: 279
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

function self.isLocalGhost(p28) -- line: 283
    return p28.isGhost
end

KnitClient.CreateController(self.new())

return nil
