-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ConstantManager, AudioManager, WatchCollectionTag = out.ConstantManager, out.AudioManager, out.WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, UserInputService = services.CollectionService, services.Players, services.UserInputService
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local DodoAction = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "dodo-bird", "dodo-bird").DodoAction
local MountType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "mount", "mount-type").MountType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local v1 = ConstantManager.registerConstants(script, {
    MaxDodoJumps = 2
})
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 31
        return "DodoBirdController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 37
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 41
    -- upvalues: KnitController (copy), default (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "DodoBirdController"
    p1.requestMountDodoBirdRemote = default.Client:Get("InteractDodoBird")
    p1.playerToDodoBird = {}
end

function self.KnitStart(p2) -- line: 47
    -- upvalues: WatchCollectionTag (copy), KnitClient2 (copy), Maid (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), DodoAction (copy), MountType (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("dodo-bird", function(p3) -- line: 49
        -- upvalues: p2 (copy), KnitClient2 (copy), DodoAction (copy)
        p3:SetAttribute("NextSquawk", -1)
        KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
            Name = "DodoMountPrompt",
            ActionText = "Mount",
            ObjectText = "Dodo Bird",
            HoldDuration = 1.1,
            RequiresLineOfSight = false,
            Triggered = function() -- Triggered | line: 57
                -- upvalues: p3 (copy), p2 (copy), DodoAction (copy)
                p2.requestMountDodoBirdRemote:SendToServer({
                    action = DodoAction.Mount,
                    dodoBird = p3
                })
            end,
            Parent = p3
        })
    end)
    ClientSyncEvents.GenericMountMounted:connect(function(p4) -- line: 66
        -- upvalues: p2 (copy), Maid (copy), Players (copy), MountType (copy)
        if p4.mountType ~= MountType.DODO_BIRD then
            return nil
        end

        if p4.player == Players.LocalPlayer then
            p2:toggleDodoProximityPrompts(false)

            if p2.dodoBirdMaid then
                p2.dodoBirdMaid:DoCleaning()
            end

            p2.dodoBirdMaid = Maid.new()
            p2.dodoBirdMaid:GiveTask(function() -- line: 76
                -- upvalues: p2 (copy)
                p2:toggleDodoProximityPrompts(true)
            end)
            p2.dodoBirdMaid:GiveTask(p2:enableDoubleJump(p4.player.Character))
        end

        if p4.player.Character ~= nil then
            p2.playerToDodoBird[p4.player] = p2:mountPlayerOnDodoBird(p4.player.Character, p4.model)
        end
    end)
    ClientSyncEvents.GenericMountDismounted:connect(function(p5) -- line: 88
        -- upvalues: p2 (copy), MountType (copy)
        if p5.mountType ~= MountType.DODO_BIRD then
            return nil
        end

        p2:unmountPlayerFromDodoBird(p5.player)
    end)

    for _, player in Players:GetPlayers() do
        player.CharacterRemoving:Connect(function() -- line: 95
            -- upvalues: p2 (copy), player (copy)
            p2:unmountPlayerFromDodoBird(player)
        end)
    end

    Players.PlayerAdded:Connect(function(p6) -- line: 99
        -- upvalues: p2 (copy)
        p6.CharacterRemoving:Connect(function() -- line: 100
            -- upvalues: p6 (copy), p2 (copy)
            p2:unmountPlayerFromDodoBird(p6)
        end)
    end)
end

function self.mountPlayerOnDodoBird(_, p8, p9) -- line: 105
    -- upvalues: AudioManager (copy), make (copy), CollectionService (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
    AudioManager:playAudio(GameSound.DODO_BIRD_MOUNT, {
        position = p8:GetPrimaryPartCFrame().Position
    })
    p9:SetAttribute("NextSquawk", -1)
    p9:PivotTo(p8:GetPrimaryPartCFrame() * CFrame.new(0, -p9.RootPart.Size.Y, 0))
    p8.Humanoid.HipHeight += p9.RootPart.Size.Y / 2 - 0.1
    make("WeldConstraint", {
        Part0 = p8.HumanoidRootPart,
        Part1 = p9.RootPart,
        Parent = p9.RootPart
    })
    p9.Parent = p8
    CollectionService:AddTag(p9, "dodo-bird-mount")

    local track = p8.Humanoid.Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.SIT_ON_DODO_BIRD))

    track.Priority = Enum.AnimationPriority.Action
    track:Play()

    return {
        model = p9,
        sitTrack = track
    }
end

function self.unmountPlayerFromDodoBird(p10, p11) -- line: 131
    -- upvalues: AudioManager (copy), Players (copy), GameSound (copy)
    if p11 == Players.LocalPlayer then
        local dodoBirdMaid = p10.dodoBirdMaid

        if dodoBirdMaid ~= nil then
            dodoBirdMaid:DoCleaning()
        end
    end

    local v4 = p10.playerToDodoBird[p11]

    if v4 and v4.model.PrimaryPart then
        if p11.Character then
            if p11.Character.PrimaryPart then
                AudioManager:playAudio(GameSound.DODO_BIRD_DISMOUNT, {
                    position = p11.Character.PrimaryPart.Position
                })
            end

            local Humanoid = p11.Character:FindFirstChildOfClass("Humanoid")

            if Humanoid then
                Humanoid.HipHeight -= v4.model.PrimaryPart.Size.Y / 2 - 0.1
            end
        end

        v4.sitTrack:Stop()
        v4.sitTrack:Destroy()
    end

    p10.playerToDodoBird[p11] = nil
end

function self.enableDoubleJump(_, p13) -- line: 161
    -- upvalues: KnitClient2 (copy), Maid (copy), UserInputService (copy), v1 (copy)
    local v5 = false
    local n1 = 0
    local n2 = -1
    local v6 = Maid.new()

    v6:GiveTask(KnitClient2.Controllers.JumpHeightController:getJumpModifier():addModifier({
        jumpHeightMultiplier = 1.2
    }))
    v6:GiveTask(KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
        moveSpeedMultiplier = 1.7,
        blockSprint = true
    }))
    v6:GiveTask(p13.Humanoid.StateChanged:Connect(function(_, p15) -- line: 173
        -- upvalues: v5 (ref), n1 (ref)
        if p15 == Enum.HumanoidStateType.Landed then
            v5 = false
            n1 = 0
        elseif p15 == Enum.HumanoidStateType.Jumping or p15 == Enum.HumanoidStateType.Freefall then
            v5 = true
        end
    end))
    v6:GiveTask(UserInputService.JumpRequest:Connect(function() -- line: 181
        -- upvalues: p13 (copy), v5 (ref), n1 (ref), n2 (ref), v1 (copy)
        local v7 = v5

        if v7 then
            local v9 = n1 < v1.MaxDodoJumps

            v9 = v9 and n2 < time()
            v7 = v9
        end

        if not v7 then
            return
        end

        n2 = time() + 0.25
        n1 += 1
        p13.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end))

    return v6
end

function self.toggleDodoProximityPrompts(_, p17) -- line: 190
    -- upvalues: CollectionService (copy)
    for _, v11 in CollectionService:GetTagged("dodo-bird") do
        local DodoMountPrompt = v11:FindFirstChild("DodoMountPrompt")

        if DodoMountPrompt ~= nil then
            DodoMountPrompt.Enabled = p17
        end
    end
end

KnitClient.CreateController(self.new())

return nil
