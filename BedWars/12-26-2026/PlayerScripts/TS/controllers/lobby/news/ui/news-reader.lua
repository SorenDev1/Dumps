-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, Empty, AudioManager = out.AutoCanvasScrollingFrame, out.Empty, out.AudioManager
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local NewsMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "news", "news-types").NewsMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound

local function v2(p1, p2) -- line: 13
    -- upvalues: AutoCanvasScrollingFrame (copy), Empty (copy), AudioManager (copy), v1 (copy), src (copy), BedwarsImageId (copy), NewsMeta (copy), GameSound (copy)
    local _ = p2.useState
    local v3 = NewsMeta[p1.SelectedNews]

    local function v4() -- line: 17
        -- upvalues: p1 (copy), AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.UI_CLICK_2)
        p1.SetSelectedNews(nil)
    end

    local t1 = {
        AutomaticSize = "Y",
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0)
    }
    local t2 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Top",
            HorizontalAlignment = "Left",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.05, 0)
        }),
        src.createElement(Empty, {
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.05)
        }, {
            Title = src.createElement("TextLabel", {
                Font = "GothamBold",
                TextScaled = true,
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(0.7, 1),
                Text = v3.title,
                TextColor3 = Color3.fromRGB(255, 255, 255)
            }),
            GoBackIcon = src.createElement("ImageButton", {
                Size = UDim2.fromScale(1, 1),
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.fromScale(0, 0.5),
                Image = BedwarsImageId.ARROW_LEFT,
                SizeConstraint = Enum.SizeConstraint.RelativeYY,
                ScaleType = Enum.ScaleType.Fit,
                ImageTransparency = 0.2,
                BackgroundTransparency = 1,
                [src.Event.Activated] = v4
            })
        })
    }
    local _ = #t2
    local v5 = v1.values(v3.pageAssetIds)

    local function v6(p3, p4) -- line: 63
        -- upvalues: src (copy)
        return src.createFragment({
            ["Page:" .. tostring(p4)] = src.createElement("ImageLabel", {
                AutomaticSize = "Y",
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 1, 0),
                SizeConstraint = Enum.SizeConstraint.RelativeXX,
                Image = p3,
                ScaleType = Enum.ScaleType.Fit
            })
        })
    end

    local v8 = table.create(#v5)

    for v9, v10 in v5 do
        v8[v9] = v6(v10, v9 - 1, v5)
    end

    local t3 = {
        ScrollingFrameProps = {
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 0.9)
        }
    }
    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 8)
        })
    }
    local v11 = #t4

    for v12, v13 in v8 do
        t4[v11 + v12] = v13
    end

    t2.PagesList = src.createElement(AutoCanvasScrollingFrame, t3, t4)

    return src.createFragment({
        NewsReader = src.createElement(Empty, t1, t2)
    })
end

return {
    NewsReader = src2.new(src)(v2)
}
