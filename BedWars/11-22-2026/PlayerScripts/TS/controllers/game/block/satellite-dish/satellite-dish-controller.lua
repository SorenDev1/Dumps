-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, TweenService = services.CollectionService, services.Players, services.TweenService
local GamepadUtil = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "controls", "gamepad-util").GamepadUtil
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local isUsingKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").isUsingKit
local SatelliteDishBillboard = RuntimeLib.import(script, script.Parent, "ui", "satellite-dish-billboard").SatelliteDishBillboard
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "SatelliteDishController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 37
    -- upvalues: KnitController (copy), GameSound (copy)
    KnitController.constructor(p1)
    p1.Name = "SatelliteDishController"
    p1.activateSound = GameSound.SATELLITE_ACTIVATE
    p1.deactivateSound = GameSound.SATELLITE_DEACTIVATE
    p1.changeTargetSound = GameSound.SATELLITE_INTERACT
    p1.ambientSound = GameSound.SATELLITE_LOOP
    p1.ambientMap = {}
    p1.tweenMap = {}
    p1.billboardMap = {}
end

function self.KnitStart(p2) -- line: 48
    -- upvalues: default (copy), BlockEngine (copy), AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), src2 (copy), CollectionService (copy), Players (copy), TweenService (copy), GamepadUtil (copy), KnitController (copy), BedwarsKit (copy), default2 (copy), isUsingKit (copy), SatelliteDishBillboard (copy)
    KnitController.KnitStart(p2)
    CollectionService:GetInstanceAddedSignal("satellite-dish"):Connect(function(p3) -- line: 50
        -- upvalues: p2 (copy), default (copy), BlockEngine (copy), AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), src2 (copy), Players (copy), TweenService (copy), GamepadUtil (copy), BedwarsKit (copy), default2 (copy), isUsingKit (copy), SatelliteDishBillboard (copy)
        local v3 = AudioManager:playAudioPlayer(p2.ambientSound, {
            looped = true,
            position = p3.Position,
            category = AudioCategory.AMBIENCE
        })

        if v3 then
            v3:Stop()
            p2.ambientMap[p3] = v3
        end

        local v4 = p3:WaitForChild("Dish", 5)

        if not v4 then
            default.Warn("SatelliteDishController: \"Dish\" did not appear under " .. p3:GetFullName())

            return nil
        end

        local v5 = TweenInfo.new(5, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, false)

        p2.tweenMap[p3] = {
            TweenService:Create(v4, v5, {
                Orientation = Vector3.new(0, 360, 0)
            })
        }

        if Players.LocalPlayer.UserId ~= p3:GetAttribute("PlacedByUserId") or not isUsingKit(Players.LocalPlayer, BedwarsKit.DISRUPTOR) then
            return nil
        end

        local PlayerByUserId = Players:GetPlayerByUserId(p3:GetAttribute("PlacedByUserId"))
        local v6 = src2.mount(src2.createElement(SatelliteDishBillboard, {
            satelliteInstance = p3,
            player = Players.LocalPlayer
        }), p3)

        p2.billboardMap[p3] = v6
        KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
            Name = "ActivatePrompt",
            HoldDuration = 1,
            RequiresLineOfSight = false,
            MaxActivationDistance = 8,
            ClickablePrompt = false,
            GamepadKeyCode = GamepadUtil.getGamepadKeybind("Interact"),
            ActionText = p2:getActivation(PlayerByUserId),
            Parent = p3
        }).Triggered:Connect(function(p4) -- line: 103
            -- upvalues: p3 (copy), p2 (copy), BlockEngine (copy), AudioManager (copy), Players (copy), default2 (copy)
            default2.Client:Get("DisruptionActivate"):SendToServer({
                blockPos = BlockEngine:getBlockPosition(p3.Position),
                device = p3
            })

            if p4 == Players.LocalPlayer then
                if p4:GetAttribute("DisruptorActivation") then
                    AudioManager:playAudio(p2.deactivateSound)
                else
                    AudioManager:playAudio(p2.activateSound)
                end
            end
        end)
        KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
            Name = "ChangeTargetPrompt",
            HoldDuration = 1,
            RequiresLineOfSight = false,
            MaxActivationDistance = 8,
            ActionText = "Change Target",
            ClickablePrompt = false,
            KeyboardKeyCode = Enum.KeyCode.X,
            GamepadKeyCode = GamepadUtil.getGamepadKeybind("Ping"),
            ObjectText = p2:getTarget(PlayerByUserId),
            UIOffset = Vector2.new(0, -80),
            Parent = p3
        }).Triggered:Connect(function(p5) -- line: 130
            -- upvalues: p3 (copy), p2 (copy), BlockEngine (copy), AudioManager (copy), Players (copy), default2 (copy)
            default2.Client:Get("DisruptionChangeTarget"):SendToServer({
                blockPos = BlockEngine:getBlockPosition(p3.Position),
                device = p3
            })

            if p5 == Players.LocalPlayer then
                AudioManager:playAudio(p2.changeTargetSound)
            end
        end)
    end)
    CollectionService:GetInstanceRemovedSignal("satellite-dish"):Connect(function(p6) -- line: 141
        -- upvalues: p2 (copy), src2 (copy)
        local v7 = p2.ambientMap[p6]

        if v7 ~= nil then
            v7:Destroy()
        end

        p2.ambientMap[p6] = nil

        local v8 = p2.tweenMap[p6]

        if v8 then
            if v8[1] then
                v8[1]:Destroy()
            end

            if v8[2] then
                v8[2]:Destroy()
            end
        end

        p2.tweenMap[p6] = nil

        local v9 = p2.billboardMap[p6]

        if v9 then
            src2.unmount(v9)
            p2.billboardMap[p6] = nil
        end
    end)
    default2.Client:OnEvent("DisruptionUpdate", function(p7) -- line: 166
        -- upvalues: p2 (copy)
        if not p7.device then
            return nil
        end

        local v10 = p2.ambientMap[p7.device]
        local v11 = p2.tweenMap[p7.device]

        if p7.active then
            if not (if v10 == nil then v10 else v10.IsPlaying) then
                task.delay(1.5, function() -- line: 196
                    -- upvalues: p7 (copy), v10 (copy)
                    if p7.device and v10 ~= nil then
                        v10:Play()
                    end
                end)
            end

            if v11 then
                if v11[1] then
                    v11[1]:Play()
                end

                if v11[2] then
                    v11[2]:Play()
                end
            end
        else
            if v10 ~= nil then
                v10:Stop()
            end

            if v11 then
                if v11[1] then
                    v11[1]:Pause()
                end

                if v11[2] then
                    v11[2]:Pause()
                end
            end
        end

        if p7.player.UserId ~= p7.device:GetAttribute("PlacedByUserId") then
            return nil
        end

        if p7.device:FindFirstChild("ActivatePrompt") then
            p7.device.ActivatePrompt.ActionText = p2:getActivation(p7.player)
        end

        if p7.device:FindFirstChild("ChangeTargetPrompt") then
            p7.device.ChangeTargetPrompt.ObjectText = p2:getTarget(p7.player)
        end
    end)
end

function self.getActivation(_, p9) -- line: 226
    if if p9 == nil then p9 else p9:GetAttribute("DisruptorActivation") then
        return "Deactivate"
    end

    return "Activate"
end

function self.getTarget(_, p11) -- line: 233
    return "Current Target: " .. tostring(if p11 == nil then p11 else p11:GetAttribute("DisruptorTarget"))
end

KnitClient.CreateController(self.new())

return nil
