-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local FlagTimerApp = src.Component:extend("FlagTimerApp")

function FlagTimerApp.init(p1, _) -- line: 8
    p1.alive = true
end

function FlagTimerApp.didMount(p3) -- line: 11
    -- upvalues: RuntimeLib (copy)
    RuntimeLib.Promise.defer(function() -- line: 17
        -- upvalues: p3 (copy)
        while true do
            local v1 = task.wait(0.2)

            if v1 ~= 0 and v1 == v1 then
                v1 = v1 and p3.alive
            end

            if v1 ~= 0 and v1 == v1 and v1 then
                p3:setState({})
                continue
            end

            break
        end
    end)
end

function FlagTimerApp.willUnmount(p4) -- line: 30
    p4.alive = false
end

function FlagTimerApp.render(p5) -- line: 33
    -- upvalues: Empty (copy), src (copy)
    local v2 = Color3.fromRGB(255, 255, 255)

    return src.createFragment({
        FlagTimer = src.createElement(Empty, {
            Size = UDim2.fromScale(1, 1)
        }, {
            Flag = src.createElement("Frame", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 0.9)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Vertical",
                    VerticalAlignment = "Center",
                    HorizontalAlignment = "Center",
                    SortOrder = "LayoutOrder"
                }),
                Countdown = src.createElement("TextLabel", {
                    Text = "Flag returns in ",
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    TextScaled = true,
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(1, 0.55),
                    FontFace = Font.fromName("RobotoMono", Enum.FontWeight.Bold),
                    TextColor3 = v2
                }, {
                    src.createElement("UIPadding", {
                        PaddingTop = UDim.new(0.15, 0),
                        PaddingBottom = UDim.new(0.15, 0)
                    })
                }),
                Time = src.createElement("TextLabel", {
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    TextScaled = true,
                    LayoutOrder = 1,
                    Text = "[" .. tostring(p5.props.Countdown) .. "]",
                    Size = UDim2.fromScale(1.5, 0.8),
                    FontFace = Font.fromName("RobotoMono", Enum.FontWeight.Bold),
                    TextColor3 = v2
                }, {
                    src.createElement("UIPadding", {
                        PaddingTop = UDim.new(0.15, 0),
                        PaddingBottom = UDim.new(0.15, 0)
                    })
                })
            })
        })
    })
end

function FlagTimerApp.generatorLabel(p6, p7) -- line: 85
    -- upvalues: src (copy)
    return src.createFragment({
        Countdown = src.createFragment({
            Countdown = src.createElement("TextLabel", {
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                TextScaled = true,
                LayoutOrder = 1,
                Text = "Flag returns in [" .. tostring(p6.props.Countdown) .. "]",
                Size = UDim2.fromScale(1, 0.55),
                FontFace = Font.fromName("RobotoMono", Enum.FontWeight.Bold),
                TextColor3 = p7
            }, {
                src.createElement("UIPadding", {
                    PaddingTop = UDim.new(0.15, 0),
                    PaddingBottom = UDim.new(0.15, 0)
                })
            })
        })
    })
end

return {
    FlagTimerApp = FlagTimerApp
}
