-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, RandomUtil, AudioManager = out.AudioCategory, out.AnimationUtil, out.RandomUtil, out.AudioManager
local WatchPlayer = out.WatchPlayer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, Workspace = services.Players, services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "items", "angel-wings", "angel-wings-types")
local AngelWingsColors, AngelWingsTypes = v1.AngelWingsColors, v1.AngelWingsTypes
local LobbyGadgetType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-type").LobbyGadgetType
local MilestoneRewardId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "milestones", "milestones").MilestoneRewardId
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local t1 = {
    GameSound.XUROT_FLAP_WING_1,
    GameSound.XUROT_FLAP_WING_2
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 36
        return "AngelWingsBackpackController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 42
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 46
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "AngelWingsBackpackController"
    p1.playerMaid = {}
    p1.hasAngelWings = false
end

function self.KnitStart(p2) -- line: 52
    -- upvalues: WatchPlayer (copy), KnitClient (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), AnimationType (copy), ItemType (copy), LobbyGadgetType (copy), default2 (copy), t1 (copy)
    KnitController.KnitStart(p2)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.ANGEL_WINGS, {
        animations = {
            AnimationType.ANGEL_WINGS_PLAYER_FLY,
            AnimationType.ANGEL_WINGS_PLAYER_IDLE,
            AnimationType.ANGEL_WINGS_WINGS_IDLE
        },
        sounds = t1
    })
    WatchPlayer(function(p3, p4) -- line: 58
        -- upvalues: p2 (copy), Players (copy), ClientSyncEvents (copy), ItemType (copy), LobbyGadgetType (copy), default2 (copy)
        if p3:GetAttribute("LobbyGadgetType") == LobbyGadgetType.ANGEL_WINGS then
            local v4 = default2.Client:Get("RequestAngelWingsEffectType"):CallServer(p3)

            if not p2.hasAngelWings then
                p2.hasAngelWings = true
                default2.Client:Get("RequestAngelWingsEffect"):SendToServer(true)
            end

            p2:equip(p3, v4)
        end

        if p3 ~= Players.LocalPlayer then
            return
        end

        p4:GiveTask(p3:GetAttributeChangedSignal("LobbyGadgetType"):Connect(function() -- line: 77
            -- upvalues: p3 (copy), p2 (copy), ItemType (copy), default2 (copy)
            if p3:GetAttribute("LobbyGadgetType") == ItemType.ANGEL_WINGS then
                return
            end

            if p2.hasAngelWings then
                p2.hasAngelWings = false
                default2.Client:Get("RequestAngelWingsEffect"):SendToServer(false)
            end
        end))
        ClientSyncEvents.BackpackEquipEvent:connect(function(p5) -- line: 82
            -- upvalues: p2 (copy), ItemType (copy), default2 (copy)
            task.spawn(function() -- line: 83
                -- upvalues: p5 (copy), p2 (copy), ItemType (copy), default2 (copy)
                local v5 = p5.item == ItemType.ANGEL_WINGS

                if not (v5 and p2.hasAngelWings) then
                    local hasAngelWings = if not v5 then p2.hasAngelWings else nil

                    if v5 or hasAngelWings then
                        p2.hasAngelWings = v5
                        default2.Client:Get("RequestAngelWingsEffect"):SendToServer(v5)
                    end
                end
            end)
        end)
    end)
    default2.Client:Get("AngelWingsEffect"):Connect(function(p6, p7, p8) -- line: 89
        -- upvalues: p2 (copy)
        p2:unequip(p6)

        if p7 then
            p2:equip(p6, p8)
        end
    end)
end

function self.equip(p9, p10, p11) -- line: 98
    p9:equipCharacter(p10.Character, p11):andThen(function(p12) -- line: 99
        -- upvalues: p9 (copy), p10 (copy)
        p9.playerMaid[p10.UserId] = p12
    end)
end

