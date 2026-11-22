-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, DarkBackground, DeviceUtil, Empty = out.AutoCanvasScrollingFrame, out.DarkBackground, out.DeviceUtil, out.Empty
local IconButton, Padding, ScaleComponent, SlideIn = out.IconButton, out.Padding, out.ScaleComponent, out.SlideIn
local AudioManager = out.AudioManager
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "news", "news-types")
local News, NewsMeta = v2.News, v2.NewsMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local NewsReader = RuntimeLib.import(script, script.Parent, "news-reader").NewsReader
local Issue1Reader = RuntimeLib.import(script, script.Parent, "special", "issue-1-reader").Issue1Reader
local Issue2Reader = RuntimeLib.import(script, script.Parent, "special", "issue-2-reader").Issue2Reader

local function v3(p1, p2) -- line: 26
    -- upvalues: Flamework (copy), AutoCanvasScrollingFrame (copy), DarkBackground (copy), DeviceUtil (copy), Empty (copy), IconButton (copy), Padding (copy), ScaleComponent (copy), SlideIn (copy), AudioManager (copy), v1 (copy), src (copy), BedwarsImageId (copy), News (copy), NewsMeta (copy), GameSound (copy), NewsReader (copy), Issue1Reader (copy), Issue2Reader (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v4, v5 = useState(nil)
    local v6 = UDim2.fromOffset(1024, 760)

    useEffect(function() -- line: 31
        -- upvalues: p1 (copy), v5 (copy), AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.UI_OPEN_2)

        if p1.selectedNews then
            v5(p1.selectedNews)
        end
    end, {})

    local t1 = {
        DisplayOrder = 20,
        ResetOnSpawn = false,
        IgnoreGuiInset = DeviceUtil.isSmallScreen()
    }
    local t2 = {
        src.createElement(DarkBackground, {
            AppId = p1.AppId,
            ImageButtonProps = {
                ZIndex = 0
            },
            OnClick = function() -- OnClick | line: 48
                -- upvalues: AudioManager (copy), GameSound (copy)
                AudioManager:playAudio(GameSound.UI_CLOSE_2)

                return true
            end
        })
    }
    local v7 = #t2
    local v8

    if v4 == News.NEWSPAPER_ISSUE_1 then
        v8 = src.createElement(Issue1Reader, {
            SelectedNews = v4,
            SetSelectedNews = v5
        })
    elseif v4 == News.NEWSPAPER_ISSUE_2 then
        v8 = src.createElement(Issue2Reader, {
            SelectedNews = v4,
            SetSelectedNews = v5
        })
    else
        local v9

        if v4 then
            v9 = src.createElement(NewsReader, {
                SelectedNews = v4,
                SetSelectedNews = v5
            })
        else
            local v10 = v1.entries(NewsMeta)

            local function v11(p3) -- line: 77
                -- upvalues: v5 (copy), AudioManager (copy), src (copy), GameSound (copy)
                local v12 = p3[1]
                local v13 = p3[2]

                if v13.disabled then
                    return nil
                end

                return src.createFragment({
                    NewsCard = src.createElement("ImageButton", {
                        SizeConstraint = Enum.SizeConstraint.RelativeXX,
                        BackgroundTransparency = 1,
                        [src.Event.Activated] = function() -- line: 87
                            -- upvalues: v12 (copy), v5 (copy), AudioManager (copy), GameSound (copy)
                            v5(v12)
                            AudioManager:playAudio(GameSound.UI_CLICK_2)
                        end
                    }, {
                        src.createElement("UIListLayout", {
                            FillDirection = "Vertical",
                            SortOrder = "LayoutOrder",
                            Padding = UDim.new(0.04, 0)
                        }),
                        NewsCoverArt = src.createElement("ImageLabel", {
                            BorderSizePixel = 0,
                            LayoutOrder = 1,
                            Size = UDim2.fromScale(1, 0.75),
                            Image = v13.coverArt,
                            ScaleType = Enum.ScaleType.Crop,
                            BackgroundColor3 = Color3.fromRGB(77, 77, 77)
                        }, {
                            src.createElement("UICorner", {
                                CornerRadius = UDim.new(0.07, 0)
                            })
                        }),
                        NewsTitle = src.createElement("TextLabel", {
                            TextYAlignment = "Center",
                            TextXAlignment = "Left",
                            TextScaled = true,
                            Font = "GothamBold",
                            BackgroundTransparency = 1,
                            LayoutOrder = 2,
                            Size = UDim2.fromScale(1, 0.1),
                            Text = v13.title,
                            TextColor3 = Color3.fromRGB(255, 255, 255),
                            TextTruncate = Enum.TextTruncate.AtEnd
                        }),
                        NewsPages = src.createElement("TextLabel", {
                            TextYAlignment = "Center",
                            TextXAlignment = "Left",
                            TextScaled = true,
                            Font = "GothamBold",
                            TextTransparency = 0.3,
                            BackgroundTransparency = 1,
                            LayoutOrder = 3,
                            Size = UDim2.fromScale(1, 0.075),
                            Text = tostring(#v13.pageAssetIds) .. " Pages",
                            TextColor3 = Color3.fromRGB(255, 255, 255),
                            TextTruncate = Enum.TextTruncate.AtEnd
                        })
                    })
                })
            end

            local t7 = {}
            local n1 = 0

            for v15, v16 in v10 do
                local v17 = v11(v16, v15 - 1, v10)

                if v17 ~= nil then
                    n1 += 1
                    t7[n1] = v17
                end
            end

            local t8 = {
                ScrollingFrameProps = {
                    LayoutOrder = 2,
                    Size = UDim2.fromScale(1, 0.9)
                }
            }
            local t9 = {
                src.createElement("UIGridLayout", {
                    FillDirectionMaxCells = 4,
                    VerticalAlignment = "Top",
                    HorizontalAlignment = "Left",
                    CellSize = UDim2.fromScale(0.25, 0.33),
                    CellPadding = UDim2.new(0.05, 0, 0.05, 0)
                })
            }
            local v18 = #t9

            for v19, v20 in t7 do
                t9[v18 + v19] = v20
            end

            v9 = src.createFragment({
                NewsList = src.createElement(AutoCanvasScrollingFrame, t8, t9)
            })
        end

        local t10 = {
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Modal = true,
            Size = v6,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            BackgroundColor3 = Color3.fromHex("#333333")
        }
        local t11 = {
            src.createElement(ScaleComponent, {
                PowerRelationshipPastMaximum = 0.6,
                MaximumSize = Vector2.new(v6.X.Offset * 1.2, v6.Y.Offset * 1.2),
                ScreenPadding = Vector2.new(30, 30)
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 10)
            }),
            src.createElement(Padding, {
                Padding = UDim.new(0, 28)
            }),
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                VerticalAlignment = "Center",
                HorizontalAlignment = "Left",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0, 16)
            }),
            Header = src.createElement(Empty, {
                LayoutOrder = 1,
                Size = UDim2.new(1, 0, 0, 28)
            }, {
                NewsTitle = src.createElement("TextLabel", {
                    Text = "BedWars News",
                    TextYAlignment = "Center",
                    TextXAlignment = "Left",
                    TextScaled = true,
                    Font = "GothamBold",
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    Size = UDim2.fromScale(1, 1),
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    TextTruncate = Enum.TextTruncate.AtEnd
                }),
                src.createElement(IconButton, {
                    Size = UDim2.new(0, 28, 0, 28),
                    Image = BedwarsImageId.X,
                    Position = UDim2.fromScale(1, 0.5),
                    AnchorPoint = Vector2.new(1, 0.5),
                    OnClick = function() -- OnClick | line: 220
                        -- upvalues: p1 (copy), Flamework (copy), AudioManager (copy), GameSound (copy)
                        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p1.AppId)
                        AudioManager:playAudio(GameSound.UI_CLOSE_2)
                    end
                })
            })
        }

        t11[#t11 + 1] = v9
        v8 = src.createFragment({
            NewsAppContainer = src.createElement("ImageButton", t10, t11)
        })
    end

    local t14 = {}

    t14[#t14 + 1] = v8
    t2[v7 + 1] = src.createElement(SlideIn, {}, t14)

    return src.createFragment({
        NewsApp = src.createElement("ScreenGui", t1, t2)
    })
end

local v22 = src2.new(src)(v3)

return {
    NewsApp = src3.connect(function(_, p5) -- line: 244
        local t15 = {}

        for v23, v24 in p5 do
            t15[v23] = v24
        end

        return t15
    end)(v22)
}
