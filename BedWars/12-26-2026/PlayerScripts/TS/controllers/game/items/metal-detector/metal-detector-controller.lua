-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local InQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InQuad
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, RunService, Workspace = services.CollectionService, services.Players, services.RunService, services.Workspace
local signal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "signal")
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Indicator = RuntimeLib.import(script, script.Parent, "indicator").Indicator
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "MetalDetectorController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 34
    -- upvalues: HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "MetalDetectorController"
end

function self.KnitStart(p2) -- line: 38
    -- upvalues: HandKnitController (copy)
    HandKnitController.KnitStart(p2)
end

function self.isRelevantItem(_, p4) -- line: 41
    -- upvalues: ItemType (copy)
    return p4.itemType == ItemType.METAL_DETECTOR
end

function self.onEnable(p5, _, _) -- line: 44
    -- upvalues: AudioManager (copy), InQuad (copy), Maid (copy), src (copy), CollectionService (copy), Players (copy), RunService (copy), Workspace (copy), signal (copy), EntityUtil (copy), GameSound (copy), Indicator (copy)
    p5.maid = Maid.new()

    local v3, v4 = src.createBinding(UDim2.fromScale(0.5, 0.5))
    local v5, v6 = src.createBinding(0)
    local v7 = signal.new()
    local v8 = src.createRef()

    p5.maid:GiveTask(v7)

    local v9 = src.mount(src.createElement("ScreenGui", {
        ResetOnSpawn = false,
        IgnoreGuiInset = true
    }, {
        src.createElement("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            BackgroundTransparency = 1,
            [src.Ref] = v8
        }),
        src.createElement(Indicator, {
            position = v3,
            rotation = v5,
            activatedSignal = v7
        })
    }), Players.LocalPlayer:FindFirstChildOfClass("PlayerGui"))

    p5.maid:GiveTask(function() -- line: 67
        -- upvalues: v9 (copy), src (copy)
        src.unmount(v9)
    end)

    local function v10(p8) -- line: 71
        -- upvalues: CollectionService (copy)
        for _, v11 in CollectionService:GetTagged("hidden-metal") do
            for _, child in v11:GetChildren() do
                if child:IsA("ProximityPrompt") then
                    child.Enabled = p8
                end
            end
        end
    end

    v10(true)
    p5.maid:GiveTask(function() -- line: 81
        -- upvalues: v10 (copy)
        return v10(false)
    end)
    p5.maid:GiveTask(RunService.Heartbeat:Connect(function() -- line: 85
        -- upvalues: p5 (copy), v4 (copy), v6 (copy), v7 (copy), v8 (copy), AudioManager (copy), InQuad (copy), CollectionService (copy), Workspace (copy), EntityUtil (copy), GameSound (copy)
        local v12 = EntityUtil:getLocalPlayerEntity()
        local v13 = if v12 == nil then v12 else v12:getInstance():GetPivot().Position

        if v12 == nil or v13 == nil then
            return nil
        end

        if p5.lastTrackedHiddenMetal then
            if p5.lastTrackedHiddenMetal.model:IsDescendantOf(Workspace) == false then
                p5.lastTrackedHiddenMetal = nil

                return nil
            end

            local Position = p5.lastTrackedHiddenMetal.model:GetPivot().Position
            local Magnitude = (Position - v13).Magnitude
            local v14 = v8:getValue()
            local AbsolutePosition, AbsoluteSize = v14.AbsolutePosition, v14.AbsoluteSize
            local v15 = Workspace.CurrentCamera:WorldToViewportPoint(Position)
            local v16 = Vector2.new(v15.X, v15.Y)

            if v15.Z < 0 then
                v16 = AbsoluteSize + AbsolutePosition - v16 + AbsolutePosition
            end

            local v17 = v16 - AbsolutePosition
            local v18 = math.atan2(v17.Y, v17.X)
            local v19 = AbsolutePosition + Vector2.new(math.cos(v18) * 80, math.sin(v18) * 80)

            v4(UDim2.fromOffset(v19.X, v19.Y))
            v6((math.deg(v18)))

            if p5.lastTrackedHiddenMetal.nextBeep < time() then
                local t4 = {}

                for v20, v21 in p5.lastTrackedHiddenMetal do
                    t4[v20] = v21
                end

                t4.nextBeep = time() + InQuad(200 - Magnitude, 1, -0.9, 200)
                p5.lastTrackedHiddenMetal = t4
                AudioManager:playAudio(GameSound.METAL_DETECTOR_BEEP)
                v7:Fire(InQuad(200 - Magnitude, 2, 20, 200))

                if Magnitude > 200 then
                    p5.lastTrackedHiddenMetal = nil
                end
            end
        else
            for _, v22 in CollectionService:GetTagged("hidden-metal") do
                if (v22:GetPivot().Position - v13).Magnitude < 200 then
                    p5.lastTrackedHiddenMetal = {
                        model = v22,
                        nextBeep = time() + 1,
                        nextRevealLocation = time() + 1
                    }
                end
            end
        end
    end))
end

function self.onDisable(p9) -- line: 148
    if p9.maid then
        p9.maid:DoCleaning()
        p9.maid = nil
    end
end

KnitClient.CreateController(self.new())

return nil
