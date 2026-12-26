-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, RandomUtil, AudioManager = out.DeviceUtil, out.RandomUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local InQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InQuad
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local signal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "signal")
local Indicator = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "items", "metal-detector", "indicator").Indicator
local v2 = RuntimeLib.import(script, script.Parent.Parent.Parent, "global", "interaction", "interaction-registry-controller")
local InteractionCategory, InteractionPriority = v2.InteractionCategory, v2.InteractionPriority
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 37
        return "MurdererHiddenWoolController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 43
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 47
    -- upvalues: HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.registered = false
    p1.Name = "MurdererHiddenWoolController"
    p1.sheepMap = {}
    p1.usingShear = false
end

function self.KnitStart(p2) -- line: 54
    -- upvalues: make (copy), CollectionService (copy), ReplicatedStorage (copy), Workspace (copy), HandKnitController (copy), AnimationType (copy), GameAnimationUtil (copy), default (copy)
    HandKnitController.KnitStart(p2)
    default.Client:Get("SpawnHiddenWool"):Connect(function(p3) -- line: 56
        -- upvalues: p2 (copy), make (copy), CollectionService (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy)
        local clone = ReplicatedStorage.Assets.Effects.WoolSheep:Clone()

        if not clone then
            return
        end

        local PrimaryPart = clone.PrimaryPart

        if not PrimaryPart then
            return nil
        end

        p2.sheepMap[p3.secret] = clone
        clone:SetAttribute("Secret", p3.secret)
        p3.position -= Vector3.new(0, 0.5, 0)
        clone.PrimaryPart.CFrame = CFrame.new(p3.position)
        clone.Parent = Workspace
        make("BodyForce", {
            Name = "AntiGravity",
            Force = Vector3.new(0, PrimaryPart.AssemblyMass * Workspace.Gravity, 0),
            Parent = PrimaryPart
        })
        GameAnimationUtil:playAnimation(clone, AnimationType.SHEEP_IDLE, {
            looped = true
        })
        p2:wander(clone)

        if p2.usingShear then
            CollectionService:AddTag(clone.PrimaryPart, "WoolSheep")
        end
    end)
    default.Client:Get("DeleteWoolEvent"):Connect(function(p4) -- line: 87
        -- upvalues: p2 (copy)
        local v6 = p2.sheepMap[p4.secret]

        p2.sheepMap[p4.secret] = nil
        task.delay(0.3, function() -- line: 94
            -- upvalues: v6 (copy), p2 (copy)
            if v6 then
                p2:sheepAnimation(v6)
            end
        end)
    end)
end

function self.isRelevantItem(_, p6) -- line: 101
    -- upvalues: ItemType (copy)
    return p6.itemType == ItemType.WOOL_SHEAR
end

