-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, AudioManager, WatchCharacter = out.GameQueryUtil, out.AudioManager, out.WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, TweenService, Workspace = services.Players, services.ReplicatedStorage, services.TweenService, services.Workspace
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BatteryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "battery", "battery-util").BatteryUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local isUsingKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").isUsingKit
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "BatteryEffectsController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 37
    -- upvalues: BedwarsKit (copy), GameSound (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.BATTERY, {
        sounds = {
            GameSound.OVERLOAD_BEEP,
            GameSound.OVERLOAD_LOOP,
            GameSound.MIDNIGHT_ATTACK_3,
            GameSound.TRINITY_VOID_ORB_HEAL
        }
    })
    p1.Name = "BatteryEffectsController"
    p1.batteryIds = {}
    p1.liveBatteries = {}
end

function self.onKitLocalActivated(_, _) -- line: 45
end

function self.onKitLocalDeactivated(_) -- line: 47
end

function self.onKitReplicationActivated(p5, p6) -- line: 49
    -- upvalues: GameQueryUtil (copy), AudioManager (copy), WatchCharacter (copy), KnitClient (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), BLOCK_SIZE (copy), BedwarsKit (copy), BatteryUtil (copy), default (copy), GameSound (copy), EffectUtil (copy), isUsingKit (copy), WeldUtil (copy)
    p6:GiveTask((default.Client:WaitFor("BatterySpawn"):expect():Connect(function(p7) -- line: 50
        -- upvalues: p5 (copy), GameQueryUtil (copy), AudioManager (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), BLOCK_SIZE (copy), GameSound (copy)
        local v3 = Maid.new()
        local v4 = true

        v3:GiveTask(function() -- line: 53
            -- upvalues: v4 (ref)
            v4 = false
        end)

        local clone = ReplicatedStorage.Assets.Misc.Battery.Closed:Clone()

        v3:GiveTask(clone)
        p5.liveBatteries[p7.batteryId] = {
            consumeTime = 0,
            maid = v3,
            activateTime = p7.activateTime,
            position = p7.position
        }
        v3:GiveTask(function() -- line: 67
            -- upvalues: p7 (copy), p5 (copy)
            p5.liveBatteries[p7.batteryId] = nil
        end)
        GameQueryUtil:setQueryIgnored(clone, true)

        local position = p7.position
        local v6 = Vector3.new(0, BLOCK_SIZE / 2, 0)

        clone:PivotTo(CFrame.new(position - v6))
        clone.Parent = Workspace
        task.delay(math.max(0, p7.activateTime - Workspace:GetServerTimeNow()), function() -- line: 78
            -- upvalues: p7 (copy), v3 (copy), v4 (ref), clone (copy), p5 (copy), GameQueryUtil (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
            if not v4 then
                return nil
            end

            AudioManager:playAudio(GameSound.MIDNIGHT_ATTACK_3, {
                volumeMultiplier = 0.25,
                position = clone:GetPrimaryPartCFrame().Position
            })

            local clone2 = ReplicatedStorage.Assets.Misc.Battery.Open:Clone()

            v3:GiveTask(clone2)
            p5:registerBattery(clone2, p7.batteryId)
            GameQueryUtil:setQueryIgnored(clone2, true)
            clone2:PivotTo(clone:GetPrimaryPartCFrame())
            clone:Destroy()
            clone2.Parent = Workspace
        end)
        task.delay(math.max(0, p7.despawnTime - Workspace:GetServerTimeNow()), function() -- line: 94
            -- upvalues: v3 (copy)
            v3:DoCleaning()
        end)
    end)))
    p6:GiveTask((default.Client:WaitFor("BatteryConsumed"):expect():Connect(function(p8) -- line: 99
        -- upvalues: p5 (copy), AudioManager (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
        local v9 = p5.liveBatteries[p8.batteryId]

        if v9 then
            v9.maid:DoCleaning()
            AudioManager:playAudio(GameSound.TRINITY_VOID_ORB_HEAL, {
                position = if p8.player == Players.LocalPlayer then nil else v9.position
            })

            local clone = ReplicatedStorage.Assets.Misc.Battery.BatteryPop:Clone()

            clone.Position = v9.position
            clone.Parent = Workspace
            EffectUtil:playEffects({
                clone
            }, nil, {
                destroyAfterSec = 4
            })
        end

        p5.liveBatteries[p8.batteryId] = nil
    end)))
    p6:GiveTask((default.Client:WaitFor("BatteryOverload"):expect():Connect(function(p9) -- line: 120
        -- upvalues: p5 (copy), AudioManager (copy), KnitClient (copy), Maid (copy), Players (copy), Workspace (copy), BatteryUtil (copy), GameSound (copy)
        local v10 = p9.endTime - Workspace:GetServerTimeNow()
        local v11 = p9.character == Players.LocalPlayer.Character
        local v12 = Maid.new()
        local v13 = true

        v12:GiveTask(function() -- line: 125
            -- upvalues: v13 (ref)
            v13 = false
        end)

        local AudioManager2, OVERLOAD_LOOP, t5, PrimaryPart, v14

        if v11 then
            v12:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
                moveSpeedMultiplier = BatteryUtil.OVERLOAD_SPEED_MULT
            }))
            AudioManager2 = AudioManager
            OVERLOAD_LOOP = GameSound.OVERLOAD_LOOP
            t5 = {
                volumeMultiplier = 0.2
            }
            v14 = false
        elseif p9.character.PrimaryPart then
            AudioManager2 = AudioManager
            OVERLOAD_LOOP = GameSound.OVERLOAD_LOOP
            t5 = {
                volumeMultiplier = 0.2
            }
            PrimaryPart = p9.character.PrimaryPart
            v14 = false
        else
            v14 = true
        end

        if not v14 then
            t5.parent = PrimaryPart

            local v15 = AudioManager2:playAudio(OVERLOAD_LOOP, t5)

            task.delay(v10 - 2, function() -- line: 138
                -- upvalues: v15 (copy), AudioManager (copy)
                if v15 then
                    AudioManager:tweenAudioVolume(v15, 0, 2)
                end
            end)
        end

        local t6 = {}

        for _, descendant in p9.character:GetDescendants() do
            if descendant:IsA("BasePart") and descendant.Material == Enum.Material.Neon and descendant.Color == BatteryUtil.BATTERY_BLUE then
                table.insert(t6, descendant)
            end
        end

        task.spawn(function() -- line: 154
            -- upvalues: p9 (copy), v12 (copy), v13 (ref), v11 (copy), t6 (copy), p5 (copy), AudioManager (copy), GameSound (copy)
            repeat
                AudioManager:playAudio(GameSound.OVERLOAD_BEEP, {
                    volumeMultiplier = 0.2,
                    position = if not p9.character.PrimaryPart or v11 then nil else p9.character:GetPrimaryPartCFrame().Position
                })
                p5:flashParts(t6, v12)

                local v16 = task.wait(1.8)

                if v16 ~= 0 and v16 == v16 then
                    v16 = v16 and v13
                end
            until v16 == 0 or v16 ~= v16 or not v16
        end)
        task.delay(v10, function() -- line: 169
            -- upvalues: v12 (copy), t6 (copy), BatteryUtil (copy)
            v12:DoCleaning()

            for _, v17 in t6 do
                if v17.Parent then
                    v17.Color = BatteryUtil.BATTERY_BLUE
                end
            end
        end)
    end)))
    p6:GiveTask(WatchCharacter(function(p10, p11, p12) -- line: 179
        -- upvalues: ReplicatedStorage (copy), BedwarsKit (copy), isUsingKit (copy), WeldUtil (copy)
        if not isUsingKit(p10, BedwarsKit.BATTERY) then
            return nil
        end

        local clone = ReplicatedStorage.Assets.Misc.Battery.battery_pack:Clone()

        clone.Parent = p11
        WeldUtil:weldCharacterAccessories(p11)
        p12:GiveTask(p11:GetAttributeChangedSignal("ActiveBatteries"):Connect(function() -- line: 186
            -- upvalues: p11 (copy), clone (copy)
            local ActiveBatteries = p11:GetAttribute("ActiveBatteries")

            if ActiveBatteries == nil then
                ActiveBatteries = 0
            end

            local Handle = clone:FindFirstChild("Handle")
            local n1 = 0
            local v18 = false

            while true do
                if v18 then
                    n1 += 1
                else
                    v18 = true
                end

                if not (n1 < 3) then
                    break
                end

                local v19 = n1 < ActiveBatteries
                local t8 = {
                    "Battery" .. tostring(n1 + 1),
                    "Neon" .. tostring(n1 + 1)
                };

                ({})[1] = Handle;
                ({})[1] = v19

                for v23, v24 in t8 do
                    local _ = v23 - 1
                    local v25 = if Handle == nil then Handle else Handle:FindFirstChild(v24)

                    if if v25 == nil then v25 else v25:IsA("BasePart") then
                        v25.Transparency = v19 and 0 or 1
                    end
                end
            end
        end))
    end))
