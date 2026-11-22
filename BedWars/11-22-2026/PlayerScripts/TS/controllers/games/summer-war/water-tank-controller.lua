-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, GameQueryUtil, AudioManager, WatchCollectionTag = out.DeviceUtil, out.GameQueryUtil, out.AudioManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, Workspace = services.Players, services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local WaterType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "water-gun", "water-gun-util").WaterType
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "items", "water-guns", "water-gun-util")
local WATER_ATTRIBUTE, WATER_REFILL_PER_TICK = v1.WATER_ATTRIBUTE, v1.WATER_REFILL_PER_TICK
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 31
        return "WaterTankController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 37
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 41
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.SUMMER_WARS })
    p1.Name = "WaterTankController"
    p1.prompts = {}
end

function self.KnitStart(p2) -- line: 46
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(p3) -- line: 49
    -- upvalues: DeviceUtil (copy), AudioManager (copy), WatchCollectionTag (copy), Maid (copy), make (copy), Players (copy), RunService (copy), ClientSyncEvents (copy), EntityUtil (copy), ItemType (copy), WATER_ATTRIBUTE (copy), WATER_REFILL_PER_TICK (copy), default (copy), GameSound (copy), Theme (copy)
    WatchCollectionTag("WaterTank", function(p4) -- line: 50
        -- upvalues: p3 (copy), DeviceUtil (copy), AudioManager (copy), Maid (copy), make (copy), Players (copy), RunService (copy), ClientSyncEvents (copy), EntityUtil (copy), ItemType (copy), WATER_ATTRIBUTE (copy), WATER_REFILL_PER_TICK (copy), default (copy), GameSound (copy), Theme (copy)
        local v4 = Maid.new()
        local v5 = false
        local v6 = make("ProximityPrompt", {
            ActionText = "Refill Water",
            ObjectText = "Water Tank",
            RequiresLineOfSight = false,
            MaxActivationDistance = 10,
            HoldDuration = 2,
            Parent = p4,
            KeyboardKeyCode = Theme.promptKeyboardKey,
            ClickablePrompt = DeviceUtil.isMobileControls()
        })

        p3:updateWaterTankType(p4)
        p4:GetAttributeChangedSignal("WaterType"):Connect(function() -- line: 64
            -- upvalues: p4 (copy), p3 (copy)
            p3:updateWaterTankType(p4)
        end)

        local v7

        v6.Triggered:Connect(function(_) -- line: 68
            -- upvalues: p4 (copy), v7 (ref), EntityUtil (copy), ItemType (copy), default (copy)
            print("Trigger")

            local v8 = EntityUtil:getLocalPlayerEntity()

            if v8 ~= nil then
                v8 = v8:getHandItemInstanceFromCharacter()

                if v8 ~= nil then
                    v8 = v8.Name
                end
            end

            if v8 == ItemType.EMPTY_BALLOON then
                default.Client:Get("FillWaterBalloon"):SendToServer({
                    waterTank = p4
                })
            else
                default.Client:Get("WaterTankRefillStop"):SendToServer()
            end

            local v9 = v7

            if v9 ~= nil then
                v9:Stop()
            end
        end)
        v6.PromptButtonHoldBegan:Connect(function(_) -- line: 90
            -- upvalues: p4 (copy), v5 (ref), v6 (copy), v7 (ref), AudioManager (copy), Players (copy), EntityUtil (copy), ItemType (copy), WATER_ATTRIBUTE (copy), default (copy), GameSound (copy)
            v5 = true

            local v10 = EntityUtil:getLocalPlayerEntity()

            if v10 ~= nil then
                v10 = v10:getHandItemInstanceFromCharacter()

                if v10 ~= nil then
                    v10 = v10.Name
                end
            end

            if v10 ~= ItemType.EMPTY_BALLOON then
                default.Client:Get("WaterTankRefillStart"):SendToServer({
                    waterTank = p4
                })
            end

            local v12 = math.max(0, 5 - v6.HoldDuration)
            local Attribute = Players.LocalPlayer:GetAttribute(WATER_ATTRIBUTE)

            if Attribute == nil then
                Attribute = 0
            end

            local WATER_CAPACITY = Players.LocalPlayer:GetAttribute("WATER_CAPACITY")

            if WATER_CAPACITY == nil then
                WATER_CAPACITY = 100
            end

            local _ = Attribute / WATER_CAPACITY

            v7 = AudioManager:playAudioPlayer(GameSound.WATER_FILL_UP)
            v7.TimePosition = math.max(0, v12)
        end)
        v6.PromptShown:Connect(function() -- line: 121
            -- upvalues: p4 (copy), v4 (copy), v5 (ref), v6 (copy), Players (copy), RunService (copy), ClientSyncEvents (copy), EntityUtil (copy), ItemType (copy), WATER_ATTRIBUTE (copy), WATER_REFILL_PER_TICK (copy)
            print("Shown")

            local Attribute = Players.LocalPlayer:GetAttribute(WATER_ATTRIBUTE)

            if Attribute == nil then
                Attribute = 0
            end

            local WATER_CAPACITY = Players.LocalPlayer:GetAttribute("WATER_CAPACITY")

            if WATER_CAPACITY == nil then
                WATER_CAPACITY = 100
            end

            local v15 = math.ceil((WATER_CAPACITY - Attribute) / WATER_REFILL_PER_TICK) / 2
            local v16 = v15
            local v17 = EntityUtil:getLocalPlayerEntity()

            if v17 ~= nil then
                v17 = v17:getHandItemInstanceFromCharacter()
            end

            if v17 ~= nil then
                v17 = v17.Name
            end

            local v18, v19

            if v17 == ItemType.EMPTY_BALLOON then
                v16 = 1
                v18 = "Fill Water Balloon"
                v19 = 1
            else
                if Players.LocalPlayer:GetAttribute("WaterType") == p4:GetAttribute("WaterType") then
                    v19 = v15
                else
                    v16 = 5
                    v19 = 5
                end

                v18 = "Refill Water"
            end

            v6.ActionText = v18

            if v6.HoldDuration ~= v19 then
                v6.HoldDuration = v19
                v6.Enabled = false
                task.delay(0.25, function() -- line: 154
                    -- upvalues: v6 (copy)
                    v6.Enabled = true
                end)
            end

            v4:GiveTask(ClientSyncEvents.HandItemRendered:connect(function(p7) -- line: 158
                -- upvalues: v16 (ref), v6 (copy), EntityUtil (copy), ItemType (copy)
                local entity = p7.entity
                local v20 = EntityUtil:getLocalPlayerEntity()

                if v20 ~= nil then
                    v20 = v20:getInstance()
                end

                if entity ~= v20 then
                    return
                end

                local v21 = "Refill Water"

                if p7.itemType == ItemType.EMPTY_BALLOON then
                    v16 = 1
                    v21 = "Fill Water Balloon"
                end

                v6.Enabled = false
                v6.ActionText = v21
                task.delay(0.1, function() -- line: 173
                    -- upvalues: v6 (copy)
                    v6.Enabled = true
                end)
            end))
            v4:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal(WATER_ATTRIBUTE):Connect(function() -- line: 178
                -- upvalues: v5 (ref), v6 (copy), Players (copy), RunService (copy), WATER_ATTRIBUTE (copy), WATER_REFILL_PER_TICK (copy)
                if v5 then
                    return nil
                end

                local Attribute = Players.LocalPlayer:GetAttribute(WATER_ATTRIBUTE)

                if Attribute == nil then
                    Attribute = 0
                end

                local WATER_CAPACITY = Players.LocalPlayer:GetAttribute("WATER_CAPACITY")

                if WATER_CAPACITY == nil then
                    WATER_CAPACITY = 100
                end

                local v23 = math.ceil((WATER_CAPACITY - Attribute) / WATER_REFILL_PER_TICK) / 2

                if v6.HoldDuration == v23 then
                    return
                end

                v6.HoldDuration = v23
                v6.Enabled = false
                RunService.Heartbeat:Wait()
                v6.Enabled = true
            end))
            v4:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("WATER_CAPACITY"):Connect(function() -- line: 200
                -- upvalues: v5 (ref), v6 (copy), Players (copy), RunService (copy), WATER_ATTRIBUTE (copy), WATER_REFILL_PER_TICK (copy)
                if v5 then
                    return nil
                end

                local Attribute = Players.LocalPlayer:GetAttribute(WATER_ATTRIBUTE)

                if Attribute == nil then
                    Attribute = 0
                end

                local WATER_CAPACITY = Players.LocalPlayer:GetAttribute("WATER_CAPACITY")

                if WATER_CAPACITY == nil then
                    WATER_CAPACITY = 100
                end

                v6.HoldDuration = math.ceil((WATER_CAPACITY - Attribute) / WATER_REFILL_PER_TICK) / 2
                v6.Enabled = false
                RunService.Heartbeat:Wait()
                v6.Enabled = true
            end))
        end)
        v6.PromptHidden:Connect(function() -- line: 221
            -- upvalues: v4 (copy)
            v4:DoCleaning()
        end)
        v6.PromptButtonHoldEnded:Connect(function(_) -- line: 224
            -- upvalues: v5 (ref), v7 (ref), default (copy)
            v5 = false
            default.Client:Get("WaterTankRefillStop"):SendToServer()

            local v26 = v7

            if v26 ~= nil then
                v26:Stop()
            end
        end)
    end)