function self.onEnable(p7, _, _) -- line: 104
    -- upvalues: InQuad (copy), Maid (copy), src2 (copy), CollectionService (copy), Players (copy), RunService (copy), Workspace (copy), signal (copy), Indicator (copy), EntityUtil (copy)
    p7.usingShear = true

    if not p7.registered then
        p7:initSheepPrompt()
        p7.registered = true
    end

    p7:enableSheepPrompt()
    p7.maid = Maid.new()
    p7:highlightSheep()

    local v7, v8 = src2.createBinding(UDim2.fromScale(0.5, 0.5))
    local v9, v10 = src2.createBinding(0)
    local v11 = signal.new()
    local v12 = src2.createRef()

    p7.maid:GiveTask(v11)

    local v13 = src2.mount(src2.createElement("ScreenGui", {
        ResetOnSpawn = false,
        IgnoreGuiInset = true
    }, {
        src2.createElement("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            BackgroundTransparency = 1,
            [src2.Ref] = v12
        }),
        src2.createElement(Indicator, {
            position = v7,
            rotation = v9,
            activatedSignal = v11
        })
    }), Players.LocalPlayer:FindFirstChildOfClass("PlayerGui"))

    p7.maid:GiveTask(function() -- line: 134
        -- upvalues: v13 (copy), src2 (copy)
        src2.unmount(v13)
    end)
    p7.maid:GiveTask(RunService.Heartbeat:Connect(function() -- line: 138
        -- upvalues: p7 (copy), v8 (copy), v10 (copy), v11 (copy), v12 (copy), InQuad (copy), CollectionService (copy), Workspace (copy), EntityUtil (copy)
        local v14 = EntityUtil:getLocalPlayerEntity()
        local v15 = if v14 == nil then v14 else v14:getInstance():GetPrimaryPartCFrame().Position

        if v14 == nil or v15 == nil then
            return nil
        end

        if p7.lastTrackedHiddenMetal then
            if p7.lastTrackedHiddenMetal.model:IsDescendantOf(Workspace) == false then
                p7.lastTrackedHiddenMetal = nil

                return nil
            end

            local PrimaryPart = p7.lastTrackedHiddenMetal.model.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = PrimaryPart.Position
            end

            if not PrimaryPart then
                return nil
            end

            local Magnitude = (PrimaryPart - v15).Magnitude
            local v16 = v12:getValue()
            local AbsolutePosition, AbsoluteSize = v16.AbsolutePosition, v16.AbsoluteSize
            local v17 = Workspace.CurrentCamera:WorldToViewportPoint(PrimaryPart)
            local v18 = Vector2.new(v17.X, v17.Y)

            if v17.Z < 0 then
                v18 = AbsoluteSize + AbsolutePosition - v18 + AbsolutePosition
            end

            local v19 = v18 - AbsolutePosition
            local v20 = math.atan2(v19.Y, v19.X)
            local v21 = AbsolutePosition + Vector2.new(math.cos(v20) * 80, math.sin(v20) * 80)

            v8(UDim2.fromOffset(v21.X, v21.Y))
            v10((math.deg(v20)))

            if p7.lastTrackedHiddenMetal.nextBeep < time() then
                local t5 = {}

                for v22, v23 in p7.lastTrackedHiddenMetal do
                    t5[v22] = v23
                end

                t5.nextBeep = time() + InQuad(200 - Magnitude, 4, 3, 200)
                p7.lastTrackedHiddenMetal = t5
                v11:Fire(InQuad(200 - Magnitude, 4, 3, 200))

                if Magnitude > 200 then
                    p7.lastTrackedHiddenMetal = nil
                end
            end
        else
            local n1 = 200
            local Parent

            for _, v24 in CollectionService:GetTagged("WoolSheep") do
                local Parent2 = v24.Parent
                local Magnitude = (Parent2:GetPrimaryPartCFrame().Position - v15).Magnitude

                if Magnitude < n1 then
                    Parent = Parent2
                    n1 = Magnitude
                end
            end

            if Parent then
                p7.lastTrackedHiddenMetal = {
                    model = Parent,
                    nextBeep = time() + 2,
                    nextRevealLocation = time() + 2
                }
            end
        end
    end))
end

function self.onDisable(p10) -- line: 214
    p10.usingShear = false
    p10:disableSheepPrompt()

    if p10.maid then
        p10.maid:DoCleaning()
        p10.maid = nil
    end
end

function self.getWool(_, p12) -- line: 222
    -- upvalues: default (copy)
    local Secret = p12:GetAttribute("Secret")
    local v25 = default.Client:Get("GetWool"):CallServer({
        secret = Secret
    })

    if v25 == nil then
        v25 = false
    end

    return v25
end

function self.sheepAnimation(_, p14) -- line: 232
    -- upvalues: AnimationType (copy), GameAnimationUtil (copy)
    GameAnimationUtil:playAnimation(p14, AnimationType.SHEEP_JUMP)
    task.delay(0.5, function() -- line: 234
        -- upvalues: p14 (copy)
        p14:Destroy()
    end)
end

function self.initSheepPrompt(p15) -- line: 238
    -- upvalues: DeviceUtil (copy), AudioManager (copy), KnitClient (copy), Players (copy), InteractionCategory (copy), InteractionPriority (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), GameSound (copy)
    KnitClient.Controllers.InteractionRegistryController:RegisterInteraction({
        interactionLabel = "Shear",
        interactionObjectText = "Get Wool",
        interactionTag = "WoolSheep",
        maxActivationDistance = 5,
        holdDuration = 3,
        removePromptOnInteract = true,
        clickablePrompt = DeviceUtil.isMobileControls(),
        priority = InteractionPriority.OTHER,
        category = InteractionCategory.OTHER,
        onInteracted = function(p16, p17, p18) -- onInteracted | line: 249
            -- upvalues: p15 (copy), AudioManager (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), GameSound (copy)
            if p16 ~= Players.LocalPlayer then
                return
            end

            GameAnimationUtil:playAnimation(p16, AnimationType.PUNCH)

            local v26 = EntityUtil:getEntity(p16)

            if v26 ~= nil then
                v26 = v26:isAlive()
            end

            if not v26 then
                return nil
            end

            local v27 = p15:getWool(p17.Parent)

            p18:Destroy()

            if v27 then
                AudioManager:playAudio(GameSound.WOOL_BREAK)
            end
        end
    })
