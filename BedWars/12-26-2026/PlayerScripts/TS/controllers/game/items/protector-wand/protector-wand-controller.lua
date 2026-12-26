-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, RandomUtil, AudioManager = out.AudioCategory, out.AnimationUtil, out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, Workspace = services.Players, services.RunService, services.Workspace
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ProtectorWandConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "protector-wand", "protector-wand-constants").ProtectorWandConstants
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local GameWorldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "game-world-util").GameWorldUtil
local HelperPlayerText = RuntimeLib.import(script, script.Parent, "helper-player-text").HelperPlayerText
local ProtectorWandTarget = RuntimeLib.import(script, script.Parent, "protector-wand-target").ProtectorWandTarget
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 32
        return "ProtectorWandController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.constructor(p1) -- line: 38
    -- upvalues: RandomUtil (copy), Maid (copy), HandKnitController (copy), GameSound (copy)
    HandKnitController.constructor(p1)
    p1.Name = "ProtectorWandController"
    p1.animationMaid = Maid.new()
    p1.randomCastingSound = RandomUtil.fromList(GameSound.WAND_CAST_1, GameSound.WAND_CAST_2, GameSound.WAND_CAST_3)
end

function self.KnitStart(p2) -- line: 44
    -- upvalues: default (copy), AudioCategory (copy), AudioManager (copy), src (copy), Players (copy), HandKnitController (copy), default2 (copy), HelperPlayerText (copy)
    HandKnitController.KnitStart(p2)
    default2.Client:OnEvent("WandPlayEffects", function(p3) -- line: 46
        -- upvalues: AudioCategory (copy), AudioManager (copy)
        AudioManager:playAudio(p3.playSound, {
            volumeMultiplier = 0.75,
            position = p3.targetPosition,
            category = AudioCategory.EFFECTS
        })
    end)
    default2.Client:OnEvent("HelperTextNotif", function(p4) -- line: 53
        -- upvalues: p2 (copy), default (copy), src (copy), Players (copy), HelperPlayerText (copy)
        if p4.player ~= Players.LocalPlayer then
            return
        end

        local v2 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

        if v2 then
            p2:helperPlayerTreeCheck(src.mount(src.createElement(HelperPlayerText, {
                HelperText = p4.helperText
            }), v2), 3)
        else
            default.Warn("ProtectorWandController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())
        end

        return nil
    end)
end

function self.beginAutoTargeting(p5, p6, p7, p8, p9, p10) -- line: 72
    -- upvalues: KnitClient (copy), src (copy), Players (copy), RunService (copy), Workspace (copy), ProtectorWandConstants (copy), ItemType (copy), GameWorldUtil (copy), ProtectorWandTarget (copy)
    p6:GiveTask(RunService.Heartbeat:Connect(function() -- line: 73
        -- upvalues: p5 (copy), p7 (copy), p8 (copy), p9 (copy), p10 (copy), KnitClient (copy), src (copy), Players (copy), Workspace (copy), ProtectorWandConstants (copy), ItemType (copy), GameWorldUtil (copy), ProtectorWandTarget (copy)
        local CurrentCamera = Workspace.CurrentCamera

        if CurrentCamera ~= nil then
            CurrentCamera = CurrentCamera.CFrame
        end

        if not CurrentCamera then
            p5:removeTarget(p5.wandTargetIconTree, p5.wandTargetEntity)

            return nil
        end

        local Team = Players.LocalPlayer:GetAttribute("Team")

        if Team ~= 0 and Team == Team and Team then
            if not KnitClient.Controllers.TeamController:getTeamById((tostring(Team))) then
                return nil
            end

            local v4 = CurrentCamera * Vector3.new(0, 0, 0)
            local v5 = GameWorldUtil.getEntitiesWithinRadius(v4, ProtectorWandConstants.WAND_TARGETTING_RANGE)
            local t3 = {}
            local n1 = 0

            for v6, v7 in v5 do
                local _ = v6 - 1
                local PlayerFromCharacter = Players:GetPlayerFromCharacter(v7:getInstance())

                if (PlayerFromCharacter and not PlayerFromCharacter:HasTag("PlayerHidden") and PlayerFromCharacter:GetAttribute("Team") == Team) == true then
                    n1 += 1
                    t3[n1] = v7
                end
            end

            local Unit = Ray.new(CurrentCamera.Position, CurrentCamera.LookVector).Unit
            local v8

            if p7.itemType == ItemType.VILLAIN_PROTECTOR_WAND then
                for _, v9 in t3 do
                    local PlayerFromCharacter = Players:GetPlayerFromCharacter(v9:getInstance())

                    if PlayerFromCharacter == Players.LocalPlayer then
                        v8 = v9:getInstance()

                        if PlayerFromCharacter:GetAttribute("WandHealing") == true and PlayerFromCharacter:GetAttribute("WandBubbleProtect") == true then
                            v8 = nil
                        end

                        break
                    end

                    v8 = nil
                end

                if p5.wandTargetEntity ~= v8 then
                    p5:removeTarget(p5.wandTargetIconTree, p5.wandTargetEntity)

                    local v10

                    if v8 then
                        v10 = p5:getPerspectiveCam() == 0
                        p5.wandTargetIconTree = src.mount(src.createElement(ProtectorWandTarget, {
                            icon = p8,
                            iconColor = p9,
                            iconSize = p10,
                            hideIconFirstPerson = not not v10
                        }), v8.PrimaryPart)
                    end
                end

                p5.wandTargetEntity = v8
            end

            if p7.itemType == ItemType.HERO_PROTECTOR_WAND then
                local function v12(p11, p12) -- line: 142
                    -- upvalues: Unit (copy)
                    local Position = p11:getInstance():GetPivot().Position
                    local v13 = Unit:ClosestPoint(Position)
                    local Magnitude = (Position - v13).Magnitude
                    local Magnitude2 = (Unit.Origin - v13).Magnitude
                    local Position2 = p12:getInstance():GetPivot().Position
                    local v14 = Unit:ClosestPoint(Position2)
                    local Magnitude3 = (Position2 - v14).Magnitude
                    local Magnitude4 = (Unit.Origin - v14).Magnitude

                    return Magnitude + Magnitude2 / 3 < Magnitude3 + Magnitude4 / 3
                end

                table.sort(t3, v12)

                for _, v15 in t3 do
                    if v15:getPlayer() ~= Players.LocalPlayer then
                        local Position = v15:getInstance():GetPivot().Position

                        if not ((Position - CurrentCamera.Position):Dot(CurrentCamera.LookVector) < 0) then
                            local Character = Players.LocalPlayer.Character

                            if Character ~= nil then
                                Character = Character.PrimaryPart

                                if Character ~= nil then
                                    Character = Character.Position
                                end
                            end

                            if not ((Position - Unit:ClosestPoint(Position)).Magnitude > ProtectorWandConstants.WAND_TARGETTING_RANGE) and Character then
                                v8 = v15:getInstance()

                                local PlayerFromCharacter = Players:GetPlayerFromCharacter(v8)

                                if not PlayerFromCharacter then
                                    return nil
                                end

                                if PlayerFromCharacter:GetAttribute("WandHealing") == true and PlayerFromCharacter:GetAttribute("WandBubbleProtect") == true then
                                    v8 = nil
                                end

                                break
                            end
                        end
                    end
                end

                if p5.wandTargetEntity ~= v8 then
                    p5:removeTarget(p5.wandTargetIconTree, p5.wandTargetEntity)

                    if v8 then
                        p5.wandTargetIconTree = src.mount(src.createElement(ProtectorWandTarget, {
                            hideIconFirstPerson = false,
                            icon = p8,
                            iconColor = p9,
                            iconSize = p10
                        }), v8.PrimaryPart)
                    end
                end

                p5.wandTargetEntity = v8
            end

            return
        end

        return nil
    end))
end

function self.getPerspectiveCam(_) -- line: 215
    -- upvalues: KnitClient (copy)
    return KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective()
end

function self.endAutoTargeting(p14, p15) -- line: 218
    if p15 then
        p14:removeTarget(p14.wandTargetIconTree, p14.wandTargetEntity)
        p15:DoCleaning()
    end
end

function self.removeTarget(p16, p17, p18) -- line: 224
    -- upvalues: src (copy)
    p16.wandTargetIconTree = p17
    p16.wandTargetEntity = p18

    if p16.wandTargetEntity then
        p16.wandTargetEntity = nil
    end

    if p16.wandTargetIconTree then
        src.unmount(p16.wandTargetIconTree)
    end
end

function self.helperPlayerTreeCheck(_, p20, p21) -- line: 234
    -- upvalues: src (copy)
    local v17 = p20 and p21

    if v17 ~= 0 and v17 == v17 and v17 then
        task.delay(p21, function() -- line: 237
            -- upvalues: p20 (copy), src (copy)
            src.unmount(p20)
        end)
    end
end

function self.castToTarget(p22, _, p24, p25, p26, p27, p28, p29) -- line: 242
    -- upvalues: Flamework (copy), default (copy), AudioCategory (copy), AudioManager (copy), Maid (copy), src (copy), Players (copy), AbilityId (copy), default2 (copy), HelperPlayerText (copy)
    local PlayerFromCharacter = Players:GetPlayerFromCharacter(p22.wandTargetEntity)

    if not PlayerFromCharacter then
        if p29 then
            src.unmount(p29)
        end

        local v18 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

        if v18 then
            p22:helperPlayerTreeCheck(src.mount(src.createElement(HelperPlayerText, {
                HelperText = "No Teammate Nearby!"
            }), v18), 3)
        else
            default.Warn("ProtectorWandController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())
        end

        return nil
    end

    local UserId = PlayerFromCharacter.UserId
    local v19

    if p24 == AbilityId.VILLAIN_WAND_HEAL or p24 == AbilityId.HERO_WAND_HEAL then
        local v20 = default2.Client:Get("WandHealPlayer"):CallServer(UserId)

        if v20 == nil then
            v20 = false
        end

        local v21 = p26 and (if p27 == 0 then p27 elseif p27 == p27 then p27 and p28 else p27)

        v19 = v20

        if v21 == 0 then
        elseif v21 == v21 and v21 then
            local v22 = Maid.new()
            local v23 = v22

            v22:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):createCooldownBar(p26))
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown(p26, p27, {
                cooldownBar = {
                    color = p28
                }
            })
            v22:GiveTask(function() -- line: 286
                -- upvalues: p26 (copy), Flamework (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):removeCooldown(p26)
            end)
            task.delay(p27, function() -- line: 289
                -- upvalues: v23 (ref)
                if v23 then
                    v23:DoCleaning()
                    v23 = nil
                end
            end)
        end
    else
        v19 = false
    end

    if p24 == AbilityId.VILLAIN_WAND_BUBBLE or p24 == AbilityId.HERO_WAND_BUBBLE then
        local v24 = default2.Client:Get("WandBubbleProtection"):CallServer(UserId)

        if v24 == nil then
            v24 = false
        end

        v19 = v24
    end

    if v19 then
        AudioManager:playAudio(p25, {
            position = nil,
            volumeMultiplier = 0.75,
            category = AudioCategory.EFFECTS
        })
    end

    p22:playCastAnimation()
