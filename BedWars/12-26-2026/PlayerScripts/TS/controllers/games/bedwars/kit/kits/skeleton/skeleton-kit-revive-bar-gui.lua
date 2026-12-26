-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Empty, ProgressBar = out.Empty, out.ProgressBar
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local RunService, Workspace = services.RunService, services.Workspace

local function v1(p1, p2) -- line: 11
    -- upvalues: Empty (copy), ProgressBar (copy), src (copy), RunService (copy), Workspace (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(0)

    useEffect(function() -- line: 15
        -- upvalues: p1 (copy), v3 (copy), RunService (copy), Workspace (copy)
        local connection = RunService.Heartbeat:Connect(function() -- line: 16
            -- upvalues: p1 (copy), v3 (copy), Workspace (copy)
            v3((math.clamp((Workspace:GetServerTimeNow() - p1.StartServerTime) / (p1.EndServerTime - p1.StartServerTime), 0, 1)))
        end)

        return function() -- line: 19
            -- upvalues: connection (copy)
            connection:Disconnect()
        end
    end)

    if p1.IsOnActionBar then
        return src.createElement(Empty, {
            Size = UDim2.fromScale(1, 0.05)
        }, {
            src.createElement(ProgressBar, {
                LayoutOrder = 1,
                Flip = false,
                GradientRotation = 0,
                Progress = v2,
                Size = UDim2.fromScale(1, 1),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                BarGradient = ColorSequence.new(Color3.fromRGB(214, 59, 71), Color3.fromRGB(199, 64, 255)),
                Title = {
                    text = "Reviving..."
                }
            })
        })
    end

    return src.createFragment({
        SkeletonKitReviveBar = src.createElement("BillboardGui", {
            StudsOffsetWorldSpace = Vector3.new(0, 2, 0),
            ResetOnSpawn = false,
            MaxDistance = 100,
            Adornee = p1.Target,
            Size = UDim2.fromScale(6, 0.5)
        }, {
            src.createElement(ProgressBar, {
                LayoutOrder = 1,
                Flip = false,
                GradientRotation = 0,
                Progress = v2,
                Size = UDim2.fromScale(1, 1),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                BarGradient = ColorSequence.new(Color3.fromRGB(28, 84, 10), Color3.fromRGB(5, 33, 10)),
                Title = {
                    text = "Reviving..."
                }
            })
        })
    })
end

return {
    SkeletonKitReviveBarGUI = src2.new(src)(v1)
}
