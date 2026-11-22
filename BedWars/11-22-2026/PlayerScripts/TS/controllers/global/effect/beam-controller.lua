-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "BeamController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 22
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BeamController"
end

self.createBeam = RuntimeLib.async(function(_, p3) -- line: 26
    -- upvalues: make (copy), TweenService (copy)
    local v4 = make("Attachment", {
        Parent = p3.source
    })
    local v5 = make("Attachment", {
        Parent = p3.target
    })

    if v4 and v5 then
        local v6 = make("Beam", {
            Width0 = 0,
            Width1 = 0,
            CurveSize0 = 0,
            CurveSize1 = 0,
            FaceCamera = true,
            Attachment0 = v4,
            Attachment1 = v5,
            Color = ColorSequence.new(p3.color),
            Parent = v4
        })
        local v7 = TweenInfo.new(p3.duration)
        local width0 = p3.width0

        if width0 == nil then
            width0 = 1
        end

        local t4 = {
            Width0 = width0
        }
        local width1 = p3.width1

        t4.Width1 = if width1 == nil then 1 else width1

        local curveSize0 = p3.curveSize0

        t4.CurveSize0 = if curveSize0 == nil then 1 else curveSize0

        local curveSize1 = p3.curveSize1

        t4.CurveSize1 = if curveSize1 == nil then 1 else curveSize1
        TweenService:Create(v6, v7, t4):Play()
        task.delay(p3.duration, function() -- line: 73
            -- upvalues: v6 (copy)
            v6:Destroy()
        end)
    end
end)

function self.KnitStart(p4) -- line: 78
    -- upvalues: KnitController (copy), default (copy)
    KnitController.KnitStart(p4)
    default.Client:Get("BeamEffect"):Connect(function(p5) -- line: 80
        -- upvalues: p4 (copy)
        p4:createBeam({
            source = p5.source,
            target = p5.target,
            width0 = p5.width0,
            width1 = p5.width1,
            curveSize0 = p5.curveSize0,
            curveSize1 = p5.curveSize1,
            color = p5.color,
            duration = p5.duration
        })
    end)
end

KnitClient.CreateController(self.new())

return nil
