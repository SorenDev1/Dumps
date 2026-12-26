-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "flipper", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local useSpring = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-flipper", "src").useSpring
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1, p2) -- line: 8
    -- upvalues: src (copy), src2 (copy), useSpring (copy), images (copy)
    local v2 = p2.useValue(4)
    local v3, v4 = useSpring(p2, 1)

    p2.useEffect(function() -- line: 11
        -- upvalues: p1 (copy), v2 (copy), v4 (copy), src (copy)
        v4:onComplete(function() -- line: 12
            -- upvalues: v2 (copy), v4 (copy), src (copy)
            if v4:getValue() == 0 then
                v4:setGoal(src.Spring.new(1, {
                    dampingRatio = 0.75,
                    frequency = v2.value
                }))
            end
        end)

        local connection = p1.activatedSignal:Connect(function(p3) -- line: 20
            -- upvalues: v2 (copy), v4 (copy), src (copy)
            v2.value = p3
            v4:setGoal(src.Spring.new(0, {
                dampingRatio = 0.75,
                frequency = p3
            }))
        end)

        return function() -- line: 27
            -- upvalues: connection (copy)
            connection:Disconnect()
        end
    end)

    return src2.createElement("ImageLabel", {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromScale(1, 0.15),
        Position = UDim2.fromScale(0.5, 0.4),
        ImageTransparency = v3,
        Image = images.game_modes.block_hunt.block_hunt_nearby_icon,
        ImageColor3 = Color3.fromRGB(56, 168, 59)
    }, {
        src2.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })
end

return {
    NearbyIndicator = src3.new(src2)(v1)
}
