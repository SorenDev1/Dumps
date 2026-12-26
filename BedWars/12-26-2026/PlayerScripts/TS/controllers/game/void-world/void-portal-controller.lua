-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, WatchCollectionTag = out.AudioManager, out.WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players = services.CollectionService, services.Players
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityDamageEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "network").EntityDamageEventZap
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local default3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local VoidWorldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "world", "void", "void-world-util").VoidWorldUtil
local VoidPortalTag = RuntimeLib.import(script, script.Parent, "void-portal-tag").VoidPortalTag
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 32
        return "VoidPortalController"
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
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "VoidPortalController"
end

function self.KnitStart(p2) -- line: 46
    -- upvalues: Flamework (copy), default (copy), AudioManager (copy), WatchCollectionTag (copy), KnitClient2 (copy), Linear (copy), Maid (copy), src2 (copy), CollectionService (copy), Players (copy), default2 (copy), KnitController (copy), EntityDamageEventZap (copy), AnimationType (copy), GameAnimationUtil (copy), InventoryUtil (copy), getItemMeta (copy), default3 (copy), GameSound (copy), VoidWorldUtil (copy), VoidPortalTag (copy)
    KnitController.KnitStart(p2)
    task.spawn(function() -- line: 49
        -- upvalues: Linear (copy), CollectionService (copy), Players (copy), default2 (copy), AnimationType (copy), GameAnimationUtil (copy)
        while true do
            local v3 = task.wait(0.25)

            if v3 == 0 or v3 ~= v3 or not v3 then
                break
            end

            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character = Character.PrimaryPart

                if Character ~= nil then
                    Character = Character.Position
                end
            end

            for _, v4 in CollectionService:GetTagged("VoidPortal") do
                local spawn = task.spawn
                local Character2 = Character

                spawn(function() -- line: 64
                    -- upvalues: v4 (copy), Character2 (copy), Linear (copy), default2 (copy), AnimationType (copy), GameAnimationUtil (copy)
                    local v5 = if Character2 then (Character2 - v4.Position).Magnitude else 1e999
                    local Rig = v4:FindFirstChild("Rig")

                    if not Rig or not Rig.PrimaryPart then
                        return nil
                    end

                    if Character2 then
                        local PrimaryPartCFrame = Rig:GetPrimaryPartCFrame()
                        local v6 = Vector3.new(Character2.X, PrimaryPartCFrame.Y, Character2.Z)

                        default2(0.25, Linear, function(p3) -- line: 85
                            -- upvalues: Rig (copy), PrimaryPartCFrame (copy), v6 (copy)
                            if not Rig.PrimaryPart then
                                return nil
                            end

                            Rig:PivotTo(PrimaryPartCFrame:Lerp(CFrame.new(PrimaryPartCFrame.Position, v6) * CFrame.Angles(0, 1.5707963267948966, 0), p3))
                        end)
                    end

                    local AnimationController

                    if Rig ~= nil then
                        AnimationController = Rig:FindFirstChildWhichIsA("AnimationController")

                        if AnimationController ~= nil then
                            AnimationController = AnimationController:FindFirstChildWhichIsA("Animator")
                        end
                    else
                        AnimationController = Rig
                    end

                    if not AnimationController then
                        return
                    end

                    local v7 = v5 < 10
                    local PlayingAnimationTracks = AnimationController:GetPlayingAnimationTracks()

                    local function v8(p4) -- line: 108
                        -- upvalues: AnimationType (copy), GameAnimationUtil (copy)
                        local Animation = p4.Animation

                        if Animation ~= nil then
                            Animation = Animation.AnimationId
                        end

                        return Animation == GameAnimationUtil:getAssetId(AnimationType.VOID_PORTAL_EXCITED)
                    end

                    local v9

                    for v10, v11 in PlayingAnimationTracks do
                        local _ = v10 - 1
                        local Animation = v11.Animation

                        if Animation ~= nil then
                            Animation = Animation.AnimationId
                        end

                        if Animation == GameAnimationUtil:getAssetId(AnimationType.VOID_PORTAL_EXCITED) == true then
                            v9 = v11
                            break
                        end

                        v9 = nil
                    end

                    if v7 and not v9 then
                        GameAnimationUtil:playAnimation(AnimationController, AnimationType.VOID_PORTAL_EXCITED, {
                            fadeInTime = 0.1
                        })
                    elseif not v7 and v9 then
                        v9:Stop(0.5)

                        local delay = task.delay
                        local v12 = v9

                        delay(0.15, function() -- line: 131
                            -- upvalues: v12 (copy)
                            v12:Destroy()
                        end)
                    end
                end)
            end
        end
    end)
    WatchCollectionTag("VoidPortal", function(p5) -- line: 140
        -- upvalues: Flamework (copy), default (copy), AudioManager (copy), KnitClient2 (copy), Maid (copy), src2 (copy), Players (copy), EntityDamageEventZap (copy), AnimationType (copy), GameAnimationUtil (copy), InventoryUtil (copy), getItemMeta (copy), default3 (copy), GameSound (copy), VoidWorldUtil (copy), VoidPortalTag (copy)
        local v13 = Maid.new()

        task.spawn(function() -- line: 143
            -- upvalues: p5 (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy)
            local v14 = p5:WaitForChild("Rig", 5)

            if not v14 then
                default.Warn("VoidPortalController: \"Rig\" did not appear under " .. p5:GetFullName())

                return nil
            end

            local v15 = v14:WaitForChild("AnimationController", 5)

            if not v15 then
                default.Warn("VoidPortalController: \"AnimationController\" did not appear under " .. v14:GetFullName())

                return nil
            end

            local v16 = v15:WaitForChild("Animator", 5)

            if v16 then
                GameAnimationUtil:playAnimation(v16, AnimationType.VOID_PORTAL_IDLE)

                return
            end

            default.Warn("VoidPortalController: \"Animator\" did not appear under " .. v15:GetFullName())

            return nil
        end)
        task.spawn(function() -- line: 162
            -- upvalues: p5 (copy), src2 (copy), VoidPortalTag (copy)
            local CloseTime = p5:GetAttribute("CloseTime")

            if CloseTime == 0 or CloseTime ~= CloseTime or not CloseTime then
                p5:GetAttributeChangedSignal("CloseTime"):Wait()
            end

            local CloseTime2 = p5:GetAttribute("CloseTime")

            if CloseTime2 ~= nil then
                src2.mount(src2.createElement(VoidPortalTag, {
                    getTag = function(p6) -- getTag | line: 170
                        return "Closes in " .. tostring(p6) .. "s"
                    end,
                    closeTime = CloseTime2
                }), p5, "VoidTag")
            end
        end)

        local v17 = p5:GetAttribute("VoidExit") == true
        local v18 = tostring(VoidWorldUtil.VOID_ENTRY_COST) .. " " .. getItemMeta(VoidWorldUtil.VOID_ENTRY_MATERIAL).displayName
        local v19 = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
            HoldDuration = 3,
            RequiresLineOfSight = false,
            MaxActivationDistance = 6,
            ObjectText = "Void",
            ClickablePrompt = false,
            ActionText = if v17 then "Exit" else "Enter (" .. v18 .. ")",
            Parent = p5
        })

        p5.AncestryChanged:Connect(function(_, p8) -- line: 189
            -- upvalues: v13 (copy)
            if p8 == nil then
                v13:DoCleaning()
            end
        end)

        local v20 = EntityDamageEventZap.On(function(p9, _, _, _, _, _, _, _, _, _, _, _, _, _) -- line: 194
            -- upvalues: v19 (copy), Players (copy)
            if p9 == Players.LocalPlayer.Character then
                v19:InputHoldEnd()
            end
        end)

        v13:GiveTask(function() -- line: 199
            -- upvalues: v20 (copy)
            v20()
        end)
        v19.PromptButtonHoldBegan:Connect(function(p23) -- line: 202
            -- upvalues: v18 (copy), v17 (copy), v19 (copy), Flamework (copy), Maid (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), InventoryUtil (copy), VoidWorldUtil (copy)
            if not (v17 or InventoryUtil.hasEnough(p23, VoidWorldUtil.VOID_ENTRY_MATERIAL, VoidWorldUtil.VOID_ENTRY_COST)) then
                v19:InputHoldEnd()
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                    message = "You need " .. v18 .. " to enter the Void."
                })

                return nil
            end

            local v21 = Maid.new()
            local v22 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.OPEN_CRATE)

            v21:GiveTask(function() -- line: 212
                -- upvalues: v22 (copy)
                if v22 ~= nil then
                    v22:Stop()
                end

                if v22 ~= nil then
                    v22:Destroy()
                end
            end)
            v19.PromptButtonHoldEnded:Connect(function() -- line: 222
                -- upvalues: v21 (copy)
                v21:DoCleaning()
            end)
            v19.AncestryChanged:Connect(function(_, p25) -- line: 225
                -- upvalues: v21 (copy)
                if p25 == nil then
                    v21:DoCleaning()
                end
            end)
        end)
        v19.Triggered:Connect(function(_) -- line: 231
            -- upvalues: p5 (copy), AudioManager (copy), default3 (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.VOID_PORTAL_TELEPORT)
            default3.Client:Get("UseVoidPortal"):SendToServer({
                blockInstance = p5
            })
        end)
    end)
    default3.Client:WaitFor("VoidPortalUsed"):andThen(function(p27) -- line: 239
        -- upvalues: AudioManager (copy), Players (copy), GameSound (copy)
        p27:Connect(function(p28) -- line: 240
            -- upvalues: AudioManager (copy), Players (copy), GameSound (copy)
            if p28.player == Players.LocalPlayer then
                return nil
            end

            AudioManager:playAudio(GameSound.VOID_PORTAL_TELEPORT, {
                rollOffMaxDistance = 80,
                position = p28.portal.Position
            })
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
