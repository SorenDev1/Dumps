-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, AudioManager = out.GameQueryUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedTeamUpgradeUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bed-team-upgrade", "bed-team-upgrade-util").BedTeamUpgradeUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "BedAlarmController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 36
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BedAlarmController"
    p1.bedAlarmModelMap = {}
    p1.bedAlarmTriggerMaidMap = {}
    p1.highlightMap = {}
end

function self.KnitStart(p2) -- line: 43
    -- upvalues: KnitClient2 (copy), CollectionService (copy), KnitController (copy), default (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    KnitClient2.Controllers.PreloadController:runPreload({
        sounds = {
            GameSound.BED_ALARM_ACTIVATE,
            GameSound.BED_ALARM_TRIGGERED_FAR,
            GameSound.BED_ALARM_TRIGGERED
        }
    })
    default.Client:OnEvent("BedAlarmActivated", function(p3) -- line: 48
        -- upvalues: p2 (copy)
        p2:handleBedAlarmActivated(p3)
    end)
    default.Client:OnEvent("BedAlarmTriggered", function(p4) -- line: 51
        -- upvalues: p2 (copy)
        p2:handleBedAlarmTriggered(p4)
    end)
    default.Client:OnEvent("BedBroken", function(p5) -- line: 54
        -- upvalues: p2 (copy)
        local v3 = p2.bedAlarmTriggerMaidMap[p5]

        if v3 then
            v3:DoCleaning()
        else
            local v4 = p2.bedAlarmModelMap[p5]

            if v4 ~= nil then
                v4:Destroy()
            end

            p2.bedAlarmModelMap[p5] = nil
        end
    end)

    for v5, v6 in (CollectionService:GetTagged("IntruderPlayer")) do
        local _ = v5 - 1

        p2:addIntruderPlayerHighlight(v6)
    end

    CollectionService:GetInstanceAddedSignal("IntruderPlayer"):Connect(function(p6) -- line: 80
        -- upvalues: p2 (copy)
        if p2:isSameTeamAsLocalPlayer(p6) then
            return nil
        end

        p2:addIntruderPlayerHighlight(p6)
    end)
    CollectionService:GetInstanceRemovedSignal("IntruderPlayer"):Connect(function(p7) -- line: 87
        -- upvalues: p2 (copy)
        if p2:isSameTeamAsLocalPlayer(p7) then
            return nil
        end

        local v7 = p2.highlightMap[p7.UserId]

        if v7 ~= nil then
            v7:DoCleaning()
        end
    end)
end

function self.isSameTeamAsLocalPlayer(_, p9) -- line: 100
    -- upvalues: KnitClient2 (copy), Players (copy)
    if p9 == Players.LocalPlayer then
        return true
    end

    return KnitClient2.Controllers.TeamController:getPlayerTeam(Players.LocalPlayer) == KnitClient2.Controllers.TeamController:getPlayerTeam(p9)
end

function self.addIntruderPlayerHighlight(p10, p11) -- line: 108
    -- upvalues: KnitClient (copy), Maid (copy), make (copy), Players (copy)
    local v8 = Maid.new()

    p10.highlightMap[p11.UserId] = v8
    v8:GiveTask((make("Highlight", {
        FillTransparency = 0.7,
        OutlineTransparency = 0,
        Parent = p11.Character,
        FillColor = Color3.fromRGB(204, 28, 28),
        OutlineColor = Color3.fromRGB(194, 33, 33),
        DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    })))
    v8:GiveTask(function() -- line: 122
        -- upvalues: p10 (copy), p11 (copy)
        p10.highlightMap[p11.UserId] = nil
    end)
    v8:GiveTask(KnitClient.Controllers.CombatController:onEntityDeath(function(p12) -- line: 128
        -- upvalues: p11 (copy), v8 (copy), Players (copy)
        if Players:GetPlayerFromCharacter(p12.entityInstance) == p11 then
            v8:DoCleaning()
        end
    end))
end

function self.handleBedAlarmActivated(p13, p14) -- line: 135
    -- upvalues: AudioManager (copy), Players (copy), GameSound (copy)
    p13:getOrCreateBedAlarmModel(p14.teamId, p14.bedPosition)

    local Character = Players.LocalPlayer.Character

    if not Character or not ((Character:GetPivot().Position - p14.bedPosition).Magnitude < 100) then
        return nil
    end

    AudioManager:playAudio(GameSound.BED_ALARM_ACTIVATE, {
        rollOffMaxDistance = 70,
        position = p14.bedPosition
    })
end

function self.getOrCreateBedAlarmModel(p15, p16, p17) -- line: 152
    -- upvalues: GameQueryUtil (copy), CollectionService (copy), ReplicatedStorage (copy), Workspace (copy)
    local v9 = p15.bedAlarmModelMap[p16]

    if not v9 then
        v9 = ReplicatedStorage.Assets.Effects.BedAlarm:Clone()
        v9.Parent = Workspace
        v9:PivotTo(CFrame.new(p17 + Vector3.new(0, 15, 0)))
        v9:SetAttribute("RotationSpeed", 90)
        CollectionService:AddTag(v9, "RotatingObject")

        local Descendants = v9:GetDescendants()

        local function v10(p18) -- line: 166
            -- upvalues: GameQueryUtil (copy)
            GameQueryUtil:setQueryIgnored(p18, true)
        end

        for v11, v12 in Descendants do
            local _ = v11 - 1

            GameQueryUtil:setQueryIgnored(v12, true)
        end

        p15.bedAlarmModelMap[p16] = v9
    end

    return v9
end

function self.handleBedAlarmTriggered(p19, p20) -- line: 179
    p19:playBedAlarmSound(p20)
    p19:notifyTeamOfIntruder(p20)
    p19:triggerBedAlarmModel(p20)
end

function self.triggerBedAlarmModel(p21, p22) -- line: 184
    -- upvalues: Maid (copy), RunService (copy), BedTeamUpgradeUtil (copy)
    local v13 = p21.bedAlarmTriggerMaidMap[p22.teamId]
    local v14 = Maid.new()

    p21.bedAlarmTriggerMaidMap[p22.teamId] = v14

    if v13 ~= nil then
        v13:DoCleaning()
    end

    local v15 = p21:getOrCreateBedAlarmModel(p22.teamId, p22.bedPosition)

    v14:GiveTask(function() -- line: 197
        -- upvalues: p21 (copy), p22 (copy), v14 (copy), v15 (copy)
        if p21.bedAlarmTriggerMaidMap[p22.teamId] ~= v14 then
            return nil
        end

        p21.bedAlarmTriggerMaidMap[p22.teamId] = nil

        if p21.bedAlarmModelMap[p22.teamId] == v15 then
            p21.bedAlarmModelMap[p22.teamId] = nil
            v15:Destroy()
        end
    end)
    v15:SetAttribute("RotationSpeed", 270)

    local Sides = v15:FindFirstChild("Sides")

    local function v16(p23) -- line: 218
        -- upvalues: v15 (copy), Sides (copy)
        if Sides ~= nil then
            for v17, child in (Sides:GetChildren()) do
                local _ = v17 - 1

                if child:IsA("BasePart") then
                    if p23 then
                        child.Color = Color3.fromRGB(226, 88, 88)
                    else
                        child.Color = Color3.fromRGB(82, 124, 174)
                    end
                end
            end
        end

        local Inner = v15.Recolor.Inner

        if p23 then
            Inner.Color = Color3.fromRGB(195, 70, 70)
        else
            Inner.Color = Color3.fromRGB(33, 84, 185)
        end

        local Outer = v15.Recolor.Outer

        if p23 then
            Outer.Color = Color3.fromRGB(188, 74, 74)
        else
            Outer.Color = Color3.fromRGB(82, 124, 174)
        end

        local Bulb = v15.Recolor.Bulb

        if p23 then
            Bulb.Color = Color3.fromRGB(195, 70, 70)
        else
            Bulb.Color = Color3.fromRGB(0, 16, 176)
        end

        v15.Recolor.Bulb.GlowAttachment.Glow.Color = ColorSequence.new(if p23 then Color3.fromRGB(255, 0, 0) else Color3.fromRGB(0, 60, 255))
    end

    local v18 = true
    local n1 = 0

    v14:GiveTask(RunService.Heartbeat:Connect(function(p24) -- line: 239
        -- upvalues: v16 (copy), v18 (ref), n1 (ref)
        n1 += p24

        if n1 < 0.5 then
            return nil
        end

        n1 = 0
        v18 = not v18
        v16(v18)
    end))
    task.delay(BedTeamUpgradeUtil.BedAlarmTriggeredDuration, function() -- line: 248
        -- upvalues: v14 (copy)
        v14:DoCleaning()
    end)
end

function self.notifyTeamOfIntruder(_, p26) -- line: 252
    -- upvalues: Flamework (copy), KnitClient2 (copy), Players (copy)
    local teamId = p26.teamId
    local v19 = KnitClient2.Controllers.TeamController:getPlayerTeam(Players.LocalPlayer)

    if v19 ~= nil then
        v19 = v19.id
    end

    if teamId == v19 then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
            message = "[Bed Alarm]: An intruder is near your bed!"
        })
    end
