-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId

local function v1(p1, p2) -- line: 14
    -- upvalues: src (copy), RunService (copy), BedwarsImageId (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(p1.getUsed())
    local v4, v5 = useState(p1.isVisible())

    useEffect(function() -- line: 19
        -- upvalues: p1 (copy), v3 (copy), v5 (copy), RunService (copy)
        local n1 = 0
        local connection = RunService.Heartbeat:Connect(function(p3) -- line: 21
            -- upvalues: n1 (ref), p1 (copy), v3 (copy), v5 (copy)
            n1 += p3

            if n1 < 0.25 then
                return nil
            end

            n1 = 0
            v3(p1.getUsed())
            v5(p1.isVisible())
        end)

        return function() -- line: 30
            -- upvalues: connection (copy)
            return connection:Disconnect()
        end
    end, {})

    local v6 = p1.max <= v2

    return src.createElement("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.2, 1),
        Visible = v4
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 3.667
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            Padding = UDim.new(0, 2)
        }),
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Image = BedwarsImageId.GARGOYLE_STATUE
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        }),
        src.createElement("TextLabel", {
            Font = "LuckiestGuy",
            TextScaled = true,
            TextXAlignment = "Left",
            TextYAlignment = "Center",
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.8, 0.8),
            Text = tostring(v2) .. "/" .. tostring(p1.max),
            TextColor3 = if v6 then Color3.fromRGB(255, 90, 90) else Color3.fromRGB(255, 255, 255)
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 2
            })
        })
    })
end

return {
    GargoyleCapacityUi = src2.new(src)(v1)
}
