-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local SceneLoadingScreen = RuntimeLib.import(script, script.Parent, "scene-loading-screen").SceneLoadingScreen
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

return function(p1) -- line: 6
    -- upvalues: src (copy), SceneLoadingScreen (copy), images (copy)
    local v1 = src.mount(src.createElement(SceneLoadingScreen, {
        Title = "GRAVEYARD",
        Description = "Beware of the grave keeper. Dig up the correct grave or die.",
        BackgroundImage = images.ui.loading.scene_loading_background,
        TitleColor = Color3.fromHex("89ffd4")
    }), p1)

    return function() -- line: 13
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
