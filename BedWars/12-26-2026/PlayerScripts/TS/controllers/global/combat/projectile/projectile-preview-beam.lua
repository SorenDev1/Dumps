-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, GameQueryUtil = out.DeviceUtil, out.GameQueryUtil
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local CollectionService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").CollectionService
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "ProjectilePreviewBeam"
    end
})

self.__index = self

function self.new(...) -- line: 16
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3) -- line: 20
    -- upvalues: DeviceUtil (copy), GameQueryUtil (copy), make (copy), CollectionService (copy)
    local v3 = if p3 == nil then ColorSequence.new(Color3.fromRGB(255, 229, 127)) else p3

    p1.folder = make("Folder", {
        Name = "ProjectilePreviewBeam",
        Parent = p2
    })

    local t4 = {
        Transparency = 1,
        CanCollide = false,
        CanTouch = false,
        CanQuery = false,
        CastShadow = false,
        Anchored = true,
        Parent = p1.folder
    }

    p1.fromPart = make("Part", t4)
    p1.toPart = make("Part", t4)
    GameQueryUtil:setQueryIgnored(p1.fromPart, true)
    GameQueryUtil:setQueryIgnored(p1.toPart, true)

    local v4 = (if DeviceUtil.isMobileControls() then 3 else 1) * 0.08

    p1.beam = make("Beam", {
        FaceCamera = true,
        Segments = 300,
        Brightness = 1,
        Attachment0 = make("Attachment", {
            Parent = p1.fromPart
        }),
        Attachment1 = make("Attachment", {
            Parent = p1.toPart
        }),
        Color = v3,
        Transparency = NumberSequence.new(0),
        Width0 = v4,
        Width1 = v4,
        Parent = p1.folder
    })
    CollectionService:AddTag(p1.beam, "projectile-preview-beam")
end

function self.update(p4, p5, p6, p7) -- line: 60
    local v5 = p6 * 2 - (p5 + p7) * 0.5
    local v6 = v5 * 0.6666666666666666 + p5 * 0.3333333333333333
    local v7 = v5 * 0.6666666666666666 + p7 * 0.3333333333333333
    local Magnitude = (p5 - p6).Magnitude

    p4.beam.Enabled = Magnitude + (p6 - p7).Magnitude > 0.001
    p4:setEndpoint(p4.fromPart, p5, v6 - p5)
    p4:setEndpoint(p4.toPart, p7, p7 - v7)
    p4.beam.CurveSize0 = (v6 - p5).Magnitude
    p4.beam.CurveSize1 = (v7 - p7).Magnitude

    return v6, v7
end

function self.setEndpoint(_, p9, p10, p11) -- line: 89
    local v8 = if p11.Magnitude > 0.001 then p11.Unit else Vector3.new(1, 0, 0)
    local Unit = v8:Cross(if math.abs(v8.Y) > 0.99 then Vector3.new(0, 0, 1) else Vector3.new(0, 1, 0)).Unit

    p9.CFrame = CFrame.fromMatrix(p10, v8, Unit:Cross(v8), Unit)
end

function self.Destroy(p12) -- line: 95
    p12.folder:Destroy()
end

return {
    ProjectilePreviewBeam = self
}
