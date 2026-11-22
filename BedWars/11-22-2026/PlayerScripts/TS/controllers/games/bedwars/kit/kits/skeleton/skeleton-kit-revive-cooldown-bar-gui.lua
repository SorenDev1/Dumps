-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Empty, ProgressBar = out.Empty, out.ProgressBar
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local RunService, Workspace = services.RunService, services.Workspace

local function v1(p1, p2) -- line: 12
    -- upvalues: Empty (copy), ProgressBar (copy), src (copy), RunService (copy), Workspace (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(0)

    useEffect(function() -- line: 16
        -- upvalues: p1 (copy), v3 (copy), RunService (copy), Workspace (copy)
        local connection = RunService.Heartbeat:Connect(function() -- line: 17
            -- upvalues: p1 (copy), v3 (copy), Workspace (copy)
            v3((math.clamp((Workspace:GetServerTimeNow() - p1.StartServerTime) / (p1.EndServerTime - p1.StartServerTime), 0, 1)))
        end)

        return function() -- line: 20
            -- upvalues: connection (copy)
            connection:Disconnect()
        end
    end)

    return src.createElement(Empty, {
        Size = UDim2.fromScale(1, 0.05)
    }, {
        src.createElement(ProgressBar, {
            LayoutOrder = 1,
            Flip = true,
            GradientRotation = 0,
            Progress = v2,
            Size = UDim2.fromScale(1, 1),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            BarGradient = ColorSequence.new(Color3.fromRGB(199, 166, 18), Color3.fromRGB(130, 128, 28)),
            Title = {
                text = "Revive cooldown"
            }
        })
    })
end

return {
    SkeletonKitReviveCooldownBarGUI = src2.new(src)(v1)
}
