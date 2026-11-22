-- https://lua.expert

local ParentParent = script.Parent.Parent
local Components, Modules = ParentParent.Components, ParentParent.Modules
local Packages = require(Modules.Packages)
local Roact = require(Packages.Directory.Roact)
local StudioSettings = require(Components.StudioSettings)
local StudioThemeProvider = Roact.Component:extend("StudioThemeProvider")

function StudioThemeProvider.init(p1) -- line: 11
    -- upvalues: StudioSettings (copy)
    p1:setState({
        CurrentTheme = StudioSettings.Theme
    })
    p1.StudioThemeChanged = StudioSettings.ThemeChanged:Connect(function() -- line: 15
        -- upvalues: p1 (copy), StudioSettings (copy)
        p1:setState({
            CurrentTheme = StudioSettings.Theme
        })
    end)
end

function StudioThemeProvider.render(p2) -- line: 22
    -- upvalues: Roact (copy)
    return Roact.oneChild(p2.props[Roact.Children])(p2.state.CurrentTheme)
end

function StudioThemeProvider.willUnmount(p3) -- line: 27
    p3.StudioThemeChanged:Disconnect()
end

local function StudioTheme(p4) -- line: 31
    -- upvalues: Roact (copy), StudioThemeProvider (copy)
    return Roact.createElement(StudioThemeProvider, {}, {
        Component = p4
    })
end

return StudioTheme