function self.equipCharacter(_, p14, p15, p16) -- line: 106
    -- upvalues: RuntimeLib (copy), default (copy), AudioCategory (copy), AnimationUtil (copy), RandomUtil (copy), AudioManager (copy), KnitClient2 (copy), Maid (copy), make (copy), Players (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), ItemType (copy), AngelWingsColors (copy), t1 (copy)
    return RuntimeLib.Promise.new(function(p17, _) -- line: 107
        -- upvalues: p14 (copy), p15 (copy), p16 (copy), default (copy), AudioCategory (copy), AnimationUtil (copy), RandomUtil (copy), AudioManager (copy), KnitClient2 (copy), Maid (copy), make (copy), Players (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), ItemType (copy), AngelWingsColors (copy), t1 (copy)
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p14)
        local v6 = p14

        if p14 ~= nil then
            v6 = p14:WaitForChild(ItemType.ANGEL_WINGS, 5)
        end

        if v6 then
            local v7 = AngelWingsColors[p15]

            for v8, descendant in (v6:GetDescendants()) do
                local _ = v8 - 1

                if descendant:IsA("BasePart") then
                    descendant.Color = v7.neonColor
                elseif descendant:IsA("Decal") then
                    descendant.Color3 = v7.wingsDecalColor
                end
            end

            local v9 = Maid.new()
            local v10 = p14

            if p14 ~= nil then
                v10 = p14:WaitForChild("Humanoid", 5)
            end

            local v11 = p14

            if p14 ~= nil then
                v11 = p14.PrimaryPart
            end

            local v12 = not v11

            if not v12 then
                v12 = not (if v10 == nil then v10 else v10:IsA("Humanoid"))
            end

            if v12 then
                if not (PlayerFromCharacter and (PlayerFromCharacter.Character ~= p14 or not p14:IsDescendantOf(Workspace))) then
                    default.Warn("[AngelWingsBackpackController] Character rig was incomplete for " .. p14.Name .. ".")
                end

                p17(v9)
            else
                if not p16 then
                    KnitClient2.Controllers.FancyExplosionController:createExplosion({
                        radius = 20,
                        randomSizeOffset = 0,
                        randomPositionOffset = 0,
                        inDuration = 0.5,
                        outDuration = 1,
                        position = v11.Position,
                        model = v7.ExplosionEffect
                    })
                end

                local clone = v7.EffectModel:Clone()

                clone:PivotTo(v11.CFrame)
                clone.Parent = v11
                make("WeldConstraint", {
                    Enabled = true,
                    Part0 = clone.EffectPart,
                    Part1 = v11,
                    Parent = clone
                })
                v9:GiveTask(clone)

                local Animator = v6.Handle.rig.AnimationController.Animator

                if Animator then
                    local v13 = GameAnimationUtil:playAnimation(Animator, AnimationType.ANGEL_WINGS_WINGS_IDLE, {
                        looped = true
                    })

                    if v13 then
                        local flap = v13:GetMarkerReachedSignal("flap")
                        local v14 = v6

                        v9:GiveTask(flap:Connect(function(_) -- line: 185
                            -- upvalues: v14 (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), t1 (copy)
                            AudioManager:playAudio(RandomUtil.fromList(unpack(t1)), {
                                volumeMultiplier = 0.1,
                                rollOffMaxDistance = 10,
                                parent = v14.Handle,
                                category = AudioCategory.COSMETICS
                            })
                        end))
                        v9:GiveTask(v13)
                    end

                    local v15 = false
                    local v16
                    local v17 = v10

                    local function v18() -- line: 197
                        -- upvalues: v15 (ref), v16 (ref), v17 (copy), p14 (copy), AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
                        if v17.MoveDirection.Magnitude > 0 and (v17:GetState() == Enum.HumanoidStateType.Running or v17:GetState() == Enum.HumanoidStateType.Freefall or v17:GetState() == Enum.HumanoidStateType.Jumping) and not v15 then
                            local v19 = v16

                            if v19 ~= nil then
                                v19:Stop()
                            end

                            local v20 = v16

                            if v20 ~= nil then
                                v20:Destroy()
                            end

                            v16 = AnimationUtil:playAnimation(p14, GameAnimationUtil:getAssetId(AnimationType.ANGEL_WINGS_PLAYER_FLY))

                            local v21 = v16

                            if v21 ~= nil then
                                v21:AdjustSpeed(2)
                            end

                            v15 = true
                        end

                        if v17.MoveDirection.Magnitude ~= 0 or v17:GetState() ~= Enum.HumanoidStateType.Running and v17:GetState() ~= Enum.HumanoidStateType.Freefall and v17:GetState() ~= Enum.HumanoidStateType.Jumping then
                            return
                        end

                        v15 = false

                        local v22 = v16

                        if v22 ~= nil then
                            v22:Stop()
                        end

                        local v23 = v16

                        if v23 ~= nil then
                            v23:Destroy()
                        end

                        v16 = AnimationUtil:playAnimation(p14, GameAnimationUtil:getAssetId(AnimationType.ANGEL_WINGS_PLAYER_IDLE))
                    end

                    v18()
                    v9:GiveTask(v10:GetPropertyChangedSignal("MoveDirection"):Connect(function() -- line: 228
                        -- upvalues: v18 (copy)
                        v18()
                    end))
                    v9:GiveTask(function() -- line: 231
                        -- upvalues: v16 (ref)
                        local v24 = v16

                        if v24 ~= nil then
                            v24:Stop()
                        end

                        local v25 = v16

                        if v25 ~= nil then
                            v25:Destroy()
                        end
                    end)
                    p17(v9)

                    return
                end

                v9:DoCleaning()
            end
        end

        return nil
    end)
end

function self.unequip(p20, p21) -- line: 244
    local v26 = p20.playerMaid[p21.UserId]

    if v26 ~= nil then
        v26:DoCleaning()
    end
end

function self.getAngelWingType(_) -- line: 252
    -- upvalues: KnitClient (copy), RunService (copy), AngelWingsTypes (copy), MilestoneRewardId (copy)
    if not RunService:IsStudio() and (KnitClient.Controllers.PermissionController:isStaffMember() or KnitClient.Controllers.PermissionController:hasPermission("map_builder")) then
        return AngelWingsTypes.DARK
    end

    local v27 = KnitClient.Controllers.MilestonesController:getMilestoneRewardsClaimed()

    if v27 ~= nil then
        local CyanAngelWings = MilestoneRewardId.CyanAngelWings

        v27 = table.find(v27, CyanAngelWings) ~= nil
    end

    if v27 then
        return AngelWingsTypes.CYAN
    end

    return AngelWingsTypes.LIGHT
end

KnitClient.CreateController(self.new())

return nil
