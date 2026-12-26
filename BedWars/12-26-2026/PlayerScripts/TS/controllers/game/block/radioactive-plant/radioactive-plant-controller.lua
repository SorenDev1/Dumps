-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, AudioManager = out.ColorUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, TweenService = services.CollectionService, services.Players, services.TweenService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "util", "get-team-for-block").default
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local RadioactivePlantBillboard = RuntimeLib.import(script, script.Parent, "radioactive-plant-billboard").RadioactivePlantBillboard
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "RadioactivePlantController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 34
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "RadioactivePlantController"
    p1.radioactivePlantTargets = {}
    p1.lastEffectReconcileTime = {}
    p1.billboardMap = {}
    p1.originalNeonPartColors = {}
end

function self.KnitStart(p2) -- line: 42
    -- upvalues: src (copy), CollectionService (copy), KnitController (copy), default2 (copy), RadioactivePlantBillboard (copy)
    KnitController.KnitStart(p2)
    default2.Client:OnEvent("RadioactivePlantTargetsChanged", function(p3) -- line: 44
        -- upvalues: p2 (copy)
        local radioactivePlant = p3.radioactivePlant
        local t4 = {}

        for _, v3 in p3.targets do
            t4[v3] = true
        end

        p2:reconcileEffects(radioactivePlant, t4)
    end)

    for v4, v5 in (CollectionService:GetTagged("radioactive-plant")) do
        local _ = v4 - 1

        p2:updateTeamIndicator(v5)
    end

    CollectionService:GetInstanceAddedSignal("radioactive-plant"):Connect(function(p4) -- line: 60
        -- upvalues: p2 (copy), src (copy), RadioactivePlantBillboard (copy)
        p2:updateTeamIndicator(p4)

        local Enabled = p4:GetAttribute("Enabled")

        if Enabled ~= nil then
            p2:handleEnabledEffects(p4, Enabled)
        end

        local v6 = src.mount(src.createElement(RadioactivePlantBillboard, {
            radioactivePlantInstance = p4
        }), p4)

        p2.billboardMap[p4] = v6
        p4:GetAttributeChangedSignal("Enabled"):Connect(function() -- line: 73
            -- upvalues: p4 (copy), p2 (copy)
            local Enabled = p4:GetAttribute("Enabled")

            if Enabled ~= nil then
                p2:handleEnabledEffects(p4, Enabled)
            end
        end)
        p4:GetAttributeChangedSignal("IronDeposits"):Connect(function() -- line: 79
            -- upvalues: p4 (copy), p2 (copy)
            p2:updateGroundSize(p4)
        end)
        p4:GetAttributeChangedSignal("DiamondDeposits"):Connect(function() -- line: 82
            -- upvalues: p4 (copy), p2 (copy)
            p2:updateGroundSize(p4)
        end)
    end)
    CollectionService:GetInstanceRemovedSignal("radioactive-plant"):Connect(function(p5) -- line: 86
        -- upvalues: p2 (copy), src (copy)
        p2:clearEffects(p5)

        local v7 = p2.billboardMap[p5]

        if v7 then
            src.unmount(v7)
            p2.billboardMap[p5] = nil
        end
    end)
end

function self.clearEffects(p6, p7) -- line: 96
    p6.lastEffectReconcileTime[p7] = nil

    local v8 = p6.radioactivePlantTargets[p7]

    if not v8 then
        return nil
    end

    for _, v9 in v8 do
        v9:DoCleaning()
    end

    p6.radioactivePlantTargets[p7] = nil
end

