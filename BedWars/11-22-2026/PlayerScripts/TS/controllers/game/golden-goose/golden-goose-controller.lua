-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, RandomUtil, AudioManager, UIUtil = out.ColorUtil, out.RandomUtil, out.AudioManager, out.UIUtil
local WatchCollectionTag, WatchPlayer = out.WatchCollectionTag, out.WatchPlayer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local FireworkType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "firework", "firework-effect-type").FireworkType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local GoldenGooseBehavior = RuntimeLib.import(script, script.Parent, "golden-goose-behavior").GoldenGooseBehavior
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 33
        return "GoldenGooseController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 39
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 43
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "GoldenGooseController"
end

function self.KnitStart(p2) -- line: 47
    -- upvalues: Flamework (copy), ColorUtil (copy), AudioManager (copy), UIUtil (copy), WatchCollectionTag (copy), WatchPlayer (copy), KnitClient (copy), KnitClient2 (copy), Maid (copy), src2 (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), KnitController (copy), ClientStore (copy), default (copy), GameSound (copy), Theme (copy)
    KnitController.KnitStart(p2)
    p2:setupHonkLogic()
    WatchCollectionTag("GoosePickup", function(p3) -- line: 51
        -- upvalues: KnitClient (copy), Maid (copy), Players (copy), RunService (copy), ClientStore (copy)
        local v3 = Maid.new()

        v3:GiveTask(RunService.Heartbeat:Connect(function() -- line: 53
            -- upvalues: p3 (copy), KnitClient (copy), Players (copy), ClientStore (copy)
            local v4 = KnitClient.Controllers.TeamController:getPlayerTeam(Players.LocalPlayer)

            if v4 ~= nil then
                v4 = v4.id
            end

            local gooseOwnerTeam = ClientStore:getState().Game.gooseOwnerTeam

            p3.Enabled = v4 ~= nil and v4 ~= gooseOwnerTeam
        end))
        v3:GiveTask(p3.AncestryChanged:Connect(function() -- line: 63
            -- upvalues: p3 (copy), v3 (copy)
            if not p3.Parent then
                v3:DoCleaning()
            end
        end))
    end)
    default.Client:Get("ActiveGooseUpdate"):Connect(function(p4, p5) -- line: 69
        -- upvalues: p2 (copy), ClientStore (copy)
        ClientStore:dispatch({
            type = "RegisterActiveGoose",
            despawnTime = p4
        })

        local ownerTeamId = p5.ownerTeamId

        if ownerTeamId == "" or not ownerTeamId then
            ClientStore:dispatch({
                type = "DeleteGooseOwnerTeam"
            })
        else
            ClientStore:dispatch({
                type = "SetGooseOwnerTeam",
                ownerTeam = p5.ownerTeamId
            })
        end

        if p5.nested then
            p2:playNestEffect(p5.nested.cframe)
        end
    end)
    default.Client:Get("RequestActiveGooseUpdate"):SendToServer()
    default.Client:Get("ReceiveGoldenEgg"):Connect(function(p6) -- line: 93
        -- upvalues: AudioManager (copy), KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), GameSound (copy)
        local n1 = 0
        local v6 = false

        while true do
            local v7 = n1

            if v6 then
                n1 += 1
                v7 = n1
            else
                v6 = true
            end

            if not (n1 < p6) then
                break
            end

            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character = Character.PrimaryPart

                if Character ~= nil then
                    Character = Character.CFrame
                end
            end

            if not Character then
                return nil
            end

            local clone = ReplicatedStorage.Assets.Effects.GoldenEgg:Clone()

            KnitClient2.Controllers.ReceiveItemEffectController:playEffect(clone, (Character + Vector3.new(0, 6, 0)).Position, function() -- line: 121
                -- upvalues: Players (copy)
                local Character = Players.LocalPlayer.Character

                if Character ~= nil then
                    Character = Character.PrimaryPart

                    if Character ~= nil then
                        Character = Character.CFrame
                    end
                end

                return Character
            end, 0.5 + math.random() * 0.2):andThen(function(p7) -- line: 131
                -- upvalues: v7 (ref), AudioManager (copy), GameSound (copy)
                if p7 then
                    AudioManager:playAudio(GameSound.PICKUP_ITEM_DROP, {
                        volumeMultiplier = 0.8,
                        playbackSpeedMultiplier = v7 / 10 + 1
                    })
                end
            end)
            n1 = v7
        end
    end)
    default.Client:Get("PickupGoldenGoose"):Connect(function(p8) -- line: 144
        -- upvalues: p2 (copy), CollectionService (copy), Workspace (copy)
        local fromCFrame = p8.source.fromCFrame
        local cage_mesh
        local v8 = fromCFrame

        if p8.source.fromBoss then
            task.wait(6.166666666666666)

            local VisualGooseBoss = CollectionService:GetTagged("VisualGooseBoss")

            if #VisualGooseBoss ~= 0 then
                cage_mesh = VisualGooseBoss[1]:FindFirstChild("cage_mesh")

                if cage_mesh ~= nil then
                    cage_mesh = cage_mesh:FindFirstChild("GoosePosition")
                end

                v8 = if cage_mesh ~= nil then cage_mesh.CFrame else cage_mesh

                local GoldenGoose = Workspace:FindFirstChild("GoldenGoose")

                if GoldenGoose ~= nil then
                    GoldenGoose:Destroy()
                end
            end
        end

        local v9

        if v8 then
            v9 = v8
        else
            local Character = p8.player.Character

            if Character ~= nil then
                Character = Character:GetPivot()
            end

            v9 = if Character ~= nil then Character else CFrame.new()
        end

        p2:spawnGooseBehavior(p8.player, v9)
    end)
    WatchPlayer(function(p9, p10) -- line: 193
        -- upvalues: p2 (copy), Flamework (copy), ColorUtil (copy), UIUtil (copy), src2 (copy), Players (copy), ClientStore (copy), Theme (copy)
        local HoldingGoose = p9:GetAttribute("HoldingGoose")

        if HoldingGoose ~= 0 and HoldingGoose == HoldingGoose and HoldingGoose ~= "" and HoldingGoose then
            p2.gooseHolder = p9
        end

        p10:GiveTask(p9:GetAttributeChangedSignal("HoldingGoose"):Connect(function() -- line: 198
            -- upvalues: p9 (copy), p2 (copy), Flamework (copy), ColorUtil (copy), UIUtil (copy), src2 (copy), Players (copy), ClientStore (copy), Theme (copy)
            local HoldingGoose = p9:GetAttribute("HoldingGoose")

            if HoldingGoose ~= 0 and HoldingGoose == HoldingGoose and HoldingGoose ~= "" and HoldingGoose then
                p2.gooseHolder = p9
                ClientStore:dispatch({
                    type = "SetGooseHolder",
                    gooseHolder = p9
                })

                if p9 == Players.LocalPlayer then
                    p2.gooseHint = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src2.createElement("TextLabel", {
                        Text = "BRING THE GOOSE TO BASE!",
                        BackgroundTransparency = 1,
                        TextScaled = true,
                        AnchorPoint = Vector2.new(0.5, 1),
                        LayoutOrder = Theme.abilityActionBarPriority,
                        Position = UIUtil:getActionBarPosition(),
                        FontFace = Font.fromName("Roboto", Enum.FontWeight.ExtraBold),
                        TextColor3 = ColorUtil.WHITE,
                        Size = Theme.actionBarButtonSize
                    }, {
                        src2.createElement("UIStroke", {
                            Thickness = 1,
                            Transparency = 0.3
                        })
                    }))
                end
            else
                if p2.gooseHolder ~= p9 then
                    return
                end

                p2.gooseHolder = nil
                ClientStore:dispatch({
                    type = "DeleteGooseHolder"
                })

                if p9 == Players.LocalPlayer then
                    local gooseHint = p2.gooseHint

                    if gooseHint ~= nil then
                        gooseHint:DoCleaning()
                    end
                end
            end
        end))
    end)