end

function self.createRay(_, p10) -- line: 234
    -- upvalues: GameQueryUtil (copy), make (copy), Workspace (copy)
    local v27 = Color3.fromRGB(0, 163, 255)
    local v28 = make("Part", {
        CastShadow = false,
        Size = Vector3.new(1, 12, 12),
        Orientation = Vector3.new(0, 0, 90),
        Transparency = 0.25,
        Anchored = true,
        CanCollide = false,
        CanQuery = false,
        CanTouch = false,
        Parent = Workspace,
        CFrame = p10.CFrame,
        Shape = Enum.PartType.Cylinder,
        Color = v27,
        Material = Enum.Material.ForceField
    })

    GameQueryUtil:setQueryIgnored(v28, true)

    return v28
end

function self.updateWaterTankType(_, p12) -- line: 254
    -- upvalues: WaterType (copy)
    local v29 = Color3.fromRGB(0, 110, 255)
    local v30 = Color3.fromRGB(255, 255, 255)
    local WaterType2 = p12:GetAttribute("WaterType")
    local v31 = "Water Tank"

    if WaterType2 == WaterType.FROSTY then
        v29 = Color3.fromRGB(255, 255, 255)
        v31 = "Ice Water Tank"
        v30 = Color3.fromRGB(134, 255, 219)
    elseif WaterType2 == WaterType.SLIME then
        v29 = Color3.fromRGB(0, 255, 13)
        v31 = "Slime Liquid Tank"
        v30 = Color3.fromRGB(200, 255, 0)
    end

    local v32 = p12:WaitForChild("Effect", 1)
    local v33 = if v32 == nil then v32 else v32:FindFirstChildOfClass("ParticleEmitter")

    if v32 ~= nil then
        v32 = v32:FindFirstChildOfClass("BillboardGui")
    end

    if v33 then
        v33.Color = ColorSequence.new(v29)
    end

    if v32 then
        local Frame = v32:FindFirstChild("Frame")

        if Frame ~= nil then
            Frame = Frame:FindFirstChild("Title")
        end

        if Frame then
            Frame.Text = v31
            Frame.TextColor3 = v29

            if v29 == Color3.fromRGB(255, 255, 255) then
                Frame.TextStrokeColor3 = Color3.fromRGB(0, 110, 255)
                Frame.TextStrokeTransparency = 0
            else
                Frame.TextStrokeTransparency = 1
            end
        end
    end

    local v34 = p12:WaitForChild("Watertank", 1)

    if v34 ~= nil then
        v34 = v34:FindFirstChildOfClass("SurfaceAppearance")
    end

    if v34 then
        v34.Color = v30
    end
end

KnitClient.CreateController(self.new())

return nil
