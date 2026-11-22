-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, DeviceUtil, ExpireList, AudioManager = out.AudioCategory, out.DeviceUtil, out.ExpireList, out.AudioManager
local WatchCollectionTag = out.WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local VendingMachineConst = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "items", "vending-machine", "vending-machine-const").VendingMachineConst
local VendingMachineState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "items", "vending-machine", "vending-machine-state").VendingMachineState
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 32
        return "VendingMachineController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 38
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 42
    -- upvalues: ExpireList (copy), KnitController (copy), default2 (copy)
    KnitController.constructor(p1)
    p1.Name = "VendingMachineController"
    p1.animationCooldowns = ExpireList.new(2)
    p1.vendingMachineNamespace = default2.Client:GetNamespace("VendingMachine")
end

function self.KnitStart(p2) -- line: 48
    -- upvalues: default (copy), AudioCategory (copy), DeviceUtil (copy), AudioManager (copy), WatchCollectionTag (copy), KnitClient2 (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), getItemMeta (copy), VendingMachineConst (copy), VendingMachineState (copy), default2 (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("VendingMachine", function(p3) -- line: 50
        -- upvalues: DeviceUtil (copy), KnitClient2 (copy), Maid (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), getItemMeta (copy), VendingMachineConst (copy), VendingMachineState (copy), default2 (copy)
        local v3 = getItemMeta(VendingMachineConst.COST_ITEM)
        local v4 = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
            ObjectText = "Use Vending Machine",
            RequiresLineOfSight = false,
            MaxActivationDistance = 8,
            HoldDuration = 1,
            Parent = p3,
            ActionText = tostring(VendingMachineConst.COST_AMOUNT) .. " " .. v3.displayName,
            ClickablePrompt = DeviceUtil.isMobileControls()
        })

        p3:GetAttributeChangedSignal("VendingMachineState"):Connect(function() -- line: 61
            -- upvalues: p3 (copy), v4 (copy), VendingMachineState (copy)
            if p3:GetAttribute("VendingMachineState") == VendingMachineState.IDLE then
                v4.Enabled = true
            else
                v4.Enabled = false
            end
        end)
        v4.PromptButtonHoldBegan:Connect(function(_) -- line: 69
            -- upvalues: v4 (copy), Maid (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy)
            local v5 = Maid.new()
            local v6 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.OPEN_CRATE)

            v5:GiveTask(function() -- line: 72
                -- upvalues: v6 (copy)
                if v6 ~= nil then
                    v6:Stop()
                end

                if v6 ~= nil then
                    v6:Destroy()
                end
            end)
            v4.PromptButtonHoldEnded:Connect(function() -- line: 82
                -- upvalues: v5 (copy)
                v5:DoCleaning()
            end)
        end)
        v4.Triggered:Connect(function(_) -- line: 86
            -- upvalues: p3 (copy), default2 (copy)
            default2.Client:GetNamespace("VendingMachine"):Get("OpenVendingMachine"):CallServer(p3)
        end)
    end)
    WatchCollectionTag("VendingMachine", function(p6) -- line: 91
        -- upvalues: default (copy), Maid (copy), RunService (copy), Workspace (copy)
        local v7 = p6:WaitForChild("LuckyBlock", 5)

        if not v7 then
            default.Warn("VendingMachineController: \"LuckyBlock\" did not appear under " .. p6:GetFullName())

            return nil
        end

        local Position = v7.Position
        local v8 = Maid.new()
        local v9 = Workspace:GetServerTimeNow()

        v8:GiveTask(RunService.Heartbeat:Connect(function(p7) -- line: 100
            -- upvalues: v7 (copy), Position (copy), v9 (ref)
            v9 += p7

            local v12 = Vector3.new(0, math.sin(v9 / 2) * 1 + 0.3, 0)

            v7.CFrame = CFrame.new(Position + v12) * CFrame.Angles(math.sin(v9 / 3) * 3.141592653589793 * 2, math.cos(v9 / 4) * 3.141592653589793 * 2, math.sin(v9 / 3.5) * 3.141592653589793 * 2 + 1.0471975511965976)
        end))
        v7.AncestryChanged:Connect(function(_, p9) -- line: 109
            -- upvalues: v8 (copy)
            if p9 == nil then
                v8:DoCleaning()
            end
        end)
    end)
    p2.vendingMachineNamespace:OnEvent("VendingMachineSelfDestruct", function(p10) -- line: 116
        -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
        local v20 = p10 + Vector3.new(0, 5, 0)

        task.spawn(function() -- line: 120
            -- upvalues: v20 (copy), AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.TNT_EXPLODE_1, {
                rollOffMaxDistance = 100,
                position = v20,
                category = AudioCategory.EFFECTS
            })

            local clone = ReplicatedStorage.Assets.Effects.RocketLauncherExplode:Clone()

            clone.Parent = Workspace
            clone:PivotTo(CFrame.new(v20))
            KnitClient2.Controllers.FancyExplosionController:createExplosion({
                radius = 15,
                randomSizeOffset = 10,
                randomPositionOffset = 1,
                rotationSpeed = 15,
                inDuration = 0.3,
                outDuration = 0.3,
                position = v20,
                model = clone
            }):await()
            clone:Destroy()
        end)

        local n1 = 0
        local v21 = false

        while true do
            if v21 then
                n1 += 1
            else
                v21 = true
            end

            if n1 < math.random() * 2 + 2 then
                task.spawn(function() -- line: 153
                    -- upvalues: v20 (copy), ReplicatedStorage (copy), Workspace (copy)
                    local clone = ReplicatedStorage.Assets.Effects.RocketLauncherDebris:Clone()

                    clone.Parent = Workspace
                    clone.Position = v20

                    local v22 = math.random() * 3.141592653589793 * 2

                    clone:ApplyImpulse(Vector3.new(math.cos(v22) * 40, 70, math.sin(v22) * 40) * clone.Mass)
                    task.wait(1)
                    clone:Destroy()
                end)
                continue
            end

            break
        end
    end)
end

function self.getClosestVendingMachine(_, p12) -- line: 169
    -- upvalues: CollectionService (copy)
    local VendingMachine = CollectionService:GetTagged("VendingMachine")

    local function v25(p13, p14) -- line: 171
        -- upvalues: p12 (copy)
        return (p13.Position - p12).Magnitude < (p14.Position - p12).Magnitude
    end

    table.sort(VendingMachine, v25)

    local function v26(_) -- line: 180
        return true
    end

    local v27

    for v28, v29 in VendingMachine do
        local _ = v28 - 1

        v27 = v29
        break
    end

    return v27
end

KnitClient.CreateController(self.new())

return nil
