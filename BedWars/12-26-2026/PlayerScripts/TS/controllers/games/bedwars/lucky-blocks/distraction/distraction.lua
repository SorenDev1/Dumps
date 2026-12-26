-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Empty, UIUtil = out.Empty, out.UIUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local PlayerViewport = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "global", "kit-shop", "ui", "misc", "player-viewport").PlayerViewport
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local EngineerFilmEffect = RuntimeLib.import(script, script.Parent.Parent.Parent, "kit", "kits", "watcher", "ui", "engineer-film-effect").EngineerFilmEffect
local Distraction = src.Component:extend("Distraction")

function Distraction.init(p1, _) -- line: 13
    -- upvalues: src (copy)
    local v1, v2 = src.createBinding(0.9)

    p1.transparency = v1
    p1.setTransparency = v2
end

function Distraction.render(p3) -- line: 16
    -- upvalues: Empty (copy), UIUtil (copy), src (copy), PlayerViewport (copy), Theme (copy), EngineerFilmEffect (copy)
    local v3 = if math.random(1, 100) <= 2 then "http://www.roblox.com/asset/?id=5917459365" else "http://www.roblox.com/asset/?id=4841405708"
    local t1 = {}
    local v4 = #t1
    local t2 = {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(1, 0, 1, 0)
    }
    local t3 = {}
    local v5 = #t3
    local t4 = {
        BackgroundTransparency = 1,
        ZIndex = 3,
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UIUtil:getActionBarPosition() - UDim2.new(0, 0, 0.1, 0)
    }

    t4.Size = UDim2.new(0.8, 0, 0.1, 0)
    t4.Text = "Hacked by Vulcan!!!!"
    t4.Font = "Ubuntu"
    t4.TextColor3 = Color3.fromRGB(255, 255, 255)
    t4.TextScaled = true
    t3[v5 + 1] = src.createElement("TextLabel", t4, {
        src.createElement("UIStroke", {
            Thickness = 5,
            Color = Theme.backgroundSecondary
        })
    })
    t3[v5 + 2] = src.createElement(PlayerViewport, {
        Animation = v3,
        Size = UDim2.new(1, 0, 1, 0)
    })
    t1[v4 + 1] = src.createElement(Empty, t2, t3)
    t1[v4 + 2] = src.createElement(EngineerFilmEffect, {
        transparency = p3.transparency
    })

    return src.createFragment(t1)
end

return {
    DistractionWrapper = function() -- DistractionWrapper | line: 59
        -- upvalues: src (copy), Distraction (copy)
        return src.createElement("ScreenGui", {}, { src.createElement(Distraction) })
    end,
    Distraction = Distraction
}
