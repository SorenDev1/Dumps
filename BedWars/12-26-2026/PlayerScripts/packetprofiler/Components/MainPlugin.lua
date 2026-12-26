-- https://lua.expert

local UserInputService = game:GetService("UserInputService")
local ParentParent = script.Parent.Parent
local Plugin = ParentParent:FindFirstAncestorOfClass("Plugin")
local Components, Modules = ParentParent.Components, ParentParent.Modules
local Packages = require(Modules.Packages)
local Roact = require(Packages.Directory.Roact)
local Signal = require(Packages.Directory.Signal)

Roact.setGlobalConfig({
    elementTracing = true
})

local MainPlugin = Roact.Component:extend("MainPlugin")

function MainPlugin.init(p1) -- line: 18
    -- upvalues: Plugin (copy), Packages (copy), Signal (copy)
    p1.OnPacketProfilerEnabled = Signal.new()
    p1.IsPacketChartEnabled = not not (Plugin and Plugin:GetSetting("PacketChartEnabled") == true)
    p1.OnPacketChartEnabled = Signal.new()
    p1:setState({
        PacketProfilerEnabled = not not (Plugin and Plugin:GetSetting("PacketProfilerEnabled") == true)
    })

    if Packages.IsPlugin then
        p1.props.PacketProfiler:SetActive(p1.state.PacketProfilerEnabled)
        p1.props.PacketChart:SetActive(p1.IsPacketChartEnabled)
    end

    p1.Connections = {}
    p1.Signals = {
        ProfilerFrameSelected = Signal.new(),
        ProfilerPaused = Signal.new()
    }

    function p1.OnPacketProfilerClicked() -- line: 38
        -- upvalues: p1 (copy), Plugin (copy)
        local v2 = not p1.state.PacketProfilerEnabled

        p1.OnPacketProfilerEnabled:Fire(v2)
        p1:setState({
            PacketProfilerEnabled = v2
        })

        if Plugin then
            Plugin:SetSetting("PacketProfilerEnabled", v2)
        end
    end

    function p1.OnPacketChartClicked(p2) -- line: 49
        -- upvalues: p1 (copy), Plugin (copy)
        p2 = p2 or not p1.IsPacketChartEnabled
        p1.IsPacketChartEnabled = p2
        p1.OnPacketChartEnabled:Fire(p2)

        if Plugin then
            Plugin:SetSetting("PacketChartEnabled", p2)
        end
    end
end

function MainPlugin.didMount(p3) -- line: 60
    -- upvalues: UserInputService (copy), Packages (copy)
    if Packages.IsPlugin then
        table.insert(p3.Connections, p3.props.PacketProfiler.Click:Connect(p3.OnPacketProfilerClicked))
        table.insert(p3.Connections, p3.props.PacketChart.Click:Connect(p3.OnPacketChartClicked))
    else
        table.insert(p3.Connections, UserInputService.InputBegan:Connect(function(p4) -- line: 65
            -- upvalues: p3 (copy), UserInputService (copy)
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
                if p4.KeyCode == Enum.KeyCode.X then
                    p3.OnPacketProfilerClicked()
                elseif p4.KeyCode == Enum.KeyCode.P then
                    p3.ProfilerPaused = not p3.ProfilerPaused
                    p3.Signals.ProfilerPaused:Fire(p3.ProfilerPaused)
                end
            end
        end))
        table.insert(p3.Connections, p3.Signals.ProfilerFrameSelected:Connect(function(p5) -- line: 78
            -- upvalues: p3 (copy)
            if #p5.Packets == 0 then
                p3.OnPacketChartClicked(false)
            else
                p3.OnPacketChartClicked(true)
            end
        end))
    end
end

function MainPlugin.render(p6) -- line: 88
    -- upvalues: Plugin (copy), Components (copy), Roact (copy)
    return Roact.createFragment({
        PacketProfiler = p6.state.PacketProfilerEnabled and Roact.createElement(require(Components.PacketProfiler), {
            Enabled = true,
            OnEnabled = p6.OnPacketProfilerEnabled,
            Signals = p6.Signals
        }) or nil,
        PacketChart = Roact.createElement(require(Components.PacketChart), {
            Enabled = p6.IsPacketChartEnabled,
            OnEnabled = p6.OnPacketChartEnabled,
            Signals = p6.Signals,
            PluginMouse = Plugin and Plugin:GetMouse() or nil
        })
    })
end

function MainPlugin.willUnmount(p7) -- line: 104
    for _, v6 in p7.Connections do
        v6:Disconnect()
    end

    table.clear(p7.Connections)
end

return MainPlugin