function self.handleEnabledEffects(p8, p9, p10) -- line: 113
    -- upvalues: ColorUtil (copy), TweenService (copy)
    local v10 = p9:WaitForChild("NeonParts", 3)

    if not v10 then
        return nil
    end

    local Descendants = v10:GetDescendants()

    local function v11(p11) -- line: 119
        return p11:IsA("MeshPart")
    end

    local t5 = {}
    local n1 = 0

    for v12, v13 in Descendants do
        local _ = v12 - 1

        if v13:IsA("MeshPart") == true then
            n1 += 1
            t5[n1] = v13
        end
    end

    local Ground = p9:FindFirstChild("Ground")

    if Ground ~= nil then
        for v14, descendant in (Ground:GetDescendants()) do
            local _ = v14 - 1

            if descendant:IsA("ParticleEmitter") then
                descendant.Enabled = p10
            end
        end
    end

    local function v15(p12) -- line: 147
        -- upvalues: p8 (copy), p10 (copy), ColorUtil (copy), TweenService (copy)
        if not p8.originalNeonPartColors[p12] then
            p8.originalNeonPartColors[p12] = p12.Color
        end

        if p10 then
            local v16 = p8.originalNeonPartColors[p12]

            if v16 ~= nil then
                local v17 = ColorUtil.brighten(v16, 0.05)

                TweenService:Create(p12, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                    Color = v17
                }):Play()
                p12.Color = v17
            end
        else
            local v18 = p8.originalNeonPartColors[p12]

            if v18 ~= nil then
                local v19 = ColorUtil.darken(v18, 0.85)

                TweenService:Create(p12, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                    Color = v19
                }):Play()
                p12.Color = v19
            end
        end
    end

    for v20, v21 in t5 do
        v15(v21, v20 - 1, t5)
    end
end

self.updateTeamIndicator = RuntimeLib.async(function(_, p14) -- line: 185
    -- upvalues: default (copy)
    local v23 = p14:WaitForChild("TeamIndicator", 3)

    if v23 == nil then
        return nil
    end

    local v24 = default(p14)

    if v24 then
        v23.Color = v24.color
    end
end)

function self.updateGroundSize(_, p16) -- line: 195
    -- upvalues: BalanceFile (copy)
    local Ground = p16:FindFirstChild("Ground")
    local CurrentRange = p16:GetAttribute("CurrentRange")
    local v25 = if CurrentRange ~= 0 and CurrentRange == CurrentRange and CurrentRange then p16:GetAttribute("CurrentRange") else BalanceFile.RADIOACTIVE_PLANT_IRON_AOE_RANGE

    Ground.Size = Vector3.new(v25, Ground.Size.Y, v25)
end

function self.reconcileEffects(p17, p18, p19) -- line: 201
    -- upvalues: BalanceFile (copy), EntityUtil (copy)
    local n2 = 0

    for _ in p19 do
        n2 += 1
    end

    if n2 == 0 then
        p17:clearEffects(p18)

        return nil
    end

    local elapsed = os.clock()

    p17.lastEffectReconcileTime[p18] = elapsed

    local v26 = p17.radioactivePlantTargets[p18]

    if v26 == nil then
        v26 = {}
    end

    for v27, v28 in v26 do
        if p19[v27] == nil then
            v28:DoCleaning()
            v26[v27] = nil
        end
    end

    local CurrentRange = p18:GetAttribute("CurrentRange")

    if CurrentRange == nil then
        CurrentRange = BalanceFile.RADIOACTIVE_PLANT_IRON_AOE_RANGE
    end

    for v29 in p19 do
        if v26[v29] == nil then
            local PrimaryPart = v29.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = (PrimaryPart.Position - p18.Position).Magnitude
            end

            if PrimaryPart == nil then
                PrimaryPart = 100
            end

            if not (CurrentRange < PrimaryPart) then
                local v30 = EntityUtil:getEntity(v29)

                if v30 ~= nil then
                    v30 = v30:isAlive()
                end

                if v30 then
                    v26[v29] = p17:createRadioactivePlantEffect(p18, v29)
                end
            end
        end
    end

    p17.radioactivePlantTargets[p18] = v26
    task.delay(1, function() -- line: 264
        -- upvalues: p17 (copy), p18 (copy), elapsed (copy)
        if p17.lastEffectReconcileTime[p18] == elapsed then
            p17:clearEffects(p18)
        end
    end)
end

function self.createRadioactivePlantEffect(_, p21, p22) -- line: 272
    -- upvalues: AudioManager (copy), Maid (copy), Players (copy), GameSound (copy)
    local v31 = Maid.new()
    local v32 = p22 == Players.LocalPlayer.Character
    local v33 = AudioManager:playAudio(GameSound.RADIOACTIVE_PLANT_AOE_LOOP, {
        volumeMultiplier = 1.2,
        looped = true,
        position = if v32 then nil else p21.Position
    })

    if v33 then
        v31:GiveTask(function() -- line: 281
            -- upvalues: v33 (copy)
            if v33 ~= nil then
                v33:Stop()
            end
        end)
    end

    return v31
end

KnitClient.CreateController(self.new())

return nil
