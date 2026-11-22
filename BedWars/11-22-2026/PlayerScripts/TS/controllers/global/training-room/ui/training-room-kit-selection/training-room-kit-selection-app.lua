-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DarkBackground, DeviceUtil, Empty = out.ColorUtil, out.DarkBackground, out.DeviceUtil, out.Empty
local EmptyButton, SlideIn, AudioManager = out.EmptyButton, out.SlideIn, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local TrainingRoomKitList = RuntimeLib.import(script, script.Parent, "training-room-kit-list").TrainingRoomKitList
local TrainingRoomKitSelectionRight = RuntimeLib.import(script, script.Parent, "training-room-kit-selection-right-container").TrainingRoomKitSelectionRight
local TrainingRoomKitSelectionAppBase = src.Component:extend("TrainingRoomKitSelectionAppBase")

function TrainingRoomKitSelectionAppBase.init(p1, _) -- line: 21
    -- upvalues: src (copy)
    p1.alive = true
    p1:setState({
        selectedBundle = src.None
    })
end

function TrainingRoomKitSelectionAppBase.didMount(p3) -- line: 27
    -- upvalues: RuntimeLib (copy), Flamework (copy), AudioManager (copy), Players (copy), GameSound (copy)
    AudioManager:playAudio(GameSound.UI_OPEN)

    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer ~= nil then
        LocalPlayer = LocalPlayer.Character
    end

    if not LocalPlayer then
        return
    end

    local Position = Players.LocalPlayer.Character:GetPivot().Position

    RuntimeLib.Promise.defer(function() -- line: 35
        -- upvalues: p3 (copy), Position (copy), Flamework (copy), Players (copy)
        while true do
            local v1 = task.wait(0.2)

            if v1 ~= 0 and v1 == v1 then
                v1 = v1 and p3.alive
            end

            local Character, v2

            if v1 == 0 then
                v2 = true
            elseif v1 == v1 and v1 then
                Character = Players.LocalPlayer.Character

                if Character ~= nil then
                    Character = Character:GetPivot().Position
                end

                v2 = false
            else
                v2 = true
            end

            if v2 then
                break
            end

            if ((if Character == nil then Vector3.new() else Character) - Position).Magnitude > 6 then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p3.props.AppId)
            end
        end
    end)
end

function TrainingRoomKitSelectionAppBase.render(p4) -- line: 61
    -- upvalues: ColorUtil (copy), DarkBackground (copy), DeviceUtil (copy), Empty (copy), EmptyButton (copy), SlideIn (copy), src (copy), TrainingRoomKitList (copy), TrainingRoomKitSelectionRight (copy)
    return src.createElement("ScreenGui", {
        DisplayOrder = 1500,
        IgnoreGuiInset = DeviceUtil.isSmallScreen()
    }, {
        src.createElement(DarkBackground, {
            AppId = p4.props.AppId
        }),
        src.createElement(SlideIn, {}, {
            src.createElement(EmptyButton, {
                Modal = true,
                Size = UDim2.fromScale(DeviceUtil.isSmallScreen() and 0.85 or 0.75, DeviceUtil.isSmallScreen() and 0.85 or 0.75),
                Position = UDim2.fromScale(0.5, DeviceUtil.isSmallScreen() and 0.02 or 0.1),
                AnchorPoint = Vector2.new(0.5, 0)
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1.6386036960985626
                }),
                src.createElement(Empty, {
                    Size = UDim2.fromScale(0.73, 1)
                }, {
                    src.createElement("UIListLayout", {
                        FillDirection = "Vertical"
                    }),
                    src.createElement("Frame", {
                        BorderSizePixel = 0,
                        Size = UDim2.fromScale(1, 0.09),
                        BackgroundColor3 = ColorUtil.hexColor(3092550)
                    }, {
                        src.createElement("TextLabel", {
                            Text = "<b>Choose Any Kit!</b>",
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            Font = "Roboto",
                            TextScaled = true,
                            RichText = true,
                            TextXAlignment = "Left",
                            Size = UDim2.fromScale(0.3, 0.5),
                            Position = UDim2.fromScale(0.03, 0.5),
                            AnchorPoint = Vector2.new(0, 0.5),
                            TextColor3 = Color3.fromRGB(255, 255, 255)
                        })
                    }),
                    src.createElement(TrainingRoomKitList, {
                        Size = UDim2.fromScale(1, 0.91),
                        store = p4.props.store,
                        SelectedKit = p4.state.selectedKit,
                        SetSelectedKit = function(p5) -- SetSelectedKit | line: 108
                            -- upvalues: p4 (copy), src (copy)
                            p4:setState({
                                selectedKit = p5 or src.None,
                                selectedBundle = src.None
                            })
                        end
                    })
                }),
                src.createElement(TrainingRoomKitSelectionRight, {
                    SelectedKit = p4.state.selectedKit,
                    SelectedBundle = p4.state.selectedBundle,
                    Size = UDim2.fromScale(0.27, 1),
                    Position = UDim2.fromScale(0.73, 0),
                    store = p4.props.store
                })
            })
        })
    })
end

function TrainingRoomKitSelectionAppBase.willUnmount(p6) -- line: 127
    p6.alive = false
end

return {
    TrainingRoomKitSelectionApp = src2.connect(function(p7, p8) -- line: 131
        local t7 = {
            store = p7
        }

        for v7, v8 in p8 do
            t7[v7] = v8
        end

        return t7
    end)(TrainingRoomKitSelectionAppBase)
}
