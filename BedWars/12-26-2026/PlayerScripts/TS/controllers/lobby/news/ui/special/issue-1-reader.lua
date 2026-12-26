-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Empty, AudioManager = out.Empty, out.AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local NewsMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "news", "news-types").NewsMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1, p2) -- line: 14
    -- upvalues: Empty (copy), AudioManager (copy), Maid (copy), src (copy), TweenService (copy), BedwarsImageId (copy), NewsMeta (copy), GameSound (copy), images (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2 = NewsMeta[p1.SelectedNews]
    local v3, v4 = useState(0)
    local v5 = src.createRef()

    useEffect(function() -- line: 21
        -- upvalues: v5 (copy), Maid (copy), TweenService (copy)
        local v6 = v5:getValue()

        if not v6 then
            return nil
        end

        local v7 = Maid.new()
        local v8 = TweenService:Create(v6, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Rotation = -5,
            Size = UDim2.fromScale(1.05, 1.5)
        })
        local v9 = TweenService:Create(v6, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Rotation = 0,
            Size = UDim2.fromScale(1, 1)
        })

        v7:GiveTask(v6.MouseEnter:Connect(function() -- line: 35
            -- upvalues: v8 (copy)
            v8:Play()
        end))
        v7:GiveTask(v6.MouseLeave:Connect(function() -- line: 38
            -- upvalues: v9 (copy)
            v9:Play()
        end))

        return function() -- line: 41
            -- upvalues: v7 (copy)
            v7:DoCleaning()
        end
    end, { v3 })

    local function v10() -- line: 45
        -- upvalues: p1 (copy), AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.UI_CLICK_2)
        p1.SetSelectedNews(nil)
    end

    local function v11() -- line: 49
        -- upvalues: v3 (copy), v4 (copy)
        v4((v3 + 1) % 2)
    end

    local t1 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 1)
    }
    local t2 = {}
    local v12 = #t2
    local t3 = {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Image = v2.pageAssetIds[v3 + 1],
        Size = UDim2.fromScale(1, 1),
        ScaleType = Enum.ScaleType.Fit,
        BackgroundTransparency = 1,
        [src.Event.MouseButton1Click] = v11
    }
    local t4 = {}
    local v13 = #t4
    local v14 = v3 == 1 and src.createElement("ImageLabel", {
        Image = images.news.reader.issue_reader_background,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        [src.Ref] = v5
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1.2828752642706132
        })
    })

    if v14 then
        t4[v13 + 1] = v14
    end

    local v15 = #t4

    t4[v15 + 1] = src.createElement("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0.05),
        Position = UDim2.fromScale(0, 0.03)
    }, {
        GoBackIcon = src.createElement("ImageButton", {
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromScale(0.05, 0.5),
            Image = BedwarsImageId.HOME,
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
            ScaleType = Enum.ScaleType.Fit,
            ImageTransparency = 0.2,
            BackgroundTransparency = 1,
            [src.Event.Activated] = v10
        })
    })
    t4.NextPageIcon = src.createElement("ImageButton", {
        Size = UDim2.fromScale(0.05, 0.1),
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.fromScale(1, 0.5),
        Image = BedwarsImageId.TRIANGLE_ARROW_RIGHT,
        ScaleType = Enum.ScaleType.Fit,
        ImageTransparency = 0.2,
        BackgroundTransparency = 1,
        [src.Event.Activated] = v11
    })
    t4[v15 + 2] = src.createElement("UIAspectRatioConstraint", {
        AspectRatio = 1.2828752642706132
    })
    t2[v12 + 1] = src.createElement("ImageButton", t3, t4)

    return src.createFragment({
        NewsReader = src.createElement(Empty, t1, t2)
    })
end

return {
    Issue1Reader = src2.new(src)(v1)
}