end

function self.playCastAnimation(_) -- line: 314
    -- upvalues: AnimationUtil (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy)
    AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.WAND_CAST))
end

function self.setUpAnimations(p31, p32) -- line: 319
    -- upvalues: AnimationUtil (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy)
    local LocalPlayer = Players.LocalPlayer
    local Character = LocalPlayer.Character

    if not Character then
        return nil
    end

    local v25 = Character:WaitForChild("Humanoid", 5)

    if not (v25 and p32()) then
        return nil
    end

    local v26 = false
    local v27 = AnimationUtil:playAnimation(LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.WAND_IDLE))

    p31.animationMaid:GiveTask(function() -- line: 332
        -- upvalues: v27 (ref)
        local v28 = v27

        if v28 ~= nil then
            v28:Stop()
        end

        local v29 = v27

        if v29 ~= nil then
            v29:Destroy()
        end
    end)
    p31.animationMaid:GiveTask(v25:GetPropertyChangedSignal("MoveDirection"):Connect(function() -- line: 342
        -- upvalues: LocalPlayer (copy), v25 (copy), v26 (ref), v27 (ref), AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
        if v25.MoveDirection.Magnitude > 0 and v25:GetState() == Enum.HumanoidStateType.Running and not v26 then
            local v30 = v27

            if v30 ~= nil then
                v30:Stop()
            end

            local v31 = v27

            if v31 ~= nil then
                v31:Destroy()
            end

            v26 = true
        end

        if v25.MoveDirection.Magnitude ~= 0 or v25:GetState() ~= Enum.HumanoidStateType.Running then
            return
        end

        v26 = false

        local v32 = v27

        if v32 ~= nil then
            v32:Stop()
        end

        local v33 = v27

        if v33 ~= nil then
            v33:Destroy()
        end

        v26 = false
        v27 = AnimationUtil:playAnimation(LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.WAND_IDLE))
    end))
end

function self.cleanUpAnimations(p33) -- line: 369
    p33.animationMaid:DoCleaning()
end

function self.onEnable(_, _, _) -- line: 372
end

function self.onDisable(_) -- line: 374
end

return {
    ProtectorWandController = self
}
