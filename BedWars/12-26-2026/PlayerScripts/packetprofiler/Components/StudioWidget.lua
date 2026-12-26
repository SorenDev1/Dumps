-- https://lua.expert

local Plugin = script:FindFirstAncestorOfClass("Plugin")
local Modules = Plugin:FindFirstChildOfClass("Script").Modules
local Packages = require(Modules.Packages)
local Roact = require(Packages.Directory.Roact)
local StudioWidget = Roact.Component:extend("StudioWidget")

function StudioWidget.init(p1) -- line: 10
    -- upvalues: Plugin (copy)
    local v1 = DockWidgetPluginGuiInfo.new(p1.props.InitialDockState, p1.props.Enabled, false, p1.props.DefaultSize.X, p1.props.DefaultSize.Y, p1.props.MinimumSize.X, p1.props.MinimumSize.Y)
    local v2 = Plugin:CreateDockWidgetPluginGui(p1.props.WidgetId, v1)

    v2.Title = p1.props.WidgetTitle
    v2.Name = p1.props.WidgetId
    v2.ZIndexBehavior = p1.props.ZIndexBehavior or Enum.ZIndexBehavior.Global
    p1.Widget = v2
end

function StudioWidget.didMount(p2) -- line: 29
    p2.OnEnabled = p2.props.OnEnabled:Connect(function(p3) -- line: 30
        -- upvalues: p2 (copy)
        p2.Widget.Enabled = p3
    end)
    p2.Widget:BindToClose(function() -- line: 33
        -- upvalues: p2 (copy)
        p2.Widget.Enabled = false
    end)
end

function StudioWidget.render(p4) -- line: 38
    -- upvalues: Roact (copy)
    return Roact.createElement(Roact.Portal, {
        target = p4.Widget
    }, p4.props[Roact.Children])
end

function StudioWidget.didUpdate(p5, p6) -- line: 44
    if p5.props.Enabled ~= p6.Enabled then
        p5.Widget.Enabled = p5.props.Enabled
    end
end

function StudioWidget.willUnmount(p7) -- line: 50
    p7.OnEnabled:Disconnect()
end

return StudioWidget