end

function self.playBedAlarmSound(_, p28) -- line: 265
    -- upvalues: AudioManager (copy), KnitClient2 (copy), Players (copy), BedTeamUpgradeUtil (copy), GameSound (copy)
    local teamId = p28.teamId
    local v20 = KnitClient2.Controllers.TeamController:getPlayerTeam(Players.LocalPlayer)

    if v20 ~= nil then
        v20 = v20.id
    end

    local v21 = teamId == v20
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:GetPivot().Position
    end

    local v22 = not not (Character and (Character - p28.bedPosition).Magnitude < 30)
    local v24 = AudioManager:playAudio(if v22 or not v21 then GameSound.BED_ALARM else GameSound.BED_ALARM_TRIGGERED_FAR, {
        rollOffMaxDistance = 100,
        looped = true,
        volumeMultiplier = 0.75,
        position = if v22 or not v21 then p28.bedPosition else nil
    })

    if not v24 then
        return
    end

    task.delay(BedTeamUpgradeUtil.BedAlarmTriggeredDuration, function() -- line: 289
        -- upvalues: v24 (copy), AudioManager (copy)
        AudioManager:tweenAudioVolume(v24, 0, 0.2)
        task.delay(0.2, function() -- line: 291
            -- upvalues: v24 (copy)
            v24:Stop()
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
