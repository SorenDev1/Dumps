-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local WindWalkerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "wind-walker", "wind-walker-util").WindWalkerUtil
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local ORB_DECAY_SECONDS = WindWalkerUtil.ORB_DECAY_SECONDS
local wind_walker_damage_image = images.kits.wind_walker.wind_walker_damage_image
local WindWalkerStatus = src.Component:extend("WindWalkerStatus")

function WindWalkerStatus.init(p1, _) -- line: 13
    -- upvalues: src (copy)
    p1.stackRef = src.createRef()
    p1.timerRef = src.createRef()
    p1:setState({
        stack = 0,
        time = 0
    })
end

function WindWalkerStatus.render(p3) -- line: 21
    -- upvalues: src (copy), wind_walker_damage_image (copy)
    return src.createFragment({
        WindWalkerEffect = src.createElement("Frame", {
            BackgroundTransparency = 0.3,
            BorderSizePixel = 0,
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
            Size = UDim2.fromScale(1.5, 1.5),
            BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.1, 0)
            }),
            src.createElement("UIStroke", {
                Color = Color3.fromRGB(255, 255, 255)
            }),
            EffectImage = src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                BorderSizePixel = 1,
                Size = UDim2.fromScale(0.8, 0.8),
                Image = wind_walker_damage_image,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5)
            }),
            EffectStack = src.createElement("TextLabel", {
                [src.Ref] = p3.stackRef,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.8, 0.8),
                Text = tostring(p3.state.stack),
                Font = Enum.Font.Roboto,
                TextSize = 24,
                BackgroundTransparency = 1,
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
                TextStrokeTransparency = 0
            }),
            EffectTimer = src.createElement("TextLabel", {
                [src.Ref] = p3.timerRef,
                Visible = p3.state.stack > 0,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 1),
                Text = p3:formattedTime(p3.state.time),
                Font = Enum.Font.Roboto,
                TextSize = 24,
                BackgroundTransparency = 1,
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
                TextStrokeTransparency = 0
            }, {
                src.createElement("UIPadding", {
                    PaddingTop = UDim.new(0, 30)
                })
            })
        })
    })
end

function WindWalkerStatus.didMount(p4) -- line: 76
    -- upvalues: ClientSyncEvents (copy), ORB_DECAY_SECONDS (copy)
    ClientSyncEvents.WindWalkerOrbUpdate:connect(function(p5) -- line: 77
        -- upvalues: p4 (copy), ORB_DECAY_SECONDS (copy)
        p4:setState({
            stack = p5.orbCount,
            time = if p5.orbCount > 0 then ORB_DECAY_SECONDS else 0
        })
    end)
    p4:startTimer()
end

function WindWalkerStatus.startTimer(p6) -- line: 85
    -- upvalues: RunService (copy)
    local n1 = 0

    RunService.Heartbeat:Connect(function(p7) -- line: 87
        -- upvalues: p6 (copy), n1 (ref)
        n1 += p7

        if n1 >= 1 then
            n1 = 0

            if p6.state.time > 0 then
                p6:setState({
                    time = p6.state.time - 1
                })
            end
        end
    end)
end

function WindWalkerStatus.formattedTime(_, p9) -- line: 100
    if p9 >= 60 then
        local v3 = math.abs(60 - p9)

        if v3 < 10 then
            return "1:0" .. tostring(v3)
        end

        return "1:" .. tostring(v3)
    end

    if p9 < 10 then
        return "0:0" .. tostring(p9)
    end

    return "0:" .. tostring(p9)
end

return {
    WindWalkerStatus = WindWalkerStatus
}