end

function self.onKitReplicationDeactivated(_) -- line: 230
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 232
end

function self.onAbilityUsed(_, _, _) -- line: 234
end

function self.flashParts(_, p21, p22) -- line: 236
    -- upvalues: TweenService (copy), BatteryUtil (copy)
    for _, v26 in p21 do
        if v26.Parent then
            v26.Color = Color3.fromRGB(255, 255, 255)

            local v27 = TweenService:Create(v26, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Color = BatteryUtil.BATTERY_RED
            })

            v27:Play()
            p22:GiveTask(function() -- line: 246
                -- upvalues: v27 (copy)
                v27:Cancel()
            end)
        end
    end
end

function self.registerBattery(p23, p24, p25) -- line: 251
    for _, descendant in p24:GetDescendants() do
        if descendant:IsA("BasePart") then
            p23.batteryIds[descendant] = p25

            local connection

            connection = descendant.AncestryChanged:Connect(function() -- line: 258
                -- upvalues: p23 (copy), descendant (copy), connection (ref)
                if descendant.Parent then
                    return nil
                end

                p23.batteryIds[descendant] = nil
                connection:Disconnect()
            end)
        end
    end
end

function self.getBatteryIdFromPart(p26, p27) -- line: 268
    return p26.batteryIds[p27]
end

function self.getBatteryInfo(p28, p29) -- line: 273
    return p28.liveBatteries[p29]
end

KnitClient.CreateController(self.new())

return nil
