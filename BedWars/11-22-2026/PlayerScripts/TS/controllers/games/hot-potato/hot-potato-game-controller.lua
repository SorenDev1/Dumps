-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ImageId, AudioManager, WatchCharacter = out.ImageId, out.AudioManager, out.WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local HotPotatoConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "hot-potato", "hot-potato-config").HotPotatoConfig
local HotPotatoTeamId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "hot-potato", "hot-potato-team-id").HotPotatoTeamId
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "HotPotatoGameController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 34
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 38
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.HOT_POTATO })
    p1.Name = "HotPotatoGameController"
    p1.potatoHeads = {}
    p1.roundEndTime = 1e999
    p1.startTime = nil
    p1.effectMap = {}
end

function self.onGameInit(p2) -- line: 46
    -- upvalues: ImageId (copy), AudioManager (copy), WatchCharacter (copy), KnitClient (copy), v1 (copy), Maid (copy), make (copy), default (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), EntityUtil (copy), HotPotatoConfig (copy), HotPotatoTeamId (copy), default2 (copy), GameSound (copy)
    KnitClient.Controllers.PreloadController:runPreload({
        sounds = { GameSound.SPEED_BOOST }
    })
    WatchCharacter(function(p3, p4) -- line: 50
        -- upvalues: p2 (copy), KnitClient (copy), Players (copy)
        p4:GetAttributeChangedSignal("ItemSpeedBoost"):Connect(function() -- line: 51
            -- upvalues: p3 (copy), p4 (copy), p2 (copy), KnitClient (copy), Players (copy)
            if p4:GetAttribute("ItemSpeedBoost") ~= nil then
                p2:createSpeedBoostEffect(p3)

                if Players.LocalPlayer == p3 then
                    p2.speedMaid = KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
                        blockSprint = false,
                        moveSpeedMultiplier = p4:GetAttribute("ItemSpeedBoost")
                    })
                end
            else
                p2:removeSpeedBoostEffect(p3)

                if Players.LocalPlayer == p3 then
                    local speedMaid = p2.speedMaid

                    if speedMaid ~= nil then
                        speedMaid:Destroy()
                    end

                    p2.speedMaid = nil
                end
            end
        end)
    end)
    WatchCharacter(function(p5, _) -- line: 73
        -- upvalues: make (copy), EntityUtil (copy)
        local v4 = EntityUtil:getEntity(p5)

        if not v4 then
            return nil
        end

        v4:hideNametag()
        make("Highlight", {
            Name = "HotPotatoHighlight",
            FillTransparency = 1,
            OutlineTransparency = 1,
            Parent = p5.Character,
            OutlineColor = Color3.fromRGB(71, 217, 255)
        })
    end)
    default2.Client:OnEvent("HotPotatoHead", function(p7) -- line: 87
        -- upvalues: p2 (copy), ImageId (copy), Maid (copy), make (copy), ReplicatedStorage (copy)
        local Character = p7.player.Character

        if Character ~= nil then
            Character = Character:FindFirstChild("HotPotatoHighlight")
        end

        if p7.giveHotPotato then
            local v5 = Maid.new()
            local clone = ReplicatedStorage.Assets.Misc.HotPotatoHead:Clone()

            clone.Parent = p7.player.Character
            v5:GiveTask(clone)

            for _, v6 in Enum.NormalId:GetEnumItems() do
                make("Decal", {
                    Transparency = 1,
                    Parent = clone.Handle,
                    Texture = ImageId.PIXEL,
                    Face = v6,
                    Color3 = Color3.fromRGB(255, 66, 66)
                })
            end

            p2.potatoHeads[p7.player.UserId] = v5

            if Character then
                Character.OutlineColor = Color3.fromRGB(255, 66, 66)
                Character.OutlineTransparency = 1
            end
        else
            local v7 = p2.potatoHeads[p7.player.UserId]

            if v7 ~= nil then
                v7:DoCleaning()
            end

            p2.potatoHeads[p7.player.UserId] = nil

            if Character then
                Character.OutlineColor = Color3.fromRGB(71, 217, 255)
                Character.OutlineTransparency = 1
            end
        end
    end)
    default2.Client:OnEvent("HotPotatoSetRoundEnd", function(p8) -- line: 130
        -- upvalues: p2 (copy)
        local startTime = p2.startTime

        if startTime == 0 or startTime ~= startTime or not startTime then
            p2.startTime = os.time()
        end

        p2.roundEndTime = p2.startTime + p8.roundEndTime
    end)

    local n1 = 0
    local n2 = 0

    RunService.Heartbeat:Connect(function(p9) -- line: 139
        -- upvalues: p2 (copy), n1 (ref), n2 (ref), AudioManager (copy), KnitClient (copy), v1 (copy), default (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), HotPotatoConfig (copy), HotPotatoTeamId (copy), GameSound (copy)
        local v8 = p2.roundEndTime - os.time()

        if not (v8 < HotPotatoConfig.TRIGGER__EXPLOSION_WARNING_THRESOLD_SECONDS) then
            n1 = 0
            n2 = 0

            return
        end

        local v9 = v8 / HotPotatoConfig.TRIGGER__EXPLOSION_WARNING_THRESOLD_SECONDS

        if v9 <= HotPotatoConfig.MAX_FLASHING_RATE_SECONDS then
            v9 = HotPotatoConfig.MAX_FLASHING_RATE_SECONDS
        end

        n1 = v9
        n2 += p9

        if n2 <= n1 then
            return nil
        end

        n2 = 0

        local v10 = KnitClient.Controllers.TeamController:getTeamById(HotPotatoTeamId.COLD)

        if v10 ~= nil then
            for _, v11 in v10.members do
                local PlayerByUserId = Players:GetPlayerByUserId(v11.userId)

                if PlayerByUserId ~= nil then
                    PlayerByUserId = PlayerByUserId.Character

                    if PlayerByUserId ~= nil then
                        PlayerByUserId = PlayerByUserId:FindFirstChildWhichIsA("Highlight")
                    end
                end

                if PlayerByUserId then
                    PlayerByUserId.OutlineTransparency = n1
                end
            end
        end

        for _, v12 in v1.keys(p2.potatoHeads) do
            local PlayerByUserId = Players:GetPlayerByUserId(v12)

            if PlayerByUserId then
                local Character = PlayerByUserId.Character

                if Character then
                    local v13 = Character:WaitForChild(ReplicatedStorage.Assets.Misc.HotPotatoHead.Name, 5)

                    if v13 then
                        local toggle = v13:GetAttribute("toggle")

                        v13:SetAttribute("toggle", not (toggle ~= 0 and toggle == toggle and toggle ~= "" and toggle))

                        if toggle ~= 0 and toggle == toggle and toggle ~= "" and toggle then
                            AudioManager:playAudio(GameSound.BEEPING, {
                                volumeMultiplier = 0.3,
                                position = v13.Handle.Position,
                                playbackSpeedMultiplier = math.log(1 / n1) + 0.5
                            })
                        end

                        for _, child in v13.Handle:GetChildren() do
                            if child:IsA("Decal") then
                                if toggle == 0 then
                                    child.Transparency = 1
                                elseif toggle ~= toggle or toggle == "" then
                                    child.Transparency = 1
                                elseif toggle then
                                    child.Transparency = 0
                                else
                                    child.Transparency = 1
                                end
                            end
                        end

                        local HotPotatoHighlight = Character:FindFirstChild("HotPotatoHighlight")

                        if HotPotatoHighlight then
                            if toggle == 0 then
                                HotPotatoHighlight.OutlineTransparency = 1
                            elseif toggle ~= toggle or toggle == "" then
                                HotPotatoHighlight.OutlineTransparency = 1
                            elseif toggle then
                                HotPotatoHighlight.OutlineTransparency = 0
                            else
                                HotPotatoHighlight.OutlineTransparency = 1
                            end
                        end
                    elseif PlayerByUserId.Character == Character and Character:IsDescendantOf(Workspace) then
                        default.Warn("[HotPotatoGameController] Timed out waiting for " .. Character.Name .. "'s hot potato accessory")
                    end
                end
            end
        end
    end)
end

function self.createSpeedBoostEffect(p10, p11) -- line: 212
    -- upvalues: make (copy), ReplicatedStorage (copy)
    local Character = p11.Character

    if not (Character and Character.PrimaryPart) then
        return nil
    end

    local clone = ReplicatedStorage.Assets.Effects.SpeedBoostEffect:Clone()

    clone.Position = Character.PrimaryPart.Position
    clone.Parent = Character
    make("WeldConstraint", {
        Part0 = clone,
        Part1 = Character.PrimaryPart,
        Parent = clone
    })
    p10.effectMap[p11] = clone
end

function self.removeSpeedBoostEffect(p12, p13) -- line: 229
    local v15 = p12.effectMap[p13]

    if v15 ~= nil then
        v15:Destroy()
    end

    p12.effectMap[p13] = nil
end

KnitClient.CreateController(self.new())

return nil
