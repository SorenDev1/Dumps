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
    local VisitorId = Friend.info.VisitorId

    if (if v2 == nil then v2 else v2.userId) ~= VisitorId then
        v2 = nil
    end

    local v4 = Players:GetPlayerByUserId(VisitorId) ~= nil
    local v5 = p1.Friend.placeId == PlaceId.LOBBY or p1.Friend.placeId == PlaceId.AFK
    local placeId = p1.Friend.placeId
    local v6 = table.find(t1, placeId) ~= nil

    useEffect(function() -- line: 45
        -- upvalues: v3 (copy), VisitorId (copy), KnitClient (copy), ServerType (copy)
        local v7 = true

        KnitClient.Controllers.BedwarsPlayerLocationController:getPlayerLocation(VisitorId):andThen(function(p3) -- line: 48
            -- upvalues: v7 (ref), v3 (copy), VisitorId (copy), ServerType (copy)
            if not v7 then
                return nil
            end

            if p3 then
                local v8 = if p3.inCustomMatch or p3.serverType == ServerType.STANDARD_SERVER then "JOIN"
                    elseif p3.inCustomMatch then ""
                    elseif p3.serverType == ServerType.RESERVED_SERVER then "SPECTATE"
                    else ""

                v3({
                    userId = VisitorId,
                    title = p3.title,
                    subtitle = p3.subtitle,
                    buttonText = v8
                })

                return
            end

            v3(nil)

            return nil
        end):catch(function() -- line: 69
            -- upvalues: v7 (ref), v3 (copy)
            if v7 then
                v3(nil)
            end
        end)

        return function() -- line: 74
            -- upvalues: v7 (ref)
            v7 = false
        end
    end, { VisitorId })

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
            PlayerUserId = VisitorId,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Color3.fromRGB(33, 33, 33)
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 6)
            })
        })
    }
    local v9 = #t3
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
    local v10 = #t5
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
    local v11 = #t7
    local v12 = if v2 == nil then v2 else v2.title

    if v12 == nil then
        v12 = string.upper(p1.Friend.locationDisplayName)
    end

    local t8 = {}

    t8.Text = v12
    t8.TextSize = 14

    local _ = p1.Friend.placeId

    t8.TextColor3 = if v5 then Color3.fromRGB(0, 148, 255) elseif v6 then Color3.fromRGB(29, 207, 0) else Color3.fromRGB(0, 148, 255)
    t8.Font = Enum.Font.SourceSansBold
    t8.LayoutOrder = 1
    t7[v11 + 1] = src.createElement(AutoSizedText, t8)

    local v13 = if v2 == nil then v2 else v2.subtitle

    if v13 == nil then
        v13 = ""
    end

    local t9 = {
        Text = v13,
        TextSize = 12,
        TextColor3 = Color3.fromRGB(34, 34, 34),
        Font = Enum.Font.SourceSansBold,
        LayoutOrder = 2
    }

    t7[v11 + 2] = src.createElement(AutoSizedText, t9)
    t5[v10 + 1] = src.createElement(Empty, t6, t7)
    t3.PlayerNameContainer = src.createElement(Empty, t4, t5)

    local v14 = not v4 and v2
    local v15 = v14

    if v14 then
        v15 = (if v2 == nil then v2 else v2.buttonText) ~= ""
        v15 = v15 and src.createFragment({
            ActionButton = src.createElement("ImageButton", {
                Size = UDim2.fromScale(0.2, 0.8),
                BackgroundColor3 = Color3.fromRGB(255, 56, 56),
                [src.Event.Activated] = function() -- line: 201
                    -- upvalues: VisitorId (copy), default (copy)
                    default.Client:Get("JoinFriend"):SendToServer(VisitorId)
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

    if v15 then
        t3[v9 + 1] = v15
    end

    return src.createFragment({
        PlayerRow = src.createElement("ImageButton", t2, t3)
    })
end

local v16 = src2.new(src)(v1)

return {
    FriendElement = src3.connect(function(_, p5) -- line: 229
        local t12 = {}

        for v17, v18 in p5 do
            t12[v17] = v18
        end

        return t12
    end)(v16)
}
