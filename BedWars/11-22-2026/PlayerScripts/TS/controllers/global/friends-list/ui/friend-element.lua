-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, BedWarsPlaces, ColorUtil, Empty = out.AutoSizedText, out.BedWarsPlaces, out.ColorUtil, out.Empty
local Padding, PlaceId, PlayerRender = out.Padding, out.PlaceId, out.PlayerRender
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local ServerType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "lobby", "out").ServerType
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local t1 = {
    BedWarsPlaces.GAME,
    BedWarsPlaces.GAME_MEGA,
    BedWarsPlaces.GAME_MICRO
}

local function v1(p1, p2) -- line: 19
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), Empty (copy), Padding (copy), PlaceId (copy), PlayerRender (copy), KnitClient (copy), ServerType (copy), src (copy), Players (copy), default (copy), t1 (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(nil)
    local Friend = p1.Friend
    local v4 = Players:GetPlayerByUserId(p1.Friend.info.VisitorId) ~= nil
    local v5 = p1.Friend.placeId == PlaceId.LOBBY or p1.Friend.placeId == PlaceId.AFK
    local placeId = p1.Friend.placeId
    local v6 = table.find(t1, placeId) ~= nil

    useEffect(function() -- line: 39
        -- upvalues: p1 (copy), v3 (copy), KnitClient (copy), ServerType (copy)
        KnitClient.Controllers.BedwarsPlayerLocationController:getPlayerLocation(p1.Friend.info.VisitorId):andThen(function(p3) -- line: 41
            -- upvalues: v3 (copy), ServerType (copy)
            if not p3 then
                v3(nil)

                return nil
            end

            local v7 = if p3.inCustomMatch or p3.serverType == ServerType.STANDARD_SERVER then "JOIN"
                elseif p3.inCustomMatch then ""
                elseif p3.serverType == ServerType.RESERVED_SERVER then "SPECTATE"
                else ""

            v3({
                title = p3.title,
                subtitle = p3.subtitle,
                buttonText = v7
            })
        end):catch(function() -- line: 58
            -- upvalues: v3 (copy)
            return v3(nil)
        end)
    end, {})

    local t2 = {
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Size = UDim2.new(1, 0, 0, 70),
        BackgroundColor3 = Color3.fromRGB(247, 247, 247)
    }
    local t3 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 8)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }),
        src.createElement(Padding, {
            Padding = UDim.new(0, 8)
        }),
        src.createElement(PlayerRender, {
            SizeConstraint = "RelativeYY",
            BackgroundTransparency = 0.3,
            LayoutOrder = 1,
            PlayerUserId = p1.Friend.info.VisitorId,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Color3.fromRGB(33, 33, 33)
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 6)
            })
        })
    }
    local v8 = #t3
    local t4 = {
        LayoutOrder = 2,
        Size = UDim2.new(0.8, -76, 1, 0)
    }
    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Center",
            Padding = UDim.new(0, 2)
        }),
        src.createElement(Empty, {
            Size = UDim2.new(1, 0, 0, 36)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                VerticalAlignment = "Center",
                Padding = UDim.new(0, 0)
            }),
            src.createElement(AutoSizedText, {
                TextSize = 20,
                Text = Friend.info.DisplayName,
                TextColor3 = Color3.fromRGB(34, 34, 34),
                Font = Enum.Font.SourceSans
            }),
            src.createElement(AutoSizedText, {
                TextSize = 14,
                TextTransparency = 0.4,
                Text = "@" .. Friend.info.UserName,
                TextColor3 = ColorUtil.BLACK,
                Font = Enum.Font.SourceSans
            })
        })
    }
    local v9 = #t5
    local t6 = {
        Size = UDim2.new(1, 0, 0, 28)
    }
    local t7 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 0)
        })
    }
    local v10 = #t7
    local v11 = if v2 == nil then v2 else v2.title

    if v11 == nil then
        v11 = string.upper(p1.Friend.locationDisplayName)
    end

    local t8 = {}

    t8.Text = v11
    t8.TextSize = 14

    local _ = p1.Friend.placeId

    t8.TextColor3 = if v5 then Color3.fromRGB(0, 148, 255) elseif v6 then Color3.fromRGB(29, 207, 0) else Color3.fromRGB(0, 148, 255)
    t8.Font = Enum.Font.SourceSansBold
    t8.LayoutOrder = 1
    t7[v10 + 1] = src.createElement(AutoSizedText, t8)

    local v12 = if v2 == nil then v2 else v2.subtitle

    if v12 == nil then
        v12 = ""
    end

    local t9 = {
        Text = v12,
        TextSize = 12,
        TextColor3 = Color3.fromRGB(34, 34, 34),
        Font = Enum.Font.SourceSansBold,
        LayoutOrder = 2
    }

    t7[v10 + 2] = src.createElement(AutoSizedText, t9)
    t5[v9 + 1] = src.createElement(Empty, t6, t7)
    t3.PlayerNameContainer = src.createElement(Empty, t4, t5)

    local v13 = not v4 and v2
    local v14 = v13

    if v13 then
        v14 = (if v2 == nil then v2 else v2.buttonText) ~= ""
        v14 = v14 and src.createFragment({
            ActionButton = src.createElement("ImageButton", {
                Size = UDim2.fromScale(0.2, 0.8),
                BackgroundColor3 = Color3.fromRGB(255, 56, 56),
                [src.Event.Activated] = function() -- line: 185
                    -- upvalues: p1 (copy), default (copy)
                    default.Client:Get("JoinFriend"):SendToServer(p1.Friend.info.VisitorId)
                end,
                LayoutOrder = 3
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 6)
                }),
                src.createElement(AutoSizedText, {
                    TextSize = 18,
                    Text = v2.buttonText,
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    TextColor3 = ColorUtil.WHITE,
                    Font = Enum.Font.SourceSansBold
                })
            })
        })
    end

    if v14 then
        t3[v8 + 1] = v14
    end

    return src.createFragment({
        PlayerRow = src.createElement("ImageButton", t2, t3)
    })
end

local v15 = src2.new(src)(v1)

return {
    FriendElement = src3.connect(function(_, p5) -- line: 213
        local t12 = {}

        for v16, v17 in p5 do
            t12[v16] = v17
        end

        return t12
    end)(v15)
}
