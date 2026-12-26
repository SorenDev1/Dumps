-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local InfectedVariantType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "infected", "infected-variant-type").InfectedVariantType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "OreGeneratorDisruptionController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 28
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "OreGeneratorDisruptionController"
    p1.disruptionPrompts = {}
    p1.fixPrompts = {}
end

function self.KnitStart(p2) -- line: 34
    -- upvalues: MapUtil (copy), KnitClient (copy), Players (copy), KnitController (copy), GameType (copy), InfectedVariantType (copy), default (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    KnitClient.Controllers.PreloadController:runPreload({
        sounds = {
            GameSound.TESLA_SHORT_CIRCUIT_1,
            GameSound.GATHER_BOT_CONSTRUCTION
        },
        loadOnGameTypes = { GameType.INFECTED }
    })
    Players.LocalPlayer:GetAttributeChangedSignal("InfectedVariantType"):Connect(function() -- line: 40
        -- upvalues: p2 (copy), MapUtil (copy), Players (copy), InfectedVariantType (copy)
        local InfectedVariantType2 = Players.LocalPlayer:GetAttribute("InfectedVariantType")

        p2:initializeDisabledPrompts()

        if InfectedVariantType2 ~= nil then
            local v3 = MapUtil.values(p2.fixPrompts)

            local function v4(p3) -- line: 46
                p3.Enabled = false

                return p3.Enabled
            end

            for v5, v6 in v3 do
                local _ = v5 - 1

                v6.Enabled = false

                local _ = v6.Enabled
            end
        end

        local v7 = MapUtil.values(p2.disruptionPrompts)

        local function v8(p4) -- line: 56
            p4.Enabled = false

            return p4.Enabled
        end

        for v9, v10 in v7 do
            local _ = v9 - 1

            v10.Enabled = false

            local _ = v10.Enabled
        end

        if InfectedVariantType2 == InfectedVariantType.DISRUPTOR then
            p2:enableActiveDisruptionPrompts()
        end
    end)
    default.Client:Get("OreGeneratorDisruptionStatusChanged"):Connect(function(p5) -- line: 68
        -- upvalues: p2 (copy), Players (copy), InfectedVariantType (copy)
        p2:initializeDisabledPrompts()

        local InfectedVariantType2 = Players.LocalPlayer:GetAttribute("InfectedVariantType")

        if InfectedVariantType2 == InfectedVariantType.DISRUPTOR then
            p2.disruptionPrompts[p5.generatorId].Enabled = not p5.isDisrupted
        elseif InfectedVariantType2 == nil then
            p2.fixPrompts[p5.generatorId].Enabled = p5.isDisrupted
        end
    end)
end

function self.tryRetrieveAllOreGenerators(_) -- line: 87
    -- upvalues: RuntimeLib (copy), default (copy)
    return RuntimeLib.Promise.retryWithDelay(function() -- line: 88
        -- upvalues: RuntimeLib (copy), default (copy)
        return RuntimeLib.Promise.new(function(p7, p8) -- line: 89
            -- upvalues: RuntimeLib (copy), default (copy)
            local v11, v12 = RuntimeLib.try(function() -- line: 90
                -- upvalues: p7 (copy), p8 (copy), RuntimeLib (copy), default (copy)
                local v13 = default.Client:Get("RetrieveAllGlobalOreGenerators"):CallServer()

                if not v13 then
                    return RuntimeLib.TRY_RETURN, { p8("No ore generator data from the server") }
                end

                p7(v13)
            end, function(p9) -- line: 96
                -- upvalues: p8 (copy)
                p8(p9)
            end)

            if v11 then
                return unpack(v12)
            end
        end)
    end, 3, 1)
end

function self.initializeDisabledPrompts(p10) -- line: 105
    if next(p10.fixPrompts) ~= nil and next(p10.disruptionPrompts) ~= nil then
        return
    end

    table.clear(p10.fixPrompts)
    table.clear(p10.disruptionPrompts)
    p10:setupOreGenProximityPrompts():await()
end

function self.setupOreGenProximityPrompts(p11) -- line: 112
    -- upvalues: RuntimeLib (copy)
    return p11:tryRetrieveAllOreGenerators():andThen(function(p12) -- line: 113
        -- upvalues: p11 (copy)
        for v14, v15 in p12 do
            local _ = v14 - 1
            local v16 = p11:createOreGeneratorProximityPrompt(v15.adornee, v15.id, false)
            local v17 = p11:createOreGeneratorProximityPrompt(v15.adornee, v15.id, true)

            p11.fixPrompts[v15.id] = v16
            p11.disruptionPrompts[v15.id] = v17
        end
    end, function() -- line: 128
        -- upvalues: RuntimeLib (copy)
        return RuntimeLib.Promise.new(function(_, p14) -- line: 129
            return p14("Failed to create Infected Disruptor proximity prompts.")
        end)
    end)
end

function self.createOreGeneratorProximityPrompt(_, p16, p17, p18) -- line: 134
    -- upvalues: AudioManager (copy), KnitClient2 (copy), default (copy), GameSound (copy)
    local t4 = if p18 then { "DisruptOreGenerator", 9, "Disrupt Generator" } else { "FixOreGenerator", 5, "Fix Generator" }
    local v18 = t4[1]
    local v19 = t4[2]
    local v20 = t4[3]
    local v21 = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
        RequiresLineOfSight = true,
        MaxActivationDistance = 12,
        Enabled = false,
        Name = v18 .. "-" .. p17,
        HoldDuration = v19,
        Parent = p16,
        ActionText = v20
    })

    v21.Triggered:Connect(function() -- line: 148
        -- upvalues: p17 (copy), p18 (copy), AudioManager (copy), default (copy), GameSound (copy)
        AudioManager:playAudio(if p18 then GameSound.TESLA_SHORT_CIRCUIT_1 else GameSound.GATHER_BOT_CONSTRUCTION)
        default.Client:Get("OreGeneratorDisruptionStatusUpdate"):SendToServer({
            generatorId = p17,
            isDisrupted = p18
        })
    end)

    return v21
end

function self.enableActiveDisruptionPrompts(p19) -- line: 158
    -- upvalues: RuntimeLib (copy)
    return p19:tryRetrieveAllOreGenerators():andThen(function(p20) -- line: 159
        -- upvalues: p19 (copy)
        local function v23(p21) -- line: 161
            return not p21.isDisrupted
        end

        local t5 = {}
        local n1 = 0

        for v24, v25 in p20 do
            local _ = v24 - 1

            if not v25.isDisrupted == true then
                n1 += 1
                t5[n1] = v25
            end
        end

        for v26, v27 in t5 do
            local _ = v26 - 1

            if p19.disruptionPrompts[v27.id] ~= nil then
                p19.disruptionPrompts[v27.id].Enabled = true
            end
        end
    end, function() -- line: 186
        -- upvalues: RuntimeLib (copy)
        return RuntimeLib.Promise.new(function(_, p23) -- line: 187
            return p23("Failed to create Infected Disruptor proximity prompts.")
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
