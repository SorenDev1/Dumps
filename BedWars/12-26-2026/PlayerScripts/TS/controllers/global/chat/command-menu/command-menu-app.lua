-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DarkBackground, DeviceUtil, SlideIn = out.DarkBackground, out.DeviceUtil, out.SlideIn
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local CommandMenu = RuntimeLib.import(script, script.Parent, "command-menu").CommandMenu

local function Component(p1) -- line: 10
    -- upvalues: DarkBackground (copy), DeviceUtil (copy), SlideIn (copy), src (copy), CommandMenu (copy)
    return src.createElement("ScreenGui", {
        DisplayOrder = 20,
        ResetOnSpawn = false,
        IgnoreGuiInset = not DeviceUtil.isSmallScreen()
    }, {
        src.createElement(DarkBackground, {
            AppId = p1.AppId
        }),
        src.createElement(SlideIn, {}, {
            src.createElement(CommandMenu, {
                AppId = p1.AppId,
                FocusSearch = p1.FocusSearch
            })
        })
    })
end

return {
    CommandMenuApp = src2.connect(function(_, p3) -- line: 27
        return p3
    end)(Component)
}
