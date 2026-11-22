-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, AudioManager = out.ColorUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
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
    __tostring = function() -- __tostring | line: 26
        return "TeslaTrapController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 36
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "TeslaTrapController"
    p1.teslaTrapToTargets = {}
    p1.lastEffectReconcileTime = {}
end

function self.KnitStart(p2) -- line: 42
    -- upvalues: CollectionService (copy), KnitController (copy), default2 (copy)
    KnitController.KnitStart(p2)
    default2.Client:OnEvent("TeslaTrapTargetsChanged", function(p3, p4) -- line: 44
        -- upvalues: p2 (copy)
        local t4 = {}

        for _, v4 in p4 do
            t4[v4] = true
        end

        p2:reconcileEffects(p3, t4)
    end)

    for v5, v6 in (CollectionService:GetTagged("tesla-trap")) do
        local _ = v5 - 1

        p2:updateTeamIndicator(v6)
    end

    CollectionService:GetInstanceAddedSignal("tesla-trap"):Connect(function(p5) -- line: 60
        -- upvalues: p2 (copy)
        p2:updateTeamIndicator(p5)
    end)
    CollectionService:GetInstanceRemovedSignal("tesla-trap"):Connect(function(p6) -- line: 64
        -- upvalues: p2 (copy)
        local v7 = p2.teslaTrapToTargets[p6]

        if v7 == nil then
            return nil
        end

        for _, v8 in v7 do
            v8:DoCleaning()
        end

        p2.teslaTrapToTargets[p6] = nil
    end)
end

self.updateTeamIndicator = RuntimeLib.async(function(_, p8) -- line: 76
    -- upvalues: ColorUtil (copy), TweenService (copy), Workspace (copy), default (copy)
    local v10 = p8:WaitForChild("TeamIndicator", 3)

    if v10 == nil then
        return nil
    end

    local v11 = default(p8)

    if not v11 then
        return
    end

    v10.Color = ColorUtil.darken(v11.color, 0.25)

    local ActivationTime = p8:GetAttribute("ActivationTime")

    if ActivationTime ~= nil and Workspace:GetServerTimeNow() < ActivationTime then
        TweenService:Create(v10, TweenInfo.new(ActivationTime - Workspace:GetServerTimeNow(), Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            Color = ColorUtil.darken(v11.color, 0.8)
        }):Play()
    else
        v10.Color = v11.color
    end
end)

function self.reconcileEffects(p9, p10, p11) -- line: 94
    -- upvalues: v1 (copy), TeslaTrapBalance (copy), EntityUtil (copy)
    local elapsed = os.clock()

    p9.lastEffectReconcileTime[p10] = elapsed

    local v12 = p9.teslaTrapToTargets[p10]

    if v12 == nil then
        v12 = {}
    end

    for v13, v14 in v12 do
        if p11[v13] == nil then
            v14:DoCleaning()
            v12[v13] = nil
        end
    end

    local v15 = v1.copy(v12)

    for v16 in p11 do
        local PrimaryPart = v16.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = (PrimaryPart.Position - p10.Position).Magnitude
        end

        if PrimaryPart == nil then
            PrimaryPart = 100
        end

        if not (TeslaTrapBalance.SEARCH_RANGE < PrimaryPart) and v12[v16] == nil then
            local v17 = EntityUtil:getEntity(v16)

            if v17 ~= nil then
                v17 = v17:isAlive()
            end

            if v17 then
                local v18 = p9:createTeslaTrapEffect(p10, v16)

                if v18 then
                    v15[v16] = v18
                end
            end
        end
    end

    p9.teslaTrapToTargets[p10] = v15
    task.delay(1, function() -- line: 145
        -- upvalues: p9 (copy), p10 (copy), elapsed (copy)
        if p9.lastEffectReconcileTime[p10] == elapsed then
            p9:reconcileEffects(p10, {})
        end
    end)
end

function self.createTeslaTrapEffect(_, p13, p14) -- line: 153
    -- upvalues: AudioManager (copy), lib (copy), Maid (copy), Players (copy), RunService (copy), default (copy), TeslaTrapBalance (copy), EntityUtil (copy), GameSound (copy)
    if not p14 then
        return nil
    end

    local UpperTorso = p14:FindFirstChild("UpperTorso")

    if UpperTorso ~= nil then
        UpperTorso = UpperTorso:FindFirstChild("BodyFrontAttachment")
    end

    if not (if UpperTorso == nil then UpperTorso else UpperTorso:IsA("Attachment")) then
        return nil
    end

    local SourceAttachment = p13:FindFirstChild("SourceAttachment")

    if not (if SourceAttachment == nil then SourceAttachment else SourceAttachment:IsA("Attachment")) then
        return nil
    end

    local v19 = default(p13)
    local v21 = lib.link(UpperTorso, SourceAttachment, if v19 then v19.color else Color3.fromRGB(255, 255, 255))
    local v22 = Maid.new()

    if v21 then
        v22:GiveTask(v21)
    end

    v22:GiveTask(RunService.Heartbeat:Connect(function(_) -- line: 183
        -- upvalues: p14 (copy), UpperTorso (ref), SourceAttachment (copy), v22 (copy), TeslaTrapBalance (copy), EntityUtil (copy)
        local v23 = EntityUtil:getEntity(p14)

        if v23 ~= nil then
            v23 = v23:isDead()
        end

        if v23 or not UpperTorso.Parent or not SourceAttachment.Parent then
            v22:DoCleaning()

            return nil
        end

        if (UpperTorso.WorldPosition - SourceAttachment.WorldPosition).Magnitude > TeslaTrapBalance.ARC_MAX_ATTACHMENT_DISTANCE then
            v22:DoCleaning()
        end
    end))

    local TESLA_ZAP = GameSound.TESLA_ZAP

    if TESLA_ZAP ~= "" and TESLA_ZAP then
        local v24 = p14 == Players.LocalPlayer.Character
        local v25 = AudioManager:playAudio(TESLA_ZAP, {
            looped = true,
            position = if v24 then nil else p13.Position
        })

        if v25 then
            v22:GiveTask(function() -- line: 210
                -- upvalues: v25 (copy)
                if v25 ~= nil then
                    v25:Stop()
                end
            end)
        end
    end

    return v22
end

KnitClient.CreateController(self.new())

return nil