end

function self.setupHonkLogic(p11) -- line: 239
    -- upvalues: Workspace (copy), default (copy)
    task.spawn(function() -- line: 240
        -- upvalues: p11 (copy), Workspace (copy), default (copy)
        local elapsed = os.clock()
        local elapsed2 = elapsed

        default.Client:Get("HonkChatMessage"):Connect(function(p12) -- line: 242
            -- upvalues: elapsed2 (ref), p11 (copy), Workspace (copy)
            local Character = p12.Character

            if Character ~= nil then
                Character = Character:GetPivot().Position
            end

            if not Character then
                return nil
            end

            local GoldenGoose = Workspace:FindFirstChild("GoldenGoose")

            if GoldenGoose ~= nil then
                GoldenGoose = GoldenGoose:GetPivot().Position
            end

            if not GoldenGoose or (GoldenGoose - Character).Magnitude > 60 or os.clock() - elapsed2 < 0.5 then
                return nil
            end

            elapsed2 = os.clock()
            task.delay(0.3, function() -- line: 267
                -- upvalues: GoldenGoose (ref), p11 (copy)
                p11:playHonk(GoldenGoose)
            end)
        end)

        while true do
            local v10 = task.wait(15 + math.random() * 15)

            if v10 ~= 0 and v10 == v10 and v10 then
                local GoldenGoose = Workspace:FindFirstChild("GoldenGoose")

                if GoldenGoose ~= nil then
                    GoldenGoose = GoldenGoose:GetPivot().Position
                end

                local elapsed3

                if GoldenGoose then
                    if os.clock() - elapsed2 < 0.5 then
                        break
                    else
                        elapsed3 = os.clock()
                        elapsed2 = elapsed3
                        p11:playHonk(GoldenGoose)
                    end
                else
                    elapsed3 = elapsed
                end

                elapsed = elapsed3
                continue
            end

            return
        end

        return nil
    end)
