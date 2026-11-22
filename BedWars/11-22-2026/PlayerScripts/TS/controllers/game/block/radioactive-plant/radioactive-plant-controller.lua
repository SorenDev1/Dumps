-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, AudioManager = out.ColorUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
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
    __tostring = function() -- __tostring | line: 25
        return "RadioactivePlantController"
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
    p1.Name = "RadioactivePlantController"
    p1.radioactivePlantTargets = {}
    p1.lastEffectReconcileTime = {}
    p1.billboardMap = {}
    p1.originalNeonPartColors = {}
end

function self.KnitStart(p2) -- line: 43
    -- upvalues: src (copy), CollectionService (copy), KnitController (copy), default2 (copy), RadioactivePlantBillboard (copy)
    KnitController.KnitStart(p2)
    default2.Client:OnEvent("RadioactivePlantTargetsChanged", function(p3) -- line: 45
        -- upvalues: p2 (copy)
        local radioactivePlant = p3.radioactivePlant
        local t4 = {}

        for _, v4 in p3.targets do
            t4[v4] = true
        end

        p2:reconcileEffects(radioactivePlant, t4)
    end)

    for v5, v6 in (CollectionService:GetTagged("radioactive-plant")) do
        local _ = v5 - 1

        p2:updateTeamIndicator(v6)
    end

    CollectionService:GetInstanceAddedSignal("radioactive-plant"):Connect(function(p4) -- line: 61
        -- upvalues: p2 (copy), src (copy), RadioactivePlantBillboard (copy)
        p2:updateTeamIndicator(p4)

        local Enabled = p4:GetAttribute("Enabled")

        if Enabled ~= nil then
            p2:handleEnabledEffects(p4, Enabled)
        end

        local v7 = src.mount(src.createElement(RadioactivePlantBillboard, {
            radioactivePlantInstance = p4
        }), p4)

        p2.billboardMap[p4] = v7
        p4:GetAttributeChangedSignal("Enabled"):Connect(function() -- line: 74
            -- upvalues: p4 (copy), p2 (copy)
            local Enabled = p4:GetAttribute("Enabled")

            if Enabled ~= nil then
                p2:handleEnabledEffects(p4, Enabled)
            end
        end)
        p4:GetAttributeChangedSignal("IronDeposits"):Connect(function() -- line: 80
            -- upvalues: p4 (copy), p2 (copy)
            p2:updateGroundSize(p4)
        end)
        p4:GetAttributeChangedSignal("DiamondDeposits"):Connect(function() -- line: 83
            -- upvalues: p4 (copy), p2 (copy)
            p2:updateGroundSize(p4)
        end)
    end)
    CollectionService:GetInstanceRemovedSignal("radioactive-plant"):Connect(function(p5) -- line: 87
        -- upvalues: p2 (copy), src (copy)
        local v8 = p2.radioactivePlantTargets[p5]

        if v8 == nil then
            return nil
        end

        for _, v9 in v8 do
            v9:DoCleaning()
        end

        local v10 = p2.billboardMap[p5]

        if v10 then
            src.unmount(v10)
            p2.billboardMap[p5] = nil
        end

        p2.radioactivePlantTargets[p5] = nil
    end)
end

function self.handleEnabledEffects(p6, p7, p8) -- line: 105
    -- upvalues: ColorUtil (copy), TweenService (copy)
    local v11 = p7:WaitForChild("NeonParts", 3)

    if not v11 then
        return nil
    end

    local Descendants = v11:GetDescendants()

    local function v12(p9) -- line: 111
        return p9:IsA("MeshPart")
    end

    local t5 = {}
    local n1 = 0

    for v13, v14 in Descendants do
        local _ = v13 - 1

        if v14:IsA("MeshPart") == true then
            n1 += 1
            t5[n1] = v14
        end
    end

    local Ground = p7:FindFirstChild("Ground")

    if Ground ~= nil then
        for v15, descendant in (Ground:GetDescendants()) do
            local _ = v15 - 1

            if descendant:IsA("ParticleEmitter") then
                descendant.Enabled = p8
            end
        end
    end

    local function v16(p10) -- line: 139
        -- upvalues: p6 (copy), p8 (copy), ColorUtil (copy), TweenService (copy)
        if not p6.originalNeonPartColors[p10] then
            p6.originalNeonPartColors[p10] = p10.Color
        end

        if p8 then
            local v17 = p6.originalNeonPartColors[p10]

            if v17 ~= nil then
                local v18 = ColorUtil.brighten(v17, 0.05)

                TweenService:Create(p10, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                    Color = v18
                }):Play()
                p10.Color = v18
            end
        else
            local v19 = p6.originalNeonPartColors[p10]

            if v19 ~= nil then
                local v20 = ColorUtil.darken(v19, 0.85)

                TweenService:Create(p10, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                    Color = v20
                }):Play()
                p10.Color = v20
            end
        end
    end

    for v21, v22 in t5 do
        v16(v22, v21 - 1, t5)
    end
