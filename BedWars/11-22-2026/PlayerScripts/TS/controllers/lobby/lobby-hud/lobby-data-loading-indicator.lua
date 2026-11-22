-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local CircularSpinner, Empty = out.CircularSpinner, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players

local function v1(_, p2) -- line: 9
    -- upvalues: CircularSpinner (copy), Empty (copy), src (copy), Players (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local LocalPlayer = Players.LocalPlayer
    local v2, v3 = useState(LocalPlayer:GetAttribute("PlayerProfileReady") == true)

    useEffect(function() -- line: 14
        -- upvalues: LocalPlayer (copy), v3 (copy)
        local function v4() -- line: 15
            -- upvalues: LocalPlayer (copy), v3 (copy)
            return v3(LocalPlayer:GetAttribute("PlayerProfileReady") == true)
        end

        local connection = LocalPlayer:GetAttributeChangedSignal("PlayerProfileReady"):Connect(v4)

        v3(LocalPlayer:GetAttribute("PlayerProfileReady") == true)

        return function() -- line: 20
            -- upvalues: connection (copy)
            return connection:Disconnect()
        end
    end, {})

    if v2 then
        return src.createFragment()
    end

    return src.createElement(Empty, {
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 16, 1, -16),
        Size = UDim2.fromOffset(180, 28)
    }, {
        src.createElement(CircularSpinner, {
            Size = UDim2.fromOffset(24, 24),
            Position = UDim2.fromOffset(0, 2)
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            Text = "Loading Data...",
            TextSize = 16,
            TextStrokeTransparency = 0.5,
            Position = UDim2.fromOffset(34, 0),
            Size = UDim2.new(1, -34, 1, 0),
            Font = Enum.Font.GothamMedium,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextXAlignment = Enum.TextXAlignment.Left
        })
    })
end

return {
    LobbyDataLoadingIndicator = src2.new(src)(v1)
}
