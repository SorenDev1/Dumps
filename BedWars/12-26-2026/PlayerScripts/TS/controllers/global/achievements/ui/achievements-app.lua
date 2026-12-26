-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DarkBackground, DeviceUtil, SlideIn, WidgetComponent = out.DarkBackground, out.DeviceUtil, out.SlideIn, out.WidgetComponent
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local AchievementsCore = RuntimeLib.import(script, script.Parent, "achievements-core").AchievementsCore

local function v1(p1, p2) -- line: 13
    -- upvalues: Flamework (copy), DarkBackground (copy), DeviceUtil (copy), SlideIn (copy), WidgetComponent (copy), src (copy), AchievementsCore (copy)
    local _ = p2.useState

    UDim.new(0, 10)

    local function v2() -- line: 16
        -- upvalues: p1 (copy), Flamework (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p1.AppId)
    end

    return src.createElement("ScreenGui", {
        DisplayOrder = 20,
        ResetOnSpawn = false,
        IgnoreGuiInset = DeviceUtil.isSmallScreen()
    }, {
        src.createElement(DarkBackground, {
            AppId = p1.AppId
        }),
        src.createElement(SlideIn, {}, {
            src.createElement("Frame", {
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(1, 1)
            }, {
                src.createElement("UISizeConstraint", {
                    MaxSize = Vector2.new(1600, 1000)
                }),
                src.createElement("UIPadding", {
                    PaddingBottom = UDim.new(0, 20),
                    PaddingTop = UDim.new(0, 10),
                    PaddingLeft = if DeviceUtil.isSmallScreen() then UDim.new(0, 10) else UDim.new(0.1, 0),
                    PaddingRight = if DeviceUtil.isSmallScreen() then UDim.new(0, 10) else UDim.new(0.1, 0)
                }),
                src.createElement(WidgetComponent, {
                    Title = "Achievements",
                    AppId = p1.AppId,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.fromScale(1, 1),
                    OnClose = function() -- OnClose | line: 49
                        -- upvalues: v2 (copy)
                        return v2()
                    end
                }, {
                    src.createElement(AchievementsCore, {
                        ViewingAsLocalPlayer = true
                    })
                })
            })
        })
    })
end

local v6 = src2.new(src)(v1)

return {
    AchievementsApp = src3.connect(function(p3, p4) -- line: 62
        local t6 = {}

        for v7, v8 in p4 do
            t6[v7] = v8
        end

        t6.store = p3

        return t6
    end)(v6)
}
