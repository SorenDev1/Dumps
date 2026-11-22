-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, CodesUtil, ColorUtil, CornerFiller = out.AutoSizedText, out.CodesUtil, out.ColorUtil, out.CornerFiller
local Empty, IconButton, TooltipContainer, UILayers = out.Empty, out.IconButton, out.TooltipContainer, out.UILayers
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local getEmoteAsset = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "emote", "emote-assets").getEmoteAsset
local QueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").QueueMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local MapPublishForm = RuntimeLib.import(script, script.Parent, "map-publish-form").MapPublishForm
local MapSettingsModal = RuntimeLib.import(script, script.Parent, "map-settings-modal").MapSettingsModal

local function v1(p1, p2) -- line: 25
    -- upvalues: Flamework (copy), AutoSizedText (copy), CodesUtil (copy), ColorUtil (copy), CornerFiller (copy), Empty (copy), IconButton (copy), TooltipContainer (copy), UILayers (copy), KnitClient (copy), src (copy), BedwarsAppIds (copy), getEmoteAsset (copy), QueueMeta (copy), BedwarsImageId (copy), EmoteType (copy), Theme (copy), PlaceUtil (copy), MapPublishForm (copy), MapSettingsModal (copy)
    local v2, v3 = p2.useState(false)

    os.date("%x %I:%M %p", p1.MapSave.lastUpdated)

    local v4 = PlaceUtil.isGameServer()

    local function v5() -- line: 30
        -- upvalues: p1 (copy), Flamework (copy), ColorUtil (copy), UILayers (copy), KnitClient (copy), BedwarsAppIds (copy), Theme (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CONFIRMATION_MODAL, {
            Title = "Delete Map Save?",
            Body = "Are you sure you want to delete the map <font color=\"" .. ColorUtil.richTextColor(Theme.mcAqua) .. "\"><b>" .. p1.MapSave.name .. "</b></font>? You can't undo this action!",
            PrimaryBtnProps = {
                Text = "Delete",
                BackgroundColor3 = Theme.backgroundError
            },
            SecondaryBtnProps = {
                Text = "Cancel"
            },
            OnPrimaryBtnClick = function() -- OnPrimaryBtnClick | line: 41
                -- upvalues: p1 (copy), KnitClient (copy)
                KnitClient.Controllers.CustomMatchController:deleteMapSave(p1.MapSave.code)
            end,
            OnSecondaryBtnClick = function() -- OnSecondaryBtnClick | line: 44
                -- upvalues: Flamework (copy), UILayers (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.OVERLAY)
            end
        })
    end

    local function v6() -- line: 49
        -- upvalues: p1 (copy), Flamework (copy), UILayers (copy), MapSettingsModal (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
            appId = "MapSettingsModal",
            app = MapSettingsModal
        }, {
            MapSaveDisplayInfo = p1.MapSave
        }, UILayers.OVERLAY)
    end

    local function v7() -- line: 57
        -- upvalues: p1 (copy), v3 (copy), Flamework (copy), ColorUtil (copy), UILayers (copy), KnitClient (copy), BedwarsAppIds (copy), Theme (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CONFIRMATION_MODAL, {
            Title = "Overwrite Map Save?",
            Body = "Are you sure you want to ovewrite the map save <font color=\"" .. ColorUtil.richTextColor(Theme.mcAqua) .. "\"><b>" .. p1.MapSave.name .. "</b></font> with the current map?\n<font color=\"" .. ColorUtil.richTextColor(Theme.mcRed) .. "\" transparency=\"0\"><b>You can't undo this action!</b></font>",
            PrimaryBtnProps = {
                Text = "Overwrite",
                BackgroundColor3 = Theme.backgroundTertiary
            },
            SecondaryBtnProps = {
                Text = "Cancel"
            },
            OnPrimaryBtnClick = function() -- OnPrimaryBtnClick | line: 68
                -- upvalues: p1 (copy), v3 (copy), KnitClient (copy)
                v3(true)
                KnitClient.Controllers.CustomMatchController:saveMap(p1.MapSave.code):andThen(function(_) -- line: 71
                    -- upvalues: v3 (copy)
                    v3(false)
                end)
            end,
            OnSecondaryBtnClick = function() -- OnSecondaryBtnClick | line: 76
                -- upvalues: Flamework (copy), UILayers (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.OVERLAY)
            end
        })
    end

    local t1 = {
        Size = UDim2.fromScale(0.3, 1),
        LayoutOrder = p1.MapSave.dateCreated
    }
    local ContainerProps = p1.ContainerProps

    if ContainerProps then
        for v8, v9 in ContainerProps do
            t1[v8] = v9
        end
    end

    local t2 = {}
    local v10 = #t2
    local v11 = v4 and src.createElement("UIListLayout", {
        FillDirection = "Vertical",
        Padding = UDim.new(0.035, 0)
    })

    if v11 then
        t2[v10 + 1] = v11
    end

    local v12 = #t2
    local t3 = {
        Size = UDim2.fromScale(1, v4 and 0.85 or 1),
        BackgroundColor3 = Theme.backgroundTertiary,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        [src.Event.Activated] = function(_) -- line: 106
            -- upvalues: p1 (copy)
            local OnClick = p1.OnClick

            if OnClick ~= nil then
                OnClick()
            end
        end,
        [src.Event.MouseEnter] = function(p5) -- line: 112
            -- upvalues: p1 (copy)
            local OnHover = p1.OnHover

            if OnHover ~= nil then
                OnHover(p5)
            end
        end,
        [src.Event.MouseLeave] = function(p6) -- line: 118
            -- upvalues: p1 (copy)
            local OnHoverOut = p1.OnHoverOut

            if OnHoverOut ~= nil then
                OnHoverOut(p6)
            end
        end
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v13, v14 in FrameProps do
            t3[v13] = v14
        end
    end

    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            Padding = UDim.new(0, 0)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 10)
        })
    }
    local v15 = #t4
    local t5 = {
        Size = UDim2.fromScale(1, 0.45)
    }
    local t6 = {}
    local _ = #t6
    local t7 = {
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.fromScale(0.5, 1),
        Size = UDim2.fromScale(1, 0.7)
    }
    local image = p1.MapSave.image

    t7.Image = if image == "" or not image then getEmoteAsset(EmoteType.DUCK_CELEBRATION) else "rbxassetid://" .. p1.MapSave.image
    t7.ImageTransparency = 0.1
    t7.ScaleType = "Crop"
    t7.BackgroundTransparency = 1
    t6.ThumbnailImage = src.createElement("ImageLabel", t7)
    t6.TopButtonsList = src.createElement(Empty, {
        Size = UDim2.fromScale(1, 0.2),
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(1, 0.05)
    }, {
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0.075, 0),
            PaddingRight = UDim.new(0.075, 0),
            PaddingTop = UDim.new(0.05, 0)
        }),
        PublishedPill = src.createElement("Frame", {
            BackgroundTransparency = 0.4,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(0.5, 0.8),
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromScale(0, 0.5),
            BackgroundColor3 = if p1.MapSave.published then Color3.fromRGB(99, 227, 255) else Color3.fromRGB(255, 127, 99)
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.5, 0)
            }),
            src.createElement("TextLabel", {
                TextScaled = true,
                Font = "GothamBold",
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0.8, 0.6),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Text = p1.MapSave.published and "PUBLISHED" or "PRIVATE",
                TextColor3 = ColorUtil.WHITE
            })
        }),
        TopActionButtons = src.createElement(Empty, {
            Size = UDim2.fromScale(0.5, 1),
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.fromScale(1, 0.5)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                HorizontalAlignment = "Right",
                VerticalAlignment = "Center",
                Padding = UDim.new(0.05, 0)
            }),
            src.createElement(IconButton, {
                BackgroundTransparency = 1,
                Tooltip = "Edit Map Save",
                Size = UDim2.fromScale(0.25, 1),
                Image = BedwarsImageId.GEAR_OULTINE_ICON,
                OnClick = function() -- OnClick | line: 204
                    -- upvalues: v6 (copy)
                    v6()
                end,
                IconProps = {
                    ScaleType = "Fit",
                    Size = UDim2.fromScale(0.8, 0.8)
                }
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            }),
            src.createElement(IconButton, {
                BackgroundTransparency = 1,
                Tooltip = "Delete Map Save",
                Size = UDim2.fromScale(0.25, 1),
                Image = BedwarsImageId.TRASH_SOLID,
                OnClick = function() -- OnClick | line: 221
                    -- upvalues: v5 (copy)
                    v5()
                end,
                IconProps = {
                    ScaleType = "Fit",
                    Size = UDim2.fromScale(0.8, 0.8),
                    ImageColor3 = Theme.mcRed
                }
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            })
        })
    })
    t4.HeroBanner = src.createElement(Empty, t5, t6)
    t4.MapDisplayInfo = src.createElement(Empty, {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0.55)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Left",
            SortOrder = "LayoutOrder"
        }),
        TopSection = src.createElement("Frame", {
            BorderSizePixel = 0,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.45),
            BackgroundColor3 = ColorUtil.hexColor(8554484)
        }, {
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0.15, 0),
                PaddingBottom = UDim.new(0.15, 0),
                PaddingLeft = UDim.new(0.075, 0),
                PaddingRight = UDim.new(0.075, 0)
            }),
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                VerticalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0.1, 0)
            }),
            src.createElement("TextLabel", {
                RichText = true,
                TextScaled = true,
                TextXAlignment = "Left",
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 0.5),
                Text = "<b>" .. p1.MapSave.name .. "</b>",
                TextColor3 = ColorUtil.WHITE
            }),
            src.createElement("TextLabel", {
                RichText = true,
                TextScaled = true,
                TextTransparency = 0.3,
                TextXAlignment = "Left",
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Size = UDim2.fromScale(1, 0.3),
                Text = QueueMeta[p1.MapSave.queueType].title,
                TextColor3 = ColorUtil.WHITE
            })
        }),
        BottomSection = src.createElement("Frame", {
            BorderSizePixel = 0,
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 0.55),
            BackgroundColor3 = ColorUtil.hexColor(7764697)
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 10)
            }),
            src.createElement(CornerFiller, {
                TopLeft = true,
                TopRight = true
            }),
            src.createElement(Empty, {
                Size = UDim2.fromScale(0.8, 1)
            }, {
                src.createElement("UIPadding", {
                    PaddingTop = UDim.new(0.15, 0),
                    PaddingBottom = UDim.new(0.15, 0),
                    PaddingLeft = UDim.new(0.075, 0),
                    PaddingRight = UDim.new(0.075, 0)
                }),
                src.createElement("UIListLayout", {
                    FillDirection = "Vertical",
                    HorizontalAlignment = "Center",
                    VerticalAlignment = "Center",
                    SortOrder = "LayoutOrder",
                    Padding = UDim.new(0.1, 0)
                }),
                src.createElement("Frame", {
                    BackgroundTransparency = 0.4,
                    BorderSizePixel = 0,
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(1, 0.7),
                    BackgroundColor3 = ColorUtil.hexColor(6185658)
                }, {
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(0.5, 0)
                    }),
                    MapCode = src.createElement("TextBox", {
                        TextScaled = true,
                        TextXAlignment = "Center",
                        BackgroundTransparency = 1,
                        ClearTextOnFocus = false,
                        TextEditable = false,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.fromScale(0.5, 0.5),
                        Size = UDim2.fromScale(0.8, 0.7),
                        Text = CodesUtil.displayCode(p1.MapSave.code, "-", 4),
                        Font = Enum.Font.GothamBold,
                        TextColor3 = Theme.textPrimary
                    })
                }),
                src.createElement("TextLabel", {
                    Text = "MAP CODE",
                    TextScaled = true,
                    TextTransparency = 0.3,
                    TextXAlignment = "Center",
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    Size = UDim2.fromScale(1, 0.2),
                    TextColor3 = ColorUtil.WHITE,
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
                })
            }),
            src.createElement(Empty, {
                Size = UDim2.fromScale(0.15, 0.49),
                Position = UDim2.fromScale(0.925, 0.15),
                AnchorPoint = Vector2.new(1, 0)
            }, {
                src.createElement("ImageButton", {
                    Position = UDim2.fromScale(1, 0.5),
                    AnchorPoint = Vector2.new(1, 0.5),
                    Size = UDim2.fromScale(1, 0.7),
                    Image = "",
                    BackgroundColor3 = Theme.backgroundSuccess,
                    BackgroundTransparency = 0,
                    BorderSizePixel = 0,
                    ScaleType = Enum.ScaleType.Fit,
                    [src.Event.Activated] = function() -- line: 366
                        -- upvalues: p1 (copy), Flamework (copy), UILayers (copy), MapPublishForm (copy)
                        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
                            appId = "PublishMapModal",
                            app = MapPublishForm
                        }, {
                            MapSaveDisplayInfo = p1.MapSave
                        }, UILayers.OVERLAY)
                    end
                }, {
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(0, 6)
                    }),
                    src.createElement(TooltipContainer, {}, {
                        src.createElement(AutoSizedText, {
                            Text = "Publish Map",
                            TextSize = 16,
                            Font = Enum.Font.SourceSansBold,
                            Limits = Vector2.new(300, 60)
                        })
                    }),
                    src.createElement("ImageLabel", {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Position = UDim2.fromScale(0.5, 0.5),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Size = UDim2.fromScale(0.5, 0.5),
                        Image = BedwarsImageId.UPLOAD_ICON_SOLID
                    }, {
                        src.createElement("UIAspectRatioConstraint", {
                            AspectRatio = 1
                        })
                    })
                })
            })
        })
    })

    local v24 = p1[src.Children]

    if v24 then
        for v25, v26 in v24 do
            if type(v25) == "number" then
                t4[v15 + v25] = v26
            else
                t4[v25] = v26
            end
        end
    end

    t2.MapSaveCard = src.createElement("ImageButton", t3, t4)
    v4 = v4 and src.createFragment({
        ResaveMapButton = src.createElement("TextButton", {
            Size = UDim2.fromScale(1, 0.115),
            Text = v2 and "UPDATING..." or "UPDATE MAP",
            BackgroundColor3 = ColorUtil.hexColor(6185658),
            TextColor3 = Theme.textPrimary,
            TextScaled = true,
            Font = "GothamBold",
            LayoutOrder = 2,
            [src.Event.Activated] = v7
        }, {
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0.15, 0),
                PaddingBottom = UDim.new(0.15, 0),
                PaddingLeft = UDim.new(0.075, 0),
                PaddingRight = UDim.new(0.075, 0)
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 6)
            })
        })
    })

    if v4 then
        t2[v12 + 1] = v4
    end

    return src.createFragment({
        ["MapSaveCard_" .. tostring(p1.MapSave.dateCreated)] = src.createElement(Empty, t1, t2)
    })
end

return {
    MapSaveCard = src2.new(src)(v1)
}
