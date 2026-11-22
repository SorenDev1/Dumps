-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, CircularSpinner, ColorUtil, DeviceUtil = out.AutoCanvasScrollingFrame, out.CircularSpinner, out.ColorUtil, out.DeviceUtil
local Empty, Padding = out.Empty, out.Padding
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local MapBrowser = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "map", "map-browser", "map-browser-constants").MapBrowser
local CustomMapsBrowserSearch = RuntimeLib.import(script, script.Parent, "custom-maps-browser-search").CustomMapsBrowserSearch
local Pagination = RuntimeLib.import(script, script.Parent, "pagination", "pagination").Pagination
local PublishedMapCard = RuntimeLib.import(script, script.Parent, "published-map-card").PublishedMapCard
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(_, p2) -- line: 18
    -- upvalues: AutoCanvasScrollingFrame (copy), CircularSpinner (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), Padding (copy), KnitClient (copy), src (copy), MapBrowser (copy), CustomMapsBrowserSearch (copy), Pagination (copy), PublishedMapCard (copy), images (copy)
    local useState, useEffect, _ = p2.useState, p2.useEffect, p2.useBinding
    local v2, v3 = useState(false)
    local v4, v5 = useState(nil)
    local v6, v7 = useState(1)

    useEffect(function() -- line: 25
        -- upvalues: v5 (copy), DeviceUtil (copy), KnitClient (copy), images (copy)
        if DeviceUtil.isHoarceKat() then
            local t1 = {
                mapEntityId = "",
                mapId = "",
                joinCode = "D9S3BG95LPZ0",
                likes = 43,
                dislikes = 6,
                hidden = false,
                joins = 3,
                featured = true,
                metadata = {
                    mapTitle = "5v5 Castlegrounds",
                    mapDescription = "In the Blox Fruits hide-and-seek map, players explore a lush tropical paradise, blending in as pirates.",
                    creator = "Sprux",
                    tags = { "bedwars", "pvp" },
                    thumbnailImage = images.ui.maps.map_thumbnail_placeholder
                }
            }

            v5({
                sizeHint = 1,
                documents = {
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
        else
            KnitClient.Controllers.CustomMapBrowserController:getExistingLocalRatings()
        end
    end, {})

    local v8

    if v2 then
        v8 = src.createElement(Empty, {
            LayoutOrder = 3,
            ZIndex = 1,
            Size = UDim2.new(1, 0, 0.88, 0)
        }, {
            src.createElement(CircularSpinner, {
                LayoutOrder = 2,
                Size = UDim2.fromScale(0.15, 0.15),
                Position = UDim2.new(0.5, 0, 0.375, 0),
                AnchorPoint = Vector2.new(0.5, 0.5)
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            })
        })
    elseif if v4 == nil then v4 else #v4.documents == 0 then
        v8 = src.createFragment({
            NoResultsFoundContainer = src.createElement(Empty, {
                LayoutOrder = 3,
                ZIndex = 1,
                Size = UDim2.new(1, 0, 0.88, 0)
            }, {
                src.createElement("TextLabel", {
                    Text = "No results found",
                    TextScaled = true,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(0.75, 0.1),
                    Position = UDim2.new(0.5, 0, 0.375, 0),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    TextColor3 = ColorUtil.WHITE,
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
                })
            })
        })
    else
        local t2 = {}
        local v9 = #t2
        local v10

        if v4 ~= nil then
            local documents = v4.documents

            local function v11(p3, p4) -- line: 102
                -- upvalues: src (copy), PublishedMapCard (copy)
                return src.createElement(PublishedMapCard, {
                    LayoutOrder = p4,
                    AppId = p3.mapId,
                    Map = p3
                })
            end

            v10 = table.create(#documents)

            for v12, v13 in documents do
                local v14 = v12 - 1

                v10[v12] = src.createElement(PublishedMapCard, {
                    LayoutOrder = v14,
                    AppId = v13.mapId,
                    Map = v13
                })
            end
        else
            v10 = v4
        end

        local t3 = {
            ScrollingFrameProps = {
                LayoutOrder = 3,
                ZIndex = 1,
                Size = UDim2.new(1, 0, 0.7525, 0)
            }
        }
        local t4 = {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                HorizontalAlignment = "Left",
                VerticalAlignment = "Top",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0, 6)
            })
        }
        local v15 = #t4

        if v10 then
            for v16, v17 in v10 do
                t4[v15 + v16] = v17
            end
        end

        t2[v9 + 1] = src.createElement(AutoCanvasScrollingFrame, t3, t4)

        if v4 then
            local t5 = {
                Page = v6
            }
            local _math = math
            local v18 = (if v4 == nil then v4 else v4.sizeHint) / MapBrowser.MAPS_PER_PAGE

            t5.TotalPages = _math.ceil(v18)
            t5.FrameProps = {
                LayoutOrder = 5,
                Size = UDim2.fromScale(1, 0.07)
            }

            t5.OnPageChage = function(p5) -- line: 155
                -- upvalues: v7 (copy)
                v7(p5)
            end

            v4 = src.createElement(Pagination, t5)
        end

        if v4 then
            t2[v9 + 2] = v4
        end

        v8 = src.createFragment(t2)
    end

    local t6 = {
        LayoutOrder = 4,
        BackgroundTransparency = 0.65,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = ColorUtil.BLACK
    }
    local t8 = {
        src.createElement(Padding, {
            Padding = {
                Horizontal = 18,
                Vertical = 18
            }
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Top",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 10)
        }),
        src.createElement(CustomMapsBrowserSearch, {
            Size = UDim2.fromScale(1, 0.13),
            SetLoading = v3,
            onSearchComplete = function(_, p7) -- onSearchComplete | line: 190
                -- upvalues: v5 (copy)
                v5(p7)
            end,
            Page = v6
        })
    }

    t8[#t8 + 1] = v8

    return src.createFragment({
        CustomMapsBrowser = src.createElement("Frame", t6, t8)
    })
end

return {
    CustomMapsBrowser = src2.new(src)(v1)
}
