-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, AudioManager = out.ColorUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local lib = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "electric-arc", "lib")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, RunService, TweenService = services.CollectionService, services.Players, services.RunService, services.TweenService
local Workspace = services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "util", "get-team-for-block").default
local TeslaTrapBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "tesla-trap-balance").TeslaTrapBalance
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 25
        return "TeslaTrapController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 31
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 35
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "TeslaTrapController"
    p1.teslaTrapToTargets = {}
    p1.lastEffectReconcileTime = {}
end

function self.KnitStart(p2) -- line: 41
    -- upvalues: CollectionService (copy), KnitController (copy), default2 (copy)
    KnitController.KnitStart(p2)
    default2.Client:OnEvent("TeslaTrapTargetsChanged", function(p3, p4) -- line: 43
        -- upvalues: p2 (copy)
        local t4 = {}

        for _, v3 in p4 do
            t4[v3] = true
        end

        p2:reconcileEffects(p3, t4)
    end)

    for v4, v5 in (CollectionService:GetTagged("tesla-trap")) do
        local _ = v4 - 1

        p2:updateTeamIndicator(v5)
    end

    CollectionService:GetInstanceAddedSignal("tesla-trap"):Connect(function(p5) -- line: 59
        -- upvalues: p2 (copy)
        p2:updateTeamIndicator(p5)
    end)
    CollectionService:GetInstanceRemovedSignal("tesla-trap"):Connect(function(p6) -- line: 63
        -- upvalues: p2 (copy)
        p2:clearEffects(p6)
    end)
end

function self.clearEffects(p7, p8) -- line: 67
    p7.lastEffectReconcileTime[p8] = nil

    local v6 = p7.teslaTrapToTargets[p8]

    if not v6 then
        return nil
    end

    for _, v7 in v6 do
        v7:DoCleaning()
    end

    p7.teslaTrapToTargets[p8] = nil
end

self.updateTeamIndicator = RuntimeLib.async(function(_, p10) -- line: 84
    -- upvalues: ColorUtil (copy), TweenService (copy), Workspace (copy), default (copy)
    local v9 = p10:WaitForChild("TeamIndicator", 3)

    if v9 == nil then
        return nil
    end

    local v10 = default(p10)

    if not v10 then
        return
    end

    v9.Color = ColorUtil.darken(v10.color, 0.25)

    local ActivationTime = p10:GetAttribute("ActivationTime")

    if ActivationTime ~= nil and Workspace:GetServerTimeNow() < ActivationTime then
        TweenService:Create(v9, TweenInfo.new(ActivationTime - Workspace:GetServerTimeNow(), Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            Color = ColorUtil.darken(v10.color, 0.8)
        }):Play()
    else
        v9.Color = v10.color
    end
end)

function self.reconcileEffects(p11, p12, p13) -- line: 102
    -- upvalues: TeslaTrapBalance (copy), EntityUtil (copy)
    local n1 = 0

    for _ in p13 do
        n1 += 1
    end

    if n1 == 0 then
        p11:clearEffects(p12)

        return nil
    end

    local elapsed = os.clock()

    p11.lastEffectReconcileTime[p12] = elapsed

    local v11 = p11.teslaTrapToTargets[p12]

    if v11 == nil then
        v11 = {}
    end

    for v12, v13 in v11 do
        if p13[v12] == nil then
            v13:DoCleaning()
            v11[v12] = nil
        end
    end

    for v14 in p13 do
        if v11[v14] == nil then
            local PrimaryPart = v14.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = (PrimaryPart.Position - p12.Position).Magnitude
            end

            if PrimaryPart == nil then
                PrimaryPart = 100
            end

            if not (TeslaTrapBalance.SEARCH_RANGE < PrimaryPart) then
                local v15 = EntityUtil:getEntity(v14)

                if v15 ~= nil then
                    v15 = v15:isAlive()
                end

                if v15 then
                    local v16 = p11:createTeslaTrapEffect(p12, v14)

                    if v16 then
                        v11[v14] = v16
                    end
                end
            end
        end
    end

    p11.teslaTrapToTargets[p12] = v11
    task.delay(1, function() -- line: 162
        -- upvalues: p11 (copy), p12 (copy), elapsed (copy)
        if p11.lastEffectReconcileTime[p12] == elapsed then
            p11:clearEffects(p12)
        end
    end)
end

function self.createTeslaTrapEffect(_, p15, p16) -- line: 170
    -- upvalues: AudioManager (copy), lib (copy), Maid (copy), Players (copy), RunService (copy), default (copy), TeslaTrapBalance (copy), EntityUtil (copy), GameSound (copy)
    if not p16 then
        return nil
    end

    local UpperTorso = p16:FindFirstChild("UpperTorso")

    if UpperTorso ~= nil then
        UpperTorso = UpperTorso:FindFirstChild("BodyFrontAttachment")
    end

    if not (if UpperTorso == nil then UpperTorso else UpperTorso:IsA("Attachment")) then
        return nil
    end

    local SourceAttachment = p15:FindFirstChild("SourceAttachment")

    if not (if SourceAttachment == nil then SourceAttachment else SourceAttachment:IsA("Attachment")) then
        return nil
    end

    local v17 = default(p15)
    local v19 = lib.link(UpperTorso, SourceAttachment, if v17 then v17.color else Color3.fromRGB(255, 255, 255))
    local v20 = Maid.new()

    if v19 then
        v20:GiveTask(v19)
    end

    v20:GiveTask(RunService.Heartbeat:Connect(function(_) -- line: 200
        -- upvalues: p16 (copy), UpperTorso (ref), SourceAttachment (copy), v20 (copy), TeslaTrapBalance (copy), EntityUtil (copy)
        local v21 = EntityUtil:getEntity(p16)

        if v21 ~= nil then
            v21 = v21:isDead()
        end

        if v21 or not UpperTorso.Parent or not SourceAttachment.Parent then
            v20:DoCleaning()

            return nil
        end

        if (UpperTorso.WorldPosition - SourceAttachment.WorldPosition).Magnitude > TeslaTrapBalance.ARC_MAX_ATTACHMENT_DISTANCE then
            v20:DoCleaning()
        end
    end))

    local TESLA_ZAP = GameSound.TESLA_ZAP

    if TESLA_ZAP ~= "" and TESLA_ZAP then
        local v22 = p16 == Players.LocalPlayer.Character
        local v23 = AudioManager:playAudio(TESLA_ZAP, {
            looped = true,
            position = if v22 then nil else p15.Position
        })

        if v23 then
            v20:GiveTask(function() -- line: 227
                -- upvalues: v23 (copy)
                if v23 ~= nil then
                    v23:Stop()
                end
            end)
        end
    end

    return v20
end

KnitClient.CreateController(self.new())

return nil
