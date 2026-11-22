-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local UILayers = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").UILayers
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local FullScreenMenu = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "components", "full-screen-menu", "full-screen-menu").FullScreenMenu
local FullScreenMenuBackgroundPresets = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "components", "full-screen-menu", "full-screen-menu-background-presets").FullScreenMenuBackgroundPresets

local function v1(_, p2) -- line: 10
    -- upvalues: Flamework (copy), UILayers (copy), src (copy), FullScreenMenu (copy), FullScreenMenuBackgroundPresets (copy)
    local useState = p2.useState
    local v2, v3 = useState(nil)
    local v4, v5 = useState(false)

    local function v6() -- line: 14
        -- upvalues: Flamework (copy), UILayers (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.MAIN)
    end

    local t1 = {
        ContainerSize = UDim2.fromScale(1, 1)
    }
    local t2 = {}

    for v7, v8 in FullScreenMenuBackgroundPresets.GENERIC_BW_IMAGE_PRESET do
        t2[v7] = v8
    end

    t1.Background = t2
    t1.ExitButton = {
        OnClick = v6
    }
    t1.BackButton = {
        ShouldShow = v4,
        OnClick = function() -- OnClick | line: 30
            -- upvalues: v2 (copy), v3 (copy), v5 (copy)
            if v2 ~= nil then
                v2()
            end

            if v5 ~= nil then
                v5(false)
            end

            if v3 ~= nil then
                v3(function() -- line: 41
                end)
            end
        end
    }
    t1.EnableButtonBackgroundPanel = true
    t1.DisableScaleComponent = true
    t1.ScreenGuiProps = {
        ClipToDeviceSafeArea = false
    }
    t1.UseFrame = true

    return src.createElement(FullScreenMenu, t1)
end

local v9 = src2.new(src)(v1)

return {
    CollectionApp = src3.connect(function(p3, p4) -- line: 54
        local t4 = {}

        for v10, v11 in p4 do
            t4[v10] = v11
        end

        t4.SelectedEmotes = p3.Locker.selectedEmotes

        return t4
    end)(v9)
}
