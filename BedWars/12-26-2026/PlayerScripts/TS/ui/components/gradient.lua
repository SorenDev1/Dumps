-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.HORIZONTAL_SLIDE = 0
t1[0] = "HORIZONTAL_SLIDE"
self.ROTATE = 1
t1[1] = "ROTATE"

local function v2(p1, p2) -- line: 20
    -- upvalues: Linear (copy), Maid (copy), src (copy), RunService (copy), default (copy), self (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local t4 = {}

    for v3, v4 in p1 do
        t4[v3] = v4
    end

    t4.Animation = nil

    local v5 = useState(src.createRef())

    useEffect(function() -- line: 30
        -- upvalues: p1 (copy), v5 (copy), Linear (copy), Maid (copy), RunService (copy), default (copy), self (copy)
        local v6 = v5:getValue()

        if not v6 then
            return nil
        end

        local v7 = Maid.new()
        local Animation = p1.Animation

        if Animation == self.HORIZONTAL_SLIDE then
            local v8 = true
            local Rotation = v6.Rotation

            v7:GiveTask(function() -- line: 42
                -- upvalues: v8 (ref)
                v8 = false
            end)

            local n1 = 3

            v7:GiveTask(RunService.Heartbeat:Connect(function(p3) -- line: 46
                -- upvalues: v6 (copy), Rotation (copy), n1 (ref), Linear (copy), default (copy)
                n1 += p3

                if n1 >= 3 then
                    if v6.Rotation == Rotation + 0 then
                        v6.Rotation = Rotation + 180
                        v6.Offset = Vector2.new(1, 0)
                        default(3, Linear, function(p4) -- line: 52
                            -- upvalues: v6 (copy)
                            v6.Offset = p4
                        end, Vector2.new(1, 0), Vector2.new(-1, 0))
                    else
                        v6.Rotation = Rotation + 0
                        v6.Offset = Vector2.new(1, 0)
                        default(3, Linear, function(p5) -- line: 58
                            -- upvalues: v6 (copy)
                            v6.Offset = p5
                        end, Vector2.new(1, 0), Vector2.new(-1, 0))
                    end

                    n1 = 0
                end
            end))
        elseif Animation == self.ROTATE then
            v7:GiveTask(RunService.Heartbeat:Connect(function(p6) -- line: 69
                -- upvalues: v6 (copy)
                v6.Rotation = (v6.Rotation + 45 * p6) % 360
            end))
        end

        return function() -- line: 76
            -- upvalues: v7 (copy)
            v7:DoCleaning()
        end
    end, {})

    local t5 = {}

    for v9, v10 in t4 do
        t5[v9] = v10
    end

    t5[src.Ref] = v5

    return src.createElement("UIGradient", t5)
end

return {
    GradientAnimationType = self,
    Gradient = src2.new(src)(v2)
}