end

function self.enableSheepPrompt(p19) -- line: 271
    -- upvalues: CollectionService (copy)
    for v28, v29 in p19.sheepMap do
        CollectionService:AddTag(({
            v28,
            v29
        })[2].PrimaryPart, "WoolSheep")
    end
end

function self.disableSheepPrompt(p20) -- line: 277
    -- upvalues: KnitClient2 (copy)
    for v30, v31 in p20.sheepMap do
        local t8 = {
            v30,
            v31
        }

        KnitClient2.Controllers.InteractionRegistryController:removePrompt(t8[2].PrimaryPart, "WoolSheep")
    end
end

function self.wander(_, p22) -- line: 283
    -- upvalues: RandomUtil (copy), RunService (copy), AnimationType (copy), GameAnimationUtil (copy)
    local PrimaryPartPosition = p22.PrimaryPart.Position
    local t9 = {
        PrimaryPartPosition,
        PrimaryPartPosition + Vector3.new(2, 0, 0),
        PrimaryPartPosition + Vector3.new(2, 0, 2),
        PrimaryPartPosition + Vector3.new(2, 0, -2),
        PrimaryPartPosition + Vector3.new(0, 0, 2),
        PrimaryPartPosition + Vector3.new(-2, 0, 2),
        PrimaryPartPosition + Vector3.new(-2, 0, -2),
        PrimaryPartPosition + Vector3.new(0, 0, -2),
        PrimaryPartPosition + Vector3.new(-2, 0, 0)
    }
    local n2 = 0
    local v32 = PrimaryPartPosition
    local Unit
    local v33 = false
    local connection

    connection = RunService.Heartbeat:Connect(function(p23) -- line: 306
        -- upvalues: p22 (copy), PrimaryPartPosition (copy), t9 (copy), n2 (ref), v32 (ref), Unit (ref), v33 (ref), connection (ref), RandomUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
        if not p22.PrimaryPart then
            connection:Disconnect()

            return nil
        end

        local PrimaryPartPosition2 = p22.PrimaryPart.Position

        if (PrimaryPartPosition2 - PrimaryPartPosition).Magnitude > 20 then
            connection:Disconnect()
        end

        if (PrimaryPartPosition2 - v32).Magnitude == 0 then
            if not v33 then
                n2 = 0
                v33 = true
                GameAnimationUtil:playAnimation(p22, AnimationType.SHEEP_IDLE, {
                    looped = true
                })

                return nil
            end

            if n2 < 4 then
                n2 += p23

                return nil
            end

            v33 = false
            v32 = RandomUtil.fromList(unpack(t9))

            if PrimaryPartPosition2 == v32 then
                return nil
            end

            GameAnimationUtil:playAnimation(p22, AnimationType.SHEEP_WALK, {
                looped = true
            })
            p22.PrimaryPart.CFrame = CFrame.new(PrimaryPartPosition2, v32)
            Unit = (v32 - PrimaryPartPosition2).Unit
        end

        if not Unit then
            return nil
        end

        local v34 = PrimaryPartPosition2 + Unit * p23

        if (v34 - PrimaryPartPosition2).Magnitude > (v32 - PrimaryPartPosition2).Magnitude then
            v34 = v32
        end

        p22.PrimaryPart.Position = v34
    end)
end

function self.highlightSheep(p24) -- line: 354
    -- upvalues: v1 (copy), make (copy)
    local v35 = v1.values(p24.sheepMap)

    local function v36(p25) -- line: 356
        -- upvalues: p24 (copy), make (copy)
        local v37 = make("Highlight", {
            Enabled = true,
            FillTransparency = 1,
            OutlineTransparency = 0,
            DepthMode = Enum.HighlightDepthMode.Occluded,
            FillColor = Color3.fromRGB(0, 255, 238),
            OutlineColor = Color3.fromRGB(255, 255, 255),
            Parent = p25
        })
        local maid = p24.maid

        if maid ~= nil then
            maid:GiveTask(v37)
        end
    end

    for v38, v39 in v35 do
        v36(v39, v38 - 1, v35)
    end
end

KnitClient.CreateController(self.new())

return nil
