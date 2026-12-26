-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, CircularSpinner, ColorUtil, DeviceUtil = out.AutoCanvasScrollingFrame, out.CircularSpinner, out.ColorUtil, out.DeviceUtil
local Empty, Padding = out.Empty, out.Padding
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ServerBrowserConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "map", "server-browser", "server-browser-constants").ServerBrowserConstants
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local ServerHealthState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "server-health", "server-health-state").ServerHealthState
local Pagination = RuntimeLib.import(script, script.Parent.Parent, "map-browser", "pagination", "pagination").Pagination
local LiveServerCard = RuntimeLib.import(script, script.Parent, "live-server-card").LiveServerCard
local ServerBrowserSearch = RuntimeLib.import(script, script.Parent, "server-browser-search").ServerBrowserSearch
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(_, p2) -- line: 19
    -- upvalues: AutoCanvasScrollingFrame (copy), CircularSpinner (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), Padding (copy), src (copy), ServerBrowserConstants (copy), MatchState (copy), ServerHealthState (copy), Pagination (copy), LiveServerCard (copy), ServerBrowserSearch (copy), images (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(false)
    local v4, v5 = useState(nil)
    local v6, v7 = useState(1)

    useEffect(function() -- line: 25
        -- upvalues: v5 (copy), DeviceUtil (copy), MatchState (copy), ServerHealthState (copy), images (copy)
        if DeviceUtil.isHoarceKat() then
            local t1 = {
                players = 699,
                blobData = {
                    joinCode = "1234567",
                    mapTitle = "5v5 Castlegrounds",
                    mapDescription = "In the Blox Fruits hide-and-seek map, players explore a lush tropical paradise, blending in as pirates.",
                    creator = "Sprux",
                    thumbnailImage = images.ui.maps.map_thumbnail_placeholder,
                    healthState = ServerHealthState.LAGGING,
                    matchState = MatchState.RUNNING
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
                    t1,
                    t1,
                    t1,
                    t1,
                    t1,
                    t1
                }
            })
        end
    end, {})

    local v8

    if v2 then
        v8 = src.createElement(Empty, {
            LayoutOrder = 3,
            ZIndex = 1,
            Size = UDim2.new(1, 0, 1, 0)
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
                Size = UDim2.new(1, 0, 1, 0)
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

            local function v11(p3, _) -- line: 94
                -- upvalues: src (copy), LiveServerCard (copy)
                return src.createElement(LiveServerCard, {
                    serverInfo = p3
                })
            end

            v10 = table.create(#documents)

            for v13, v14 in documents do
                local _ = v13 - 1

                v10[v13] = src.createElement(LiveServerCard, {
                    serverInfo = v14
                })
            end
        else
            v10 = v4
        end

        local t3 = {
            ScrollingFrameProps = {
                LayoutOrder = 3,
                ZIndex = 1,
                Size = UDim2.new(1, 0, 0.91, 0)
            }
        }
        local t4 = {
            src.createElement("UIGridLayout", {
                FillDirection = "Horizontal",
                HorizontalAlignment = "Left",
                VerticalAlignment = "Top",
                SortOrder = "LayoutOrder",
                CellPadding = UDim2.new(0, 14, 0, 8),
                CellSize = UDim2.new(0, 136, 0, 114)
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
            local v18 = (if v4 == nil then v4 else v4.sizeHint) / ServerBrowserConstants.GAMES_PER_PAGE

            t5.TotalPages = _math.ceil(v18)
            t5.FrameProps = {
                LayoutOrder = 5,
                Size = UDim2.fromScale(1, 0.07)
            }

            t5.OnPageChage = function(p5) -- line: 146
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
        src.createElement(ServerBrowserSearch, {
            Size = UDim2.fromScale(1, 0),
            SetLoading = v3,
            onSearchComplete = function(_, p7) -- onSearchComplete | line: 181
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
    ServerBrowser = src2.new(src)(v1)
}
