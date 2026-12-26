-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 11
    -- upvalues: RuntimeLib (copy), ColorUtil (copy), default (copy), src (copy), Players (copy), Theme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState({
        user = nil,
        usernameFormatted = ""
    })
    local v4, v5 = useState("")
    local v6, v7 = useState(false)
    local v8 = src.createRef()

    local function v9(p3) -- line: 22
        -- upvalues: p1 (copy)
        for v10, v11 in p1.Friends do
            local _ = v10 - 1

            if string.sub(string.lower(v11.username), 1, #p3) == string.lower(p3) == true then
                return v11
            end
        end

        return nil
    end

    local v14, v15

    local function v16(p4) -- line: 41
        -- upvalues: p1 (copy), v2 (copy), v3 (copy), v5 (copy), v9 (copy), v14 (ref), v15 (ref)
        if #p4.Text > 20 then
            p4.Text = string.sub(p4.Text, 0, 20)

            return nil
        end

        if #p4.Text == 0 then
            v3({
                user = nil,
                usernameFormatted = ""
            })
            v5("")

            return nil
        end

        local v17 = v9(p4.Text)

        if v17 then
            v14(v17.username, p4)

            local v19 = p4.Text .. string.sub(v17.username, #p4.Text + 1)
            local t1 = {}

            for v20, v21 in v2 do
                t1[v20] = v21
            end

            t1.user = {
                username = v17.username,
                userId = v17.userId
            }
            t1.usernameFormatted = v19
            v3(t1)

            local user = v2.user

            if user ~= nil then
                user = user.userId
            end

            if user ~= v17.userId then
                v15(v17.userId)
            end
        else
            v3({
                user = nil,
                usernameFormatted = ""
            })
            v5("")
        end

        local v22 = string.lower(p4.Text)
        local FriendsListUser = p1.FriendsListUser

        if FriendsListUser ~= nil then
            FriendsListUser = string.lower(FriendsListUser.username)
        end

        local v23 = v22 == FriendsListUser
        local FriendsListUser2 = p1.FriendsListUser

        if FriendsListUser2 ~= nil then
            FriendsListUser2 = FriendsListUser2.userId
        end

        p1.SetRecipient({
            username = p4.Text,
            userId = if not v23 then nil else FriendsListUser2
        })
    end

    v15 = function(p5) -- line: 105
        -- upvalues: v5 (copy), RuntimeLib (copy), Players (copy)
        RuntimeLib.Promise.defer(function() -- line: 106
            -- upvalues: p5 (copy), v5 (copy), Players (copy)
            local UserThumbnailAsync, UserThumbnailAsync2 = Players:GetUserThumbnailAsync(p5, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)

            if UserThumbnailAsync2 then
                return v5(UserThumbnailAsync)
            end
        end)
    end

    local function v24(_, p7) -- line: 113
        -- upvalues: v15 (ref), RuntimeLib (copy), default (copy), Players (copy)
        RuntimeLib.Promise.defer(function(p8, p9) -- line: 114
            -- upvalues: p7 (copy), Players (copy)
            local UserIdFromNameAsync = Players:GetUserIdFromNameAsync(p7)

            if UserIdFromNameAsync ~= 0 and UserIdFromNameAsync == UserIdFromNameAsync and UserIdFromNameAsync then
                p8(UserIdFromNameAsync)
            else
                p9()
            end
        end):andThen(function(p10) -- line: 122
            -- upvalues: v15 (ref)
            v15(p10)
        end):catch(function(p11) -- line: 125
            -- upvalues: default (copy)
            default.Warn("[GiftingRecipientInput] Failed to load avatar from username: " .. tostring(p11))
        end)
    end

    v14 = function(p12, p13) -- line: 130
        -- upvalues: v7 (copy)
        if string.lower(p13.Text) == string.lower(p12) then
            v7(true)
        else
            v7(false)
        end
    end

    local function v25(p14, p15, _) -- line: 137
        -- upvalues: v2 (copy), v3 (copy), v7 (copy), v8 (copy), v24 (copy)
        if not p15 or v2.usernameFormatted == "" then
            v24(p14, p14.Text)
        else
            v8:getValue().Text = v2.user.username

            local t3 = {}

            for v26, v27 in v2 do
                t3[v26] = v27
            end

            t3.usernameFormatted = v2.user.username
            v3(t3)
        end

        v7(true)
    end

    useEffect(function() -- line: 153
        -- upvalues: p1 (copy), v3 (copy), v7 (copy), v8 (copy), v15 (ref)
        if p1.FriendsListUser then
            v8:getValue().Text = p1.FriendsListUser.username
            v15(p1.FriendsListUser.userId)
            v3({
                user = p1.FriendsListUser,
                usernameFormatted = p1.FriendsListUser.username
            })
            v7(true)
        end
    end, { p1.FriendsListUser })

    local createElement = src.createElement
    local t4 = {
        BackgroundTransparency = 1,
        Size = p1.Size,
        LayoutOrder = p1.LayoutOrder
    }
    local v28 = src.createElement("UIListLayout", {
        FillDirection = Enum.FillDirection.Vertical,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        VerticalAlignment = Enum.VerticalAlignment.Top,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 12)
    })
    local v29 = src.createElement("TextLabel", {
        Text = "Recipient Username",
        TextTransparency = 0.3,
        TextSize = 20,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 14),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        TextColor3 = ColorUtil.WHITE,
        Font = Enum.Font.Roboto
    })
    local createElement2 = src.createElement
    local t5 = {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 1, -26),
        BackgroundColor3 = Theme.backgroundTertiary
    }
    local v30 = src.createElement("UICorner", {
        CornerRadius = UDim.new(0, 5)
    })
    local v31 = src.createElement("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 0)
    })
    local createElement3 = src.createElement
    local t6 = {
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.fromScale(0.2, 1)
    }
    local v32 = src.createElement("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 8)
    })
    local v33 = src.createElement("UIPadding", {
        PaddingTop = UDim.new(0, 5),
        PaddingBottom = UDim.new(0, 5),
        PaddingLeft = UDim.new(0, 10),
        PaddingRight = UDim.new(0, 10)
    })
    local createElement4 = src.createElement
    local t7 = {
        ScaleType = "Fit",
        SizeConstraint = "RelativeYY",
        BackgroundTransparency = 0,
        BorderSizePixel = 1,
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 1),
        Image = v4
    }
    local v34 = if v6 then 0 else 0.6
    local t8 = {
        v32,
        v33
    }

    t7.ImageTransparency = v34
    t7.BackgroundColor3 = Theme.interactionPrimary
    t7.BorderColor3 = Theme.textPrimary

    local v35 = createElement4("ImageLabel", t7, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 5)
        })
    })

    t8.UserAvatar = v35

    local createElement5 = src.createElement
    local t9 = {
        Text = "@",
        TextTransparency = 0.6,
        TextSize = 14,
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Size = UDim2.new(0, 0, 0, 14),
        AutomaticSize = Enum.AutomaticSize.X,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextColor3 = ColorUtil.WHITE,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
    }

    return createElement("Frame", t4, {
        v28,
        v29,
        createElement2("Frame", t5, {
            v30,
            v31,
            createElement3("Frame", t6, {
                UserAvatar = v35,
                t8[1],
                t8[2],
                createElement5("TextLabel", t9)
            }),
            src.createElement("Frame", {
                BackgroundTransparency = 1,
                LayoutOrder = 3,
                Size = UDim2.fromScale(0.8, 1)
            }, {
                src.createElement("TextBox", {
                    Size = UDim2.fromScale(1, 1),
                    Text = "",
                    PlaceholderText = "username",
                    BackgroundTransparency = 1,
                    BackgroundColor3 = ColorUtil.WHITE,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Center,
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    PlaceholderColor3 = Color3.fromRGB(107, 110, 136),
                    TextSize = 20,
                    Font = Enum.Font.Roboto,
                    ClearTextOnFocus = false,
                    [src.Ref] = v8,
                    AutoLocalize = false,
                    [src.Change.Text] = v16,
                    [src.Event.FocusLost] = v25
                }),
                src.createElement("TextLabel", {
                    BackgroundTransparency = 1,
                    TextSize = 20,
                    TextTransparency = 0.7,
                    RichText = true,
                    AutoLocalize = false,
                    Size = UDim2.fromScale(1, 1),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Center,
                    Text = v2.usernameFormatted,
                    Font = Enum.Font.Roboto,
                    TextColor3 = Color3.fromRGB(255, 255, 255)
                })
            })
        })
    })
end

return {
    GiftingRecipientInput = src2.new(src)(v1)
}
