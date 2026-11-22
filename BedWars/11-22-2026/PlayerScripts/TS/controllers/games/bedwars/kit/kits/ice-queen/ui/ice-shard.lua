-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local IceShard = src.Component:extend("IceShard")

function IceShard.init(p1) -- line: 8
    -- upvalues: src (copy)
    p1.imageRef = src.createRef()
    p1.gradientRef = src.createRef()
end

function IceShard.render(p2) -- line: 12
    -- upvalues: src (copy)
    return src.createFragment({
        [p2.props.barNumber] = src.createElement("ImageLabel", {
            [src.Ref] = p2.imageRef,
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = 1,
            Image = p2.props.shard,
            Visible = p2.props.currentBar:map(function(p3) -- line: 19
                -- upvalues: p2 (copy)
                return p3 - 1 >= p2.props.barNumber
            end)
        }, {
            src.createElement("UIGradient", {
                Rotation = 90,
                Color = p2.props.gradient or ColorSequence.new(Color3.fromRGB(5, 167, 226), Color3.fromRGB(84, 237, 253)),
                Offset = Vector2.new(0, 0.1)
            })
        })
    })
end

function IceShard.didUpdate(p4) -- line: 31
    -- upvalues: TweenService (copy)
    if p4.props.currentBar:getValue() >= 4 then
        task.delay(0.2, function() -- line: 33
            -- upvalues: p4 (copy), TweenService (copy)
            local v1 = p4.imageRef:getValue()
            local v2 = p4.gradientRef:getValue()

            if v1 and v2 then
                TweenService:Create(v1, TweenInfo.new(0.12), {
                    ImageTransparency = 1
                }):Play()
                TweenService:Create(v2, TweenInfo.new(0.12), {
                    ImageTransparency = 1
                }):Play()
            end
        end)
    end
end

return {
    IceShard = IceShard
}
