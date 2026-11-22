-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ProgressBar = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ProgressBar
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function readHealth(p1) -- line: 13
    local Health = p1:GetAttribute("Health")

    if Health == nil then
        Health = 0
    end

    local MaxHealth = p1:GetAttribute("MaxHealth")

    if MaxHealth == nil then
        MaxHealth = 0
    end

    return {
        health = math.max(0, Health),
        maxHealth = math.max(0, MaxHealth)
    }
end

local function v1(p2, p3) -- line: 29
    -- upvalues: ProgressBar (copy), src (copy), Theme (copy), readHealth (copy)
    local useState, useEffect = p3.useState, p3.useEffect
    local v2, v3 = useState((readHealth(p2.gargoyle)))

    useEffect(function() -- line: 33
        -- upvalues: p2 (copy), v3 (copy), readHealth (copy)
        v3((readHealth(p2.gargoyle)))

        local function v4() -- line: 35
            -- upvalues: p2 (copy), v3 (copy), readHealth (copy)
            return v3((readHealth(p2.gargoyle)))
        end

        local connection = p2.gargoyle:GetAttributeChangedSignal("Health"):Connect(v4)
        local connection2 = p2.gargoyle:GetAttributeChangedSignal("MaxHealth"):Connect(v4)

        return function() -- line: 40
            -- upvalues: connection (copy), connection2 (copy)
            connection:Disconnect()
            connection2:Disconnect()
        end
    end, { p2.gargoyle })

    local v5 = if v2.maxHealth > 0 then math.clamp(v2.health / v2.maxHealth, 0, 1) else 0

    return src.createElement(ProgressBar, {
        AcceptZero = true,
        Size = Theme.actionBarProgressBarSize,
        Progress = v5,
        BarGradient = ColorSequence.new(Color3.fromRGB(217, 51, 51), Color3.fromRGB(138, 38, 18)),
        BarBackgroundOnlyChildren = {
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextScaled = true,
                TextStrokeTransparency = 0.5,
                ZIndex = 10,
                Size = UDim2.fromScale(1, 1),
                Text = tostring((math.ceil(v2.health))) .. "/" .. tostring((math.ceil(v2.maxHealth))),
                Font = Enum.Font.SourceSansBold,
                TextColor3 = Color3.fromRGB(255, 255, 255)
            }, {
                src.createElement("UIPadding", {
                    PaddingTop = UDim.new(0.1, 0),
                    PaddingBottom = UDim.new(0.1, 0)
                })
            })
        }
    })
end

return {
    GargoyleHealthUi = src2.new(src)(v1)
}
