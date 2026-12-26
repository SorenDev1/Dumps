-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, ColorUtil, DeviceUtil, Empty = out.AutoCanvasScrollingFrame, out.ColorUtil, out.DeviceUtil, out.Empty
local Padding, StringUtil = out.Padding, out.StringUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local CustomMatchAppTab = RuntimeLib.import(script, script.Parent.Parent.Parent, "custom-match-tabs").CustomMatchAppTab
local CustomMatchesCodeInputs = RuntimeLib.import(script, script.Parent.Parent.Parent, "custom-matches-code-inputs").CustomMatchesCodeInputs
local VerticalListMapListing = RuntimeLib.import(script, script.Parent.Parent, "vertical-list-map-listing").VerticalListMapListing

local function v1(p1, p2) -- line: 19
    -- upvalues: RuntimeLib (copy), AutoCanvasScrollingFrame (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), Padding (copy), StringUtil (copy), KnitClient (copy), src (copy), QueueType (copy), BedwarsImageId (copy), Theme (copy), CustomMatchAppTab (copy), CustomMatchesCodeInputs (copy), VerticalListMapListing (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(nil)
    local v4, v5 = useState(nil)
    local _, v6 = useState(0)
    local v7, v8 = useState(false)

    useEffect(function() -- line: 26
        -- upvalues: p1 (copy), v3 (copy), v5 (copy), v6 (copy), v8 (copy), RuntimeLib (copy), DeviceUtil (copy), StringUtil (copy), KnitClient (copy), QueueType (copy), BedwarsImageId (copy)
        if DeviceUtil.isHoarceKat() then
            local t1 = {
                Title = "5v5 Castlegrounds! FFA. PRO’S ONLY",
                Creator = "Sprux",
                ThumbnailAssetId = BedwarsImageId.JUGGERNAUT_ARMOR_RENDER,
                Tags = {},
                Stat = {
                    Value = "16/200",
                    Icon = BedwarsImageId.USERS_SOLID
                },
                ExtraTextInfo = { " " },
                ActionButton = {
                    Icon = BedwarsImageId.ENTER_FILLED_ICON,
                    OnClick = RuntimeLib.async(function() -- line: 40
                        -- upvalues: v8 (copy), RuntimeLib (copy)
                        v8(true)
                        RuntimeLib.await(task.wait(5))
                        v8(false)

                        return RuntimeLib.Promise.new(function(p3) -- line: 44
                            return p3(true)
                        end)
                    end)
                }
            }
            local t2 = {}

            for v9, v10 in t1 do
                t2[v9] = v10
            end

            t2.Stat = {
                Value = StringUtil.formatNumberWithCommas(1434),
                Icon = BedwarsImageId.THUMBS_UP
            }
            t2.ActionButton = {
                Icon = BedwarsImageId.EDIT_FILLED_ICON,
                OnClick = RuntimeLib.async(function() -- line: 60
                    -- upvalues: v8 (copy), RuntimeLib (copy)
                    v8(true)
                    RuntimeLib.await(task.wait(5))
                    v8(false)

                    return RuntimeLib.Promise.new(function(p4) -- line: 64
                        return p4(true)
                    end)
                end)
            }
            v3({
                totalListings = 134,
                listings = {
                    t1,
                    t1,
                    t1,
                    t1,
                    t1,
                    t1,
                    t1,
                    t1,
                    t1,
                    t1
                }
            })
            v5({
                totalListings = 1364,
                listings = {
                    t2,
                    t2,
                    t2,
                    t2,
                    t2,
                    t2,
                    t2,
                    t2,
                    t2,
                    t2
                }
            })
        else
            KnitClient.Controllers.LiveGamesBrowserController:searchServers({
                skip = 0,
                limit = 8
            }):andThen(function(p5) -- line: 83
                -- upvalues: v3 (copy), v8 (copy), KnitClient (copy), BedwarsImageId (copy)
                if not p5 then
                    return nil
                end

                local documents = p5.documents

                local function v11(p6) -- line: 88
                    -- upvalues: v8 (copy), KnitClient (copy), BedwarsImageId (copy)
                    local thumbnailImage = p6.blobData.thumbnailImage

                    if thumbnailImage == nil then
                        thumbnailImage = ""
                    end

                    return {
                        ThumbnailAssetId = thumbnailImage,
                        Title = p6.blobData.mapTitle,
                        Creator = p6.blobData.creator,
                        ServerHealthState = p6.blobData.healthState,
                        ExtraTextInfo = { " " },
                        Tags = {},
                        Stat = {
                            Value = tostring(p6.players),
                            Icon = BedwarsImageId.USERS_SOLID
                        },
                        ActionButton = {
                            Icon = BedwarsImageId.ENTER_FILLED_ICON,
                            OnClick = function() -- OnClick | line: 107
                                -- upvalues: p6 (copy), v8 (copy), KnitClient (copy)
                                v8(true)

                                local v12 = KnitClient.Controllers.LiveGamesBrowserController:joinServer(p6.blobData.joinCode)

                                v12:andThen(function(_) -- line: 110
                                    -- upvalues: v8 (copy)
                                    v8(false)
                                end)

                                return v12
                            end
                        }
                    }
                end

                local v14 = table.create(#documents)

                for v15, v16 in documents do
                    v14[v15] = v11(v16, v15 - 1, documents)
                end

                v3({
                    totalListings = p5.sizeHint,
                    listings = v14
                })
            end)
            KnitClient.Controllers.CustomMapBrowserController:getFeaturedList():andThen(function(p8) -- line: 135
                -- upvalues: p1 (copy), v5 (copy), v8 (copy), StringUtil (copy), QueueType (copy), BedwarsImageId (copy)
                if not p8 then
                    return nil
                end

                local documents, sizeHint = p8.documents, p8.sizeHint

                local function v17(p9) -- line: 142
                    -- upvalues: p1 (copy), v8 (copy), StringUtil (copy), QueueType (copy), BedwarsImageId (copy)
                    local thumbnailImage = p9.metadata.thumbnailImage

                    if thumbnailImage == nil then
                        thumbnailImage = ""
                    end

                    return {
                        ThumbnailAssetId = thumbnailImage,
                        Title = p9.metadata.mapTitle,
                        Creator = p9.metadata.creator,
                        Tags = p9.metadata.tags,
                        Stat = {
                            Value = StringUtil.formatNumberWithCommas(p9.likes),
                            Icon = BedwarsImageId.THUMBS_UP
                        },
                        ActionButton = {
                            Icon = BedwarsImageId.EDIT_FILLED_ICON,
                            OnClick = function() -- OnClick | line: 159
                                -- upvalues: p9 (copy), p1 (copy), v8 (copy), QueueType (copy)
                                v8(true)

                                local v18 = p1.OnCreateMatch(QueueType.BEDWARS_TO4, p9.joinCode, {
                                    isPublishedMap = true,
                                    mapName = p9.metadata.mapTitle,
                                    mapThumbnail = p9.metadata.thumbnailImage
                                })

                                v18:andThen(function(_) -- line: 166
                                    -- upvalues: v8 (copy)
                                    v8(false)
                                end)

                                return v18
                            end
                        }
                    }
                end

                local v20 = table.create(#documents)

                for v21, v22 in documents do
                    v20[v21] = v17(v22, v21 - 1, documents)
                end

                v5({
                    totalListings = sizeHint,
                    listings = v20
                })
            end)
            KnitClient.Controllers.CustomMapBrowserController:getPublishedMapCount():andThen(function(p11) -- line: 190
                -- upvalues: v6 (copy)
                if p11 ~= nil then
                    v6(p11)
                end
            end)
        end
    end, {})

    local t8 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t9 = {
        src.createElement(CustomMatchesCodeInputs, {
            LayoutOrder = 1,
            OnJoinMatch = p1.OnJoinMatch,
            OnCreateMatch = function(...) -- OnCreateMatch | line: 204
                -- upvalues: KnitClient (copy)
                local t10 = { ... }

                return KnitClient.Controllers.LobbyCustomMatchesController:createMatch(unpack(t10))
            end,
            FrameProps = {
                BackgroundTransparency = 0.65,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(1, 0.18),
                AutomaticSize = Enum.AutomaticSize.None,
                BackgroundColor3 = ColorUtil.BLACK
            }
        })
    }
    local _ = #t9
    local t11 = {
        BackgroundTransparency = 0.65,
        BorderSizePixel = 0,
        LayoutOrder = 2,
        Position = UDim2.fromScale(0, 0.18),
        Size = UDim2.fromScale(1, 0.8025),
        BackgroundColor3 = ColorUtil.BLACK
    }
    local t12 = {
        src.createElement(Padding, {
            Padding = {
                Vertical = 18
            }
        })
    }
    local _ = #t12
    local t13 = {
        ScrollingFrameProps = {
            ScrollBarThickness = 0,
            ScrollBarImageTransparency = 1,
            Size = UDim2.fromScale(0.5, 1)
        }
    }
    local t14 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            Padding = UDim.new(0, 6)
        }),
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0.05, 0),
            PaddingRight = UDim.new(0.05, 0)
        })
    }
    local v23 = #t14
    local t15 = {
        Size = UDim2.new(1, 0, 0, 14)
    }
    local t16 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder"
        })
    }
    local v24 = #t16
    local t17 = {
        TextSize = 14,
        Size = UDim2.fromScale(0.5, 1)
    }
    local v25 = ColorUtil.richTextColor(Theme.textPrimary)
    local v26 = if v2 == nil then v2 else v2.totalListings

    t17.Text = "<font color=\"" .. v25 .. "\">" .. tostring(if v26 ~= 0 and v26 == v26 and v26 then StringUtil.formatNumberWithCommas(v2.totalListings) else 0) .. " LIVE SERVERS</font> you can join"
    t17.TextColor3 = ColorUtil.WHITE
    t17.RichText = true
    t17.FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
    t17.BackgroundTransparency = 1
    t17.TextXAlignment = "Left"
    t17.LayoutOrder = 1
    t16.Title = src.createElement("TextLabel", t17)
    t16[v24 + 1] = src.createElement("ImageButton", {
        Size = UDim2.fromScale(0.5, 1),
        BackgroundTransparency = 1,
        [src.Event.Activated] = function() -- line: 285
            -- upvalues: p1 (copy), CustomMatchAppTab (copy)
            p1.SetTab(CustomMatchAppTab.GAME_BROWSER)
        end,
        LayoutOrder = 2
    }, {
        ["VIEW MORE"] = src.createElement("TextLabel", {
            Size = UDim2.fromScale(1, 1),
            TextSize = 12,
            Text = "VIEW MORE",
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            BackgroundTransparency = 1,
            TextXAlignment = "Right",
            TextYAlignment = "Center",
            LayoutOrder = 1,
            [src.Event.MouseEnter] = function(p12) -- line: 300
                -- upvalues: Theme (copy)
                p12.TextColor3 = Theme.textPrimary
            end,
            [src.Event.MouseLeave] = function(p13) -- line: 303
                -- upvalues: ColorUtil (copy)
                p13.TextColor3 = ColorUtil.WHITE
            end
        })
    })
    t14.Header = src.createElement(Empty, t15, t16)

    if v2 ~= nil then
        local listings = v2.listings

        local function v29(p14) -- line: 312
            -- upvalues: v7 (copy), src (copy), VerticalListMapListing (copy)
            local t19 = {}

            for v30, v31 in p14 do
                t19[v30] = v31
            end

            t19.Disabled = v7
            t19.FrameProps = {
                Size = UDim2.new(1, 0, 0, 42)
            }

            return src.createElement(VerticalListMapListing, t19)
        end

        v2 = table.create(#listings)

        for v33, v34 in listings do
            v2[v33] = v29(v34, v33 - 1, listings)
        end
    end

    if v2 then
        for v35, v36 in v2 do
            t14[v23 + v35] = v36
        end
    end

    t12.GameBrowserList = src.createElement(AutoCanvasScrollingFrame, t13, t14)

    local t20 = {
        ScrollingFrameProps = {
            ScrollBarThickness = 0,
            ScrollBarImageTransparency = 1,
            Position = UDim2.fromScale(0.5, 0),
            Size = UDim2.fromScale(0.5, 1)
        }
    }
    local t21 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            Padding = UDim.new(0, 6)
        }),
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0.05, 0),
            PaddingRight = UDim.new(0.05, 0)
        })
    }
    local v37 = #t21
    local t22 = {
        Size = UDim2.new(1, 0, 0, 14)
    }
    local t23 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder"
        })
    }
    local v38 = #t23
    local t24 = {
        TextSize = 14,
        Size = UDim2.fromScale(0.5, 1)
    }
    local v39 = ColorUtil.richTextColor(Theme.textPrimary)
    local v40 = if v4 == nil then v4 else v4.totalListings

    t24.Text = "<font color=\"" .. v39 .. "\">" .. tostring(if v40 ~= 0 and v40 == v40 and v40 then StringUtil.formatNumberWithCommas(v4.totalListings) else 0) .. " PUBLISHED MAPS</font> from the community"
    t24.TextColor3 = ColorUtil.WHITE
    t24.RichText = true
    t24.FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
    t24.BackgroundTransparency = 1
    t24.TextXAlignment = "Left"
    t24.LayoutOrder = 1
    t23.Title = src.createElement("TextLabel", t24)
    t23[v38 + 1] = src.createElement("ImageButton", {
        Size = UDim2.fromScale(0.5, 1),
        BackgroundTransparency = 1,
        [src.Event.Activated] = function() -- line: 388
            -- upvalues: p1 (copy), CustomMatchAppTab (copy)
            p1.SetTab(CustomMatchAppTab.MAP_BROWSER)
        end,
        LayoutOrder = 2
    }, {
        ["VIEW MORE"] = src.createElement("TextLabel", {
            Size = UDim2.fromScale(1, 1),
            TextSize = 12,
            Text = "VIEW MORE",
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            BackgroundTransparency = 1,
            TextXAlignment = "Right",
            TextYAlignment = "Center",
            LayoutOrder = 1,
            [src.Event.MouseEnter] = function(p15) -- line: 403
                -- upvalues: Theme (copy)
                p15.TextColor3 = Theme.textPrimary
            end,
            [src.Event.MouseLeave] = function(p16) -- line: 406
                -- upvalues: ColorUtil (copy)
                p16.TextColor3 = ColorUtil.WHITE
            end
        })
    })
    t21.Header = src.createElement(Empty, t22, t23)

    if v4 ~= nil then
        local listings = v4.listings

        local function v43(p17) -- line: 415
            -- upvalues: v7 (copy), src (copy), VerticalListMapListing (copy)
            local t26 = {}

            for v44, v45 in p17 do
                t26[v44] = v45
            end

            t26.Disabled = v7
            t26.FrameProps = {
                Size = UDim2.new(1, 0, 0, 42)
            }

            return src.createElement(VerticalListMapListing, t26)
        end

        v4 = table.create(#listings)

        for v47, v48 in listings do
            v4[v47] = v43(v48, v47 - 1, listings)
        end
    end

    if v4 then
        for v49, v50 in v4 do
            t21[v37 + v49] = v50
        end
    end

    t12.MapBrowserList = src.createElement(AutoCanvasScrollingFrame, t20, t21)
    t9.ListingsContainer = src.createElement("Frame", t11, t12)

    return src.createElement(Empty, t8, t9)
end

return {
    CustomMatchesHomeTab = src2.new(src)(v1)
}