end

function self.playHonk(_, p14) -- line: 293
    -- upvalues: RandomUtil (copy), AudioManager (copy), GameSound (copy)
    AudioManager:playAudio(RandomUtil.fromList(GameSound.GOLDEN_GOOSE_HONK_1, GameSound.GOLDEN_GOOSE_HONK_2, GameSound.GOLDEN_GOOSE_HONK_3, GameSound.GOLDEN_GOOSE_HONK_4), {
        position = p14
    })
end

function self.playNestEffect(_, p16) -- line: 299
    -- upvalues: KnitClient (copy), FireworkType (copy)
    KnitClient.Controllers.FireworkController:playFireworkEffect(p16.Position, FireworkType.GOOSE)
end

function self.spawnGooseBehavior(p17, p18, p19) -- line: 302
    -- upvalues: Maid (copy), GoldenGooseBehavior (copy)
    if p17.gooseBehavior then
        p17.gooseBehavior:Destroy()
    end

    p17.gooseBehavior = GoldenGooseBehavior.new(p19)
    p17.gooseBehavior:updateOwner(p18)

    local v12 = Maid.new()

    v12:GiveTask(p17.gooseBehavior)
    v12:GiveTask(p18:GetAttributeChangedSignal("HoldingGoose"):Connect(function() -- line: 310
        -- upvalues: p18 (copy), v12 (copy)
        local HoldingGoose = p18:GetAttribute("HoldingGoose")

        if HoldingGoose ~= 0 and HoldingGoose == HoldingGoose and HoldingGoose ~= "" and HoldingGoose then
            return nil
        end

        v12:DoCleaning()
    end))
    v12:GiveTask(p18.AncestryChanged:Connect(function() -- line: 317
        -- upvalues: p18 (copy), v12 (copy)
        if p18.Parent then
            return nil
        end

        v12:DoCleaning()
    end))
end

KnitClient.CreateController(self.new())

return nil
