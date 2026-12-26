-- https://lua.expert

local Players = game:GetService("Players")
local ParentParent = script.Parent.Parent
local Components, Modules = ParentParent.Components, ParentParent.Modules
local Packages = require(Modules.Packages)
local Roact = require(Packages.Directory.Roact)
local Signal = require(Packages.Directory.Signal)
local StudioTheme = require(Components.StudioTheme)
local PacketFrames = require(Components.PacketFrames)
local TopbarButtonsGroup = require(Components.TopbarButtonsGroup)
local TopbarButton = require(Components.TopbarButton)
local CoreGui = Packages.IsPlugin and game:GetService("CoreGui") or Players.LocalPlayer.PlayerGui
local PacketProfiler = Roact.Component:extend("PacketProfiler")

function PacketProfiler.init(p1) -- line: 22
    -- upvalues: Roact (copy), Signal (copy)
    p1:setState({
        MaxFrameSize = 1000
    })
    p1.Cleanup = {}

    local v1, v2 = Roact.createBinding(false)

    p1.PacketProfilerPaused = v1
    p1.SetPacketProfilerPaused = v2
    p1.OnPacketProfilerPaused = Signal.new()
    table.insert(p1.Cleanup, p1.OnPacketProfilerPaused:Connect(function(p2) -- line: 32
        -- upvalues: p1 (copy)
        p1.SetPacketProfilerPaused(p2)
    end))

    function p1.Pause(p3) -- line: 36
        -- upvalues: p1 (copy)
        p1.OnPacketProfilerPaused:Fire(p3)
    end
end

function PacketProfiler.didMount(p4) -- line: 41
    table.insert(p4.Cleanup, p4.props.Signals.ProfilerPaused:Connect(function(p5) -- line: 42
        -- upvalues: p4 (copy)
        p4.Pause(p5)
    end))
end

function PacketProfiler.willUnmount(p6) -- line: 46
    for _, v5 in p6.Cleanup do
        v5:Disconnect()
    end
end

function PacketProfiler.render(p7) -- line: 52
    -- upvalues: Packages (copy), Roact (copy), StudioTheme (copy), PacketFrames (copy), TopbarButtonsGroup (copy), TopbarButton (copy), CoreGui (copy)
    local v6 = if Packages.IsPlugin then "Left" else "Right"
    local v7 = if Packages.IsPlugin then -1 else 1

    return Roact.createElement(Roact.Portal, {
        target = CoreGui
    }, {
        PacketProfiler = Roact.createElement("ScreenGui", {
            DisplayOrder = 10,
            IgnoreGuiInset = true,
            ResetOnSpawn = false,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        }, {
            Background = StudioTheme(function(p8) -- line: 65
                -- upvalues: p7 (copy), Roact (copy), PacketFrames (copy)
                return Roact.createElement("Frame", {
                    BorderSizePixel = 1,
                    BackgroundColor3 = p8:GetColor("Light"),
                    BorderColor3 = p8:GetColor("Border"),
                    Size = UDim2.new(1, 0, 0, 50),
                    Position = UDim2.fromOffset(0, 10)
                }, {
                    PacketFrames = Roact.createElement(PacketFrames, {
                        Enabled = p7.props.Enabled,
                        MaxFrameSize = p7.state.MaxFrameSize,
                        OnPacketProfilerPaused = p7.OnPacketProfilerPaused,
                        OnPacketProfilerEnabled = p7.props.OnEnabled,
                        Signals = p7.props.Signals
                    })
                })
            end),
            Topbar = StudioTheme(function(p9) -- line: 82
                -- upvalues: p7 (copy), v7 (copy), v6 (copy), Roact (copy), TopbarButtonsGroup (copy), TopbarButton (copy)
                return Roact.createElement("Frame", {
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    BackgroundColor3 = p9:GetColor("Item"),
                    Size = UDim2.new(1, 0, 0, 10)
                }, {
                    UIListLayout = Roact.createElement("UIListLayout", {
                        FillDirection = Enum.FillDirection.Horizontal,
                        HorizontalAlignment = v6 == "Left" and Enum.HorizontalAlignment.Left or Enum.HorizontalAlignment.Right,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, 5)
                    }),
                    Title = Roact.createElement(TopbarButton, {
                        Text = "PacketProfiler",
                        Theme = p9,
                        LayoutOrder = v7
                    }),
                    MaxKBScale = Roact.createElement(TopbarButtonsGroup, {
                        Text = "Max KB scale",
                        Theme = p9,
                        Options = {
                            {
                                Name = "10 B",
                                Callback = function() -- Callback | line: 107
                                    -- upvalues: p7 (copy)
                                    p7:setState({
                                        MaxFrameSize = 10
                                    })
                                end
                            },
                            {
                                Name = "100 B",
                                Callback = function() -- Callback | line: 115
                                    -- upvalues: p7 (copy)
                                    p7:setState({
                                        MaxFrameSize = 100
                                    })
                                end
                            },
                            {
                                Name = "1 KB",
                                Callback = function() -- Callback | line: 123
                                    -- upvalues: p7 (copy)
                                    p7:setState({
                                        MaxFrameSize = 1000
                                    })
                                end
                            },
                            {
                                Name = "10 KB",
                                Callback = function() -- Callback | line: 131
                                    -- upvalues: p7 (copy)
                                    p7:setState({
                                        MaxFrameSize = 10000
                                    })
                                end
                            },
                            {
                                Name = "50 KB",
                                Callback = function() -- Callback | line: 139
                                    -- upvalues: p7 (copy)
                                    p7:setState({
                                        MaxFrameSize = 50000
                                    })
                                end
                            },
                            {
                                Name = "100 KB",
                                Callback = function() -- Callback | line: 147
                                    -- upvalues: p7 (copy)
                                    p7:setState({
                                        MaxFrameSize = 1E+05
                                    })
                                end
                            }
                        },
                        LayoutOrder = v7 * 2
                    }),
                    PausedLabel = Roact.createElement(TopbarButton, {
                        Text = p7.PacketProfilerPaused:map(function(p10) -- line: 157
                            if p10 then
                                return "[Paused]"
                            end

                            return "[Running]"
                        end),
                        Theme = p9,
                        OnClick = function() -- OnClick | line: 161
                            -- upvalues: p7 (copy)
                            p7.props.Signals.ProfilerPaused:Fire(not p7.PacketProfilerPaused:getValue())
                        end,
                        LayoutIndex = v7 * 3
                    })
                })
            end)
        })
    })
end

return PacketProfiler
