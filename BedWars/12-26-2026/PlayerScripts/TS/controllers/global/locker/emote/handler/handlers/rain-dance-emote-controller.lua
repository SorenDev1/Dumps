-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local NumberSequenceBuilder = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lobby", "ambience", "number-sequence-builder").NumberSequenceBuilder
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local t1 = {
    freqSeconds = 0.1,
    airMaxRelativeY = -1.5,
    groundMaxRelativeXz = 0.2,
    airXzSpread = { -1.5, 1.5 },
    groundYSpread = { -0.3, -1 }
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 32
        return "RainDanceEmoteController"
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
    p1.Name = "RainDanceEmoteController"
end

function self.KnitStart(p2) -- line: 46
    -- upvalues: RuntimeLib (copy), KnitClient (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), NumberSequenceBuilder (copy), KnitController (copy), EmoteType (copy), EmoteHandler (copy), images (copy), t1 (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local RAIN_DANCE = EmoteType.RAIN_DANCE
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 54
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 60
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 64
        -- upvalues: make (copy), NumberSequenceBuilder (copy), EmoteHandler (copy), images (copy)
        EmoteHandler.constructor(p3, ...)
        p3.baseBeam = make("Beam", {
            Enabled = true,
            TextureSpeed = 2,
            FaceCamera = true,
            Segments = 1,
            Width0 = 0.1,
            Width1 = 0.1,
            Texture = images.environments.weather.rain.rain_straight_texture,
            Transparency = NumberSequenceBuilder.new():addKeypoint(0, 0.5):addKeypoint(1, 0.3):build(),
            Color = ColorSequence.new(Color3.fromRGB(59, 207, 195))
        })
    end

    function self.onEnable(p4, _, p6, _, p8) -- line: 78
        -- upvalues: RuntimeLib (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), t1 (copy)
        local v5 = RuntimeLib.Promise.delay(1):andThen(function() -- line: 79
            -- upvalues: p4 (copy), p6 (copy), p8 (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), t1 (copy)
            local clone = ReplicatedStorage.Assets.Effects.Cloud:Clone()

            clone.Position = p6:GetPivot().Position + Vector3.new(0, 6, 0)
            clone.Parent = Workspace

            local Cloud = clone:FindFirstChild("Cloud")

            if Cloud then
                Cloud.Enabled = true
            end

            p8:GiveTask(clone)
            wait(1)

            local t8 = {}
            local t9 = {}
            local t10 = {}
            local n1 = 0
            local v6 = false

            while true do
                if v6 then
                    n1 += 1
                else
                    v6 = true
                end

                if n1 < 15 then
                    local v7 = make("Attachment", {
                        Parent = clone,
                        Position = p4:getRandomAirAttachmentPosition()
                    })
                    local v8 = make("Attachment", {
                        Parent = clone,
                        Position = p4:getRandomGroundAttachmentPosition(v7.Position)
                    })
                    local clone2 = p4.baseBeam:Clone()

                    clone2.Parent = clone
                    clone2.Attachment0 = v7
                    clone2.Attachment1 = v8
                    table.insert(t8, clone2)
                    table.insert(t9, v7)
                    table.insert(t10, v8)
                    continue
                end

                break
            end

            p8:GiveTask(task.spawn(function() -- line: 123
                -- upvalues: t8 (copy), t9 (copy), t10 (copy), p4 (copy), t1 (copy)
                while { wait(t1.freqSeconds) } do
                    local v10 = math.round(math.random() * (#t8 - 1))
                    local v11 = t8[v10 + 1]
                    local v12 = t10[v10 + 1]
                    local v13 = t9[v10 + 1]

                    if not v11.Enabled then
                        v13.Position = p4:getRandomAirAttachmentPosition()
                        v12.Position = p4:getRandomGroundAttachmentPosition(v13.Position)
                    end

                    v11.Enabled = not v11.Enabled
                end
            end))
        end)

        p8:GiveTask(function() -- line: 137
            -- upvalues: v5 (copy)
            return v5:cancel()
        end)
    end

    function self.onDisable(_, _, _, _) -- line: 141
    end

    function self.getRandomAirAttachmentPosition(_) -- line: 143
        -- upvalues: t1 (copy)
        return (Vector3.new(math.random(t1.airXzSpread[1], t1.airXzSpread[2]), math.random() * t1.airMaxRelativeY, math.random(t1.airXzSpread[1], t1.airXzSpread[2])))
    end

    function self.getRandomGroundAttachmentPosition(_, p15) -- line: 146
        -- upvalues: t1 (copy)
        local v18 = math.random() * (t1.groundYSpread[2] - t1.groundYSpread[1]) + t1.groundYSpread[1]

        return p15 + Vector3.new(math.random() * t1.groundMaxRelativeXz, v18, math.random() * t1.groundMaxRelativeXz)
    end

    EmoteHandlerController:registerHandler(RAIN_DANCE, self)
end

KnitClient.CreateController(self.new())

return nil
