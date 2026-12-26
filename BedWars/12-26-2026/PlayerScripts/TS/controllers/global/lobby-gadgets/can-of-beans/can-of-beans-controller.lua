-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, RandomUtil, AudioManager = out.AudioCategory, out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, Workspace = services.Players, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local t1 = {
    GameSound.CAN_OF_BEANS_FART_1,
    GameSound.CAN_OF_BEANS_FART_2,
    GameSound.CAN_OF_BEANS_FART_3
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 25
        return "CanOfBeansController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 31
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 35
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "CanOfBeansController"
end

function self.KnitStart(p2) -- line: 39
    -- upvalues: KnitClient (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), ItemType (copy), default (copy), t1 (copy)
    KnitController.KnitStart(p2)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.CONDIMENT_GUN, {
        sounds = t1
    })
    ClientSyncEvents.ItemConsumed:connect(function(p3) -- line: 44
        -- upvalues: p2 (copy), Players (copy), Workspace (copy), ItemType (copy), default (copy)
        if p3.itemType ~= ItemType.CAN_OF_BEANS then
            return nil
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p3.entity:getInstance())

        if PlayerFromCharacter then
            p2:playFartEffect(PlayerFromCharacter)

            if PlayerFromCharacter == Players.LocalPlayer then
                local Character = Players.LocalPlayer.Character

                if Character ~= nil then
                    Character = Character.PrimaryPart
                end

                if Character then
                    local CurrentCamera = Workspace.CurrentCamera

                    if CurrentCamera ~= nil then
                        CurrentCamera = CurrentCamera.CFrame.LookVector.Unit
                    end

                    if CurrentCamera then
                        local v3 = if Character == nil then Character else Character.AssemblyMass

                        if v3 ~= 0 and v3 == v3 and v3 then
                            local spawn = task.spawn
                            local CurrentCamera2 = CurrentCamera
                            local Character2 = Character

                            spawn(function() -- line: 81
                                -- upvalues: v3 (copy), CurrentCamera2 (copy), Character2 (copy), default (copy)
                                if not default.Client:Get("CanOfBeansLaunch"):CallServer({
                                    lookVector = CurrentCamera2
                                }) then
                                    return nil
                                end

                                Character2:ApplyImpulse(Vector3.new(CurrentCamera2.X, 0.5, CurrentCamera2.Z) * (v3 * 125))
                            end)

                            return
                        end
                    end
                end
            end
        end

        return nil
    end)
end

function self.playFartEffect(_, p5) -- line: 95
    -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), Maid (copy), make (copy), Workspace (copy), BedwarsImageId (copy), PlaceUtil (copy), t1 (copy)
    local v5 = Maid.new()
    local t5 = {
        Size = Vector3.new(4, 4, 4),
        Transparency = 1,
        Anchored = true,
        CanCollide = false,
        Shape = Enum.PartType.Ball
    }
    local Character = p5.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    t5.Position = Character
    t5.Parent = Workspace

    local v6 = make("Part", t5)

    v5:GiveTask(v6)

    local v7 = make("ParticleEmitter", {
        Enabled = false,
        Color = ColorSequence.new(Color3.new(0.07, 0.76, 0.07)),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.65),
            NumberSequenceKeypoint.new(0.25, 0.65, 0.2),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Texture = BedwarsImageId.SMOKE,
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 3, 0.5),
            NumberSequenceKeypoint.new(1, 5, 1)
        }),
        Lifetime = NumberRange.new(5, 10),
        SpreadAngle = Vector2.new(180, 180),
        Speed = NumberRange.new(1, 2),
        Parent = v6
    })
    local v8 = make("Attachment", {
        Position = Vector3.new(0, -1, 0),
        Orientation = Vector3.new(90, 0, 0),
        Parent = v6
    })
    local v9 = make("ParticleEmitter", {
        Enabled = false,
        Color = ColorSequence.new(Color3.new(0.07, 0.76, 0.07)),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.65),
            NumberSequenceKeypoint.new(0.25, 0.65, 0.2),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Texture = BedwarsImageId.SMOKE,
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 2, 0.5),
            NumberSequenceKeypoint.new(1, 4, 1)
        }),
        Lifetime = NumberRange.new(3, 6),
        SpreadAngle = Vector2.new(10, 180),
        Speed = NumberRange.new(3, 7),
        Parent = v8
    })
    local v10 = if PlaceUtil.isLobbyServer() then 20 else 100

    v7:Emit(v10)
    v9:Emit(v10)

    local v11 = RandomUtil.fromList(unpack(t1))
    local Character2 = p5.Character

    if Character2 ~= nil then
        Character2 = Character2.PrimaryPart

        if Character2 ~= nil then
            Character2 = Character2.Position
        end
    end

    local t6 = {
        position = Character2
    }
    local Character3 = p5.Character

    t6.parent = if Character3 ~= nil then Character3.PrimaryPart else Character3
    t6.category = AudioCategory.COSMETICS

    local v12 = AudioManager:playAudio(v11, t6)

    if v12 then
        v5:GiveTask(v12)
    end

    local v13 = PlaceUtil.isLobbyServer() and 4 or 10

    task.delay(v13, function() -- line: 177
        -- upvalues: v5 (copy)
        v5:DoCleaning()
    end)
end

KnitClient.CreateController(self.new())

return nil