end

self.updateTeamIndicator = RuntimeLib.async(function(_, p12) -- line: 177
    -- upvalues: default (copy)
    local v24 = p12:WaitForChild("TeamIndicator", 3)

    if v24 == nil then
        return nil
    end

    local v25 = default(p12)

    if v25 then
        v24.Color = v25.color
    end
end)

function self.updateGroundSize(_, p14) -- line: 187
    -- upvalues: BalanceFile (copy)
    local Ground = p14:FindFirstChild("Ground")
    local CurrentRange = p14:GetAttribute("CurrentRange")
    local v26 = if CurrentRange ~= 0 and CurrentRange == CurrentRange and CurrentRange then p14:GetAttribute("CurrentRange") else BalanceFile.RADIOACTIVE_PLANT_IRON_AOE_RANGE

    Ground.Size = Vector3.new(v26, Ground.Size.Y, v26)
end

function self.reconcileEffects(p15, p16, p17) -- line: 193
    -- upvalues: v1 (copy), BalanceFile (copy), EntityUtil (copy)
    local elapsed = os.clock()

    p15.lastEffectReconcileTime[p16] = elapsed

    local v27 = p15.radioactivePlantTargets[p16]

    if v27 == nil then
        v27 = {}
    end

    for v28, v29 in v27 do
        if p17[v28] == nil then
            v29:DoCleaning()
            v27[v28] = nil
        end
    end

    local v30 = v1.copy(v27)

    for v31 in p17 do
        if v27[v31] == nil then
            local CurrentRange = p16:GetAttribute("CurrentRange")
            local RADIOACTIVE_PLANT_IRON_AOE_RANGE = if CurrentRange == 0 then BalanceFile.RADIOACTIVE_PLANT_IRON_AOE_RANGE elseif CurrentRange == CurrentRange and CurrentRange then p16:GetAttribute("CurrentRange") else BalanceFile.RADIOACTIVE_PLANT_IRON_AOE_RANGE
            local PrimaryPart = v31.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = (PrimaryPart.Position - p16.Position).Magnitude
            end

            if PrimaryPart == nil then
                PrimaryPart = 100
            end

            if not (RADIOACTIVE_PLANT_IRON_AOE_RANGE < PrimaryPart) then
                local v32 = EntityUtil:getEntity(v31)

                if v32 ~= nil then
                    v32 = v32:isAlive()
                end

                if v32 then
                    v30[v31] = p15:createRadioactivePlantEffect(p16, v31)
                end
            end
        end
    end

    p15.radioactivePlantTargets[p16] = v30
    task.delay(1, function() -- line: 244
        -- upvalues: p15 (copy), p16 (copy), elapsed (copy)
        if p15.lastEffectReconcileTime[p16] == elapsed then
            p15:reconcileEffects(p16, {})
        end
    end)
end

function self.createRadioactivePlantEffect(_, p19, p20) -- line: 252
    -- upvalues: AudioManager (copy), Maid (copy), Players (copy), GameSound (copy)
    local v33 = Maid.new()
    local v34 = p20 == Players.LocalPlayer.Character
    local v35 = AudioManager:playAudio(GameSound.RADIOACTIVE_PLANT_AOE_LOOP, {
        volumeMultiplier = 1.2,
        looped = true,
        position = if v34 then nil else p19.Position
    })

    if v35 then
        v33:GiveTask(function() -- line: 261
            -- upvalues: v35 (copy)
            if v35 ~= nil then
                v35:Stop()
            end
        end)
    end

    return v33
end

KnitClient.CreateController(self.new())

return nil
