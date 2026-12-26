-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, Workspace = services.Players, services.RunService, services.Workspace
local signal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "signal")
local Indicator = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "items", "metal-detector", "indicator").Indicator
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local BlockHuntTeamId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "block-hunt", "block-hunt-team-id").BlockHuntTeamId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local NearbyIndicator = RuntimeLib.import(script, script.Parent, "nearby-indicator").NearbyIndicator
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "BlockRadarController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 37
    -- upvalues: HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "BlockRadarController"
end

function self.KnitStart(p2) -- line: 41
    -- upvalues: HandKnitController (copy)
    HandKnitController.KnitStart(p2)
end

function self.isRelevantItem(_, p4) -- line: 44
    -- upvalues: ItemType (copy)
    return p4.itemType == ItemType.BLOCK_RADAR
end

function self.onEnable(p5, _, _) -- line: 47
    -- upvalues: AudioManager (copy), KnitClient (copy), Maid (copy), src (copy), Players (copy), RunService (copy), Workspace (copy), signal (copy), Indicator (copy), EntityUtil (copy), BlockHuntTeamId (copy), GameSound (copy), NearbyIndicator (copy)
    p5.directionalMaid = Maid.new()

    local v3, v4 = src.createBinding(UDim2.fromScale(0.5, 0.5))
    local v5, v6 = src.createBinding(0)
    local v7 = signal.new()
    local v8 = signal.new()
    local v9 = src.createRef()

    p5.directionalMaid:GiveTask(v7)
    p5.directionalMaid:GiveTask(v8)

    local v10 = src.mount(src.createElement("ScreenGui", {
        ResetOnSpawn = false,
        IgnoreGuiInset = true
    }, {
        src.createElement("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            BackgroundTransparency = 1,
            [src.Ref] = v9
        }),
        src.createElement(Indicator, {
            position = v3,
            rotation = v5,
            activatedSignal = v7
        })
    }), Players.LocalPlayer:FindFirstChildOfClass("PlayerGui"))

    p5.directionalMaid:GiveTask(function() -- line: 72
        -- upvalues: v10 (copy), src (copy)
        src.unmount(v10)
    end)
    p5.directionalMaid:GiveTask(RunService.Heartbeat:Connect(function() -- line: 76
        -- upvalues: p5 (copy), v4 (copy), v6 (copy), v7 (copy), v8 (copy), v9 (copy), AudioManager (copy), KnitClient (copy), Maid (copy), src (copy), Players (copy), Workspace (copy), EntityUtil (copy), BlockHuntTeamId (copy), GameSound (copy), NearbyIndicator (copy)
        local v11 = EntityUtil:getLocalPlayerEntity()
        local v12 = if v11 == nil then v11 else v11:getInstance():GetPivot().Position

        if v11 == nil or v12 == nil then
            return nil
        end

        if p5.lastTrackedHiddenPlayer ~= nil then
            local v14 = KnitClient.Controllers.TeamController:getPlayerTeam(p5.lastTrackedHiddenPlayer.player)

            if v14 ~= nil then
                v14 = v14.id
            end

            if p5.lastTrackedHiddenPlayer.player.Parent == nil or not p5.lastTrackedHiddenPlayer.player.Character or v14 == "" or not v14 or v14 ~= BlockHuntTeamId.HIDERS then
                p5.lastTrackedHiddenPlayer = nil

                return nil
            end

            local Position = p5.lastTrackedHiddenPlayer.player.Character:GetPivot().Position
            local Magnitude = (Position - v12).Magnitude

            if Magnitude > 180 then
                p5.lastTrackedHiddenPlayer = nil

                return nil
            end

            if Magnitude > 45 then
                local nearbyMaid = p5.nearbyMaid

                if nearbyMaid ~= nil then
                    nearbyMaid:DoCleaning()
                end

                local v15 = v9:getValue()
                local AbsolutePosition, AbsoluteSize = v15.AbsolutePosition, v15.AbsoluteSize
                local v16 = Workspace.CurrentCamera:WorldToViewportPoint(Position)
                local v17 = Vector2.new(v16.X, v16.Y)

                if v16.Z < 0 then
                    v17 = AbsoluteSize + AbsolutePosition - v17 + AbsolutePosition
                end

                local v18 = v17 - AbsolutePosition
                local v19 = math.atan2(v18.Y, v18.X)
                local v20 = AbsolutePosition + Vector2.new(math.cos(v19) * 80, math.sin(v19) * 80)

                v4(UDim2.fromOffset(v20.X, v20.Y))
                v6((math.deg(v19)))
            elseif not p5.nearbyMaid then
                p5.nearbyMaid = Maid.new()

                local v22 = src.mount(src.createElement("ScreenGui", {
                    ResetOnSpawn = false,
                    IgnoreGuiInset = true
                }, {
                    src.createElement("Frame", {
                        BackgroundTransparency = 1,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.fromScale(0.5, 0.5)
                    }),
                    src.createElement(NearbyIndicator, {
                        activatedSignal = v8
                    })
                }), Players.LocalPlayer:FindFirstChildOfClass("PlayerGui"))

                p5.nearbyMaid:GiveTask(function() -- line: 145
                    -- upvalues: v22 (copy), src (copy)
                    src.unmount(v22)
                end)
            end

            if p5.lastTrackedHiddenPlayer.nextBeep < time() then
                local t4 = {}

                for v23, v24 in p5.lastTrackedHiddenPlayer do
                    t4[v23] = v24
                end

                t4.nextBeep = time() + 2
                p5.lastTrackedHiddenPlayer = t4

                if Magnitude > 45 then
                    AudioManager:playAudio(GameSound.BLOCK_RADAR_FAR, {
                        position = nil,
                        volumeMultiplier = 0.5
                    })
                    v7:Fire(1)
                else
                    AudioManager:playAudio(GameSound.BLOCK_RADAR_NEAR, {
                        position = nil,
                        volumeMultiplier = 0.5
                    })
                    v8:Fire(1)
                end
            end
        else
            for _, v13 in (KnitClient.Controllers.BlockDisguiseController:getDisguisedPlayers()) do
                if not v13.Character then
                    return nil
                end

                if (v13.Character:GetPivot().Position - v12).Magnitude < 180 then
                    p5.lastTrackedHiddenPlayer = {
                        player = v13,
                        nextBeep = time() + 2
                    }
                end
            end
        end
    end))
end

function self.onDisable(p8) -- line: 190
    if p8.directionalMaid then
        p8.directionalMaid:DoCleaning()
        p8.directionalMaid = nil
    end

    if p8.nearbyMaid then
        local nearbyMaid = p8.nearbyMaid

        if nearbyMaid ~= nil then
            nearbyMaid:DoCleaning()
        end

        p8.nearbyMaid = nil
    end
end

KnitClient.CreateController(self.new())

return nil
