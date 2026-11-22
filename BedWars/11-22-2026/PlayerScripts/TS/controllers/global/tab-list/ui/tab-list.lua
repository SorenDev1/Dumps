-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local MatchEventList = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "game", "match", "ui", "match-event", "match-event-list").MatchEventList
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "tab-list", "tab-list-config")
local calcCardsDimensions, tabListLayout = v1.calcCardsDimensions, v1.tabListLayout
local TabListTeamCards = RuntimeLib.import(script, script.Parent, "tab-list-team-cards").TabListTeamCards

local function v2(_, p2) -- line: 11
    -- upvalues: src (copy), MatchEventList (copy), calcCardsDimensions (copy), tabListLayout (copy), TabListTeamCards (copy)
    local _ = p2.useState
    local v3 = calcCardsDimensions()

    return src.createFragment({
        TabListScreenGui = src.createElement("ScreenGui", {
            DisplayOrder = 1002,
            IgnoreGuiInset = true,
            ResetOnSpawn = false
        }, {
            TabListFrame = src.createElement("Frame", {
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(tabListLayout.heightScale, tabListLayout.widthScale),
                AnchorPoint = Vector2.new(0.5, 0),
                Position = UDim2.new(tabListLayout.openedPositionX, 0, tabListLayout.openedPositionY, 0)
            }, {
                src.createElement("UISizeConstraint", {
                    MaxSize = Vector2.new(960, 540),
                    MinSize = Vector2.new(16, 9)
                }),
                src.createElement("UIListLayout", {
                    FillDirection = "Vertical",
                    Padding = UDim.new(0, 6)
                }),
                src.createElement(MatchEventList, {
                    AppId = "MatchEventList",
                    Size = UDim2.new(1, 0, 0, 40)
                }),
                src.createElement(TabListTeamCards, {
                    CardDimensions = v3
                })
            })
        })
    })
end

local v4 = src2.new(src)(v2)

return {
    TabList = src3.connect(function(_, p4) -- line: 47
        local t1 = {}

        for v5, v6 in p4 do
            t1[v5] = v6
        end

        return t1
    end)(v4)
}
