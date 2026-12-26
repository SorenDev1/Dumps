-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ServerHealthIcon = RuntimeLib.import(script, script.Parent, "server-health-icon").ServerHealthIcon

local function v1(p1, p2) -- line: 12
    -- upvalues: ColorUtil (copy), Empty (copy), KnitClient (copy), src (copy), images (copy), BedwarsImageId (copy), ServerHealthIcon (copy)
    local _ = p2.useState
    local thumbnailImage = p1.serverInfo.blobData.thumbnailImage
    local v2 = if thumbnailImage == "" or not thumbnailImage then images.ui.common.placeholders.no_image else "rbxassetid://" .. string.gsub(p1.serverInfo.blobData.thumbnailImage, "rbxassetid://", "")
    local t1 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t2 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.03, 0)
        }),
        Thumbnail = src.createElement("ImageButton", {
            Size = UDim2.fromScale(1, 0.72),
            Image = v2,
            ScaleType = "Crop",
            AutoButtonColor = false,
            BackgroundTransparency = 0.3,
            BackgroundColor3 = ColorUtil.BLACK,
            LayoutOrder = 1,
            ImageTransparency = 0.1,
            [src.Event.Activated] = function() -- line: 37
                -- upvalues: p1 (copy), KnitClient (copy)
                KnitClient.Controllers.LiveGamesBrowserController:joinServer(p1.serverInfo.blobData.joinCode)
            end,
            [src.Event.MouseEnter] = function(p3) -- line: 40
                p3.ImageTransparency = 0
            end,
            [src.Event.MouseLeave] = function(p4) -- line: 43
                p4.ImageTransparency = 0.1
            end
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 6)
            }),
            StatisticPill = src.createElement("Frame", {
                AutomaticSize = "X",
                BackgroundTransparency = 0.3,
                AnchorPoint = Vector2.new(0, 1),
                Position = UDim2.fromScale(0.02, 0.95),
                Size = UDim2.fromScale(0.35, 0.2),
                BackgroundColor3 = ColorUtil.BLACK
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 6)
                }),
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 2.3333333333333335
                }),
                src.createElement("UIPadding", {
                    PaddingLeft = UDim.new(0, 6),
                    PaddingRight = UDim.new(0, 6)
                }),
                src.createElement("UIListLayout", {
                    FillDirection = "Horizontal",
                    VerticalAlignment = "Center",
                    HorizontalAlignment = "Center",
                    Padding = UDim.new(0, 2)
                }),
                src.createElement("ImageLabel", {
                    SizeConstraint = "RelativeYY",
                    ScaleType = "Fit",
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 0.525),
                    Image = BedwarsImageId.USERS_SOLID
                }),
                PlayerCount = src.createElement("TextLabel", {
                    AutomaticSize = "X",
                    TextXAlignment = "Center",
                    TextYAlignment = "Center",
                    TextScaled = true,
                    TextWrapped = true,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(0, 0.7),
                    Text = tostring(p1.serverInfo.players),
                    TextColor3 = ColorUtil.WHITE,
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
                })
            })
        })
    }
    local _ = #t2
    local t8 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.25)
    }
    local t9 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Left",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.03, 0)
        }),
        ServerTitle = src.createElement("TextLabel", {
            TextXAlignment = "Left",
            TextYAlignment = "Center",
            TextScaled = true,
            TextWrapped = true,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.55),
            Text = p1.serverInfo.blobData.mapTitle,
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        })
    }
    local _ = #t9
    local t10 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.42),
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(1, 0)
    }
    local t11 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder"
        }),
        HostName = src.createElement("TextLabel", {
            AutomaticSize = "X",
            TextXAlignment = "Left",
            TextYAlignment = "Center",
            TextScaled = true,
            TextTransparency = 0.3,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(0, 1),
            Text = p1.serverInfo.blobData.creator,
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular)
        }),
        MatchState = src.createElement("TextLabel", {
            AutomaticSize = "X",
            Text = " ",
            TextXAlignment = "Left",
            TextYAlignment = "Center",
            TextScaled = true,
            TextTransparency = 0.3,
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.fromScale(0, 1),
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular)
        })
    }
    local v3 = #t11
    local v4 = p1.serverInfo.blobData.healthState ~= nil and src.createElement(ServerHealthIcon, {
        layoutOrder = 3,
        serverHealthState = p1.serverInfo.blobData.healthState
    })

    if v4 then
        t11[v3 + 1] = v4
    end

    t9.ServerInfo = src.createElement(Empty, t10, t11)
    t2.InfoContainer = src.createElement(Empty, t8, t9)

    return src.createFragment({
        LiveServerCard = src.createElement(Empty, t1, t2)
    })
end

return {
    LiveServerCard = src2.new(src)(v1)
}
