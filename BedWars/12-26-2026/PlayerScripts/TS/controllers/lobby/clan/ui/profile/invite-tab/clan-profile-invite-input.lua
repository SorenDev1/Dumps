-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ButtonComponent, ColorUtil, DeviceUtil, Empty = out.ButtonComponent, out.ColorUtil, out.DeviceUtil, out.Empty
local ExpireList, AudioManager = out.ExpireList, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local v1 = ExpireList.new(0.25)

local function v2(p1, p2) -- line: 18
    -- upvalues: RuntimeLib (copy), ButtonComponent (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), AudioManager (copy), KnitClient (copy), src (copy), Players (copy), ClientStore (copy), GameSound (copy), Theme (copy), v1 (copy)
    local useState = p2.useState
    local v3, v4 = useState("")
    local v5, v6 = useState(false)
    local v7, v8 = useState("")

    local function v9(p3) -- line: 23
        -- upvalues: v6 (copy), v8 (copy), DeviceUtil (copy), KnitClient (copy), Players (copy), ClientStore (copy), v1 (copy)
        if DeviceUtil.isHoarceKat() or v1:has(Players.LocalPlayer.UserId) then
            return nil
        end

        v1:add(Players.LocalPlayer.UserId)
        v6(true)
        v8("Loading")

        local v10 = KnitClient.Controllers.ClanController:invitePlayerToClan({
            userId = p3
        }, ClientStore:getState().Clans.myClanId)

        v6(false)

        if v10 then
            local errorMessage = v10.errorMessage

            if errorMessage == "" or not errorMessage then
                v8("Invite Sent!")
            else
                v8(v10.errorMessage)
            end
        else
            v8("The invite could not be sent. Please try again.")
        end
    end

    local v11 = RuntimeLib.async(function(p4) -- line: 57
        -- upvalues: RuntimeLib (copy), Players (copy)
        return RuntimeLib.await(Players:GetUserIdFromNameAsync(p4))
    end)
    local v12 = src.createRef()

    local function v13(p5) -- line: 61
        -- upvalues: p1 (copy)
        if p1.MaxCharacters == nil or not (#p5.Text > p1.MaxCharacters) then
            return
        end

        p5.Text = string.sub(p5.Text, 0, 20)

        return nil
    end

    local function v14(p6, _, _) -- line: 68
        -- upvalues: v4 (copy), v11 (copy), RuntimeLib (copy), Players (copy)
        v11(p6.Text):andThen(function(p9) -- line: 70
            -- upvalues: v4 (copy), RuntimeLib (copy), Players (copy)
            RuntimeLib.Promise.defer(function() -- line: 50
                -- upvalues: p9 (copy), v4 (copy), Players (copy)
                local UserThumbnailAsync, UserThumbnailAsync2 = Players:GetUserThumbnailAsync(p9, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)

                if UserThumbnailAsync2 then
                    return v4(UserThumbnailAsync)
                end
            end)
        end)
    end

    return src.createElement("Frame", {
        BackgroundTransparency = 1,
        Size = p1.Size,
        LayoutOrder = p1.LayoutOrder
    }, {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 6)
        }),
        src.createElement("TextLabel", {
            Text = "<b>Send Invite to User</b>",
            TextTransparency = 0.3,
            RichText = true,
            TextScaled = true,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.new(1, 0, 0.3, 0),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top,
            TextColor3 = ColorUtil.WHITE,
            Font = Enum.Font.Roboto
        }),
        src.createElement(Empty, {
            LayoutOrder = 2,
            Size = UDim2.new(1, 0, 0.65, 0)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 6)
            }),
            InputBoxContainer = src.createElement("Frame", {
                BackgroundTransparency = 0,
                BorderSizePixel = 0,
                LayoutOrder = 1,
                Size = UDim2.new(0.6, -12, 1, 0),
                BackgroundColor3 = Theme.backgroundTertiary
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 5)
                }),
                src.createElement("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 0)
                }),
                PrefixContainer = src.createElement("Frame", {
                    AutomaticSize = "X",
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(0, 1)
                }, {
                    src.createElement("UIListLayout", {
                        FillDirection = Enum.FillDirection.Horizontal,
                        HorizontalAlignment = Enum.HorizontalAlignment.Left,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, 8)
                    }),
                    src.createElement("UIPadding", {
                        PaddingTop = UDim.new(0, 5),
                        PaddingBottom = UDim.new(0, 5),
                        PaddingLeft = UDim.new(0, 10),
                        PaddingRight = UDim.new(0, 0)
                    }),
                    UserAvatar = src.createElement("ImageLabel", {
                        ScaleType = "Fit",
                        SizeConstraint = "RelativeYY",
                        ImageTransparency = 0,
                        BackgroundTransparency = 0,
                        BorderSizePixel = 1,
                        LayoutOrder = 1,
                        Size = UDim2.fromScale(1, 1),
                        Image = v3,
                        BackgroundColor3 = Theme.interactionPrimary,
                        BorderColor3 = Theme.textPrimary
                    }, {
                        src.createElement("UICorner", {
                            CornerRadius = UDim.new(0, 5)
                        })
                    }),
                    src.createElement("TextLabel", {
                        Text = "<b>@</b>",
                        TextTransparency = 0.6,
                        RichText = true,
                        TextSize = 14,
                        TextScaled = true,
                        BackgroundTransparency = 1,
                        LayoutOrder = 2,
                        Size = UDim2.new(0, 0, 1, 0),
                        AutomaticSize = Enum.AutomaticSize.X,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextColor3 = ColorUtil.WHITE
                    })
                }),
                InputTextBox = src.createElement("TextBox", {
                    Size = UDim2.fromScale(0.85, 0.55),
                    Text = "",
                    PlaceholderText = "username",
                    BackgroundTransparency = 1,
                    BackgroundColor3 = ColorUtil.WHITE,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Center,
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    PlaceholderColor3 = Color3.fromRGB(107, 110, 136),
                    TextScaled = true,
                    Font = Enum.Font.Roboto,
                    ClearTextOnFocus = false,
                    [src.Ref] = v12,
                    AutoLocalize = false,
                    [src.Change.Text] = v13,
                    [src.Event.FocusLost] = v14,
                    LayoutOrder = 3
                })
            }),
            src.createElement(ButtonComponent, {
                Text = "<b>Invite User</b>",
                LayoutOrder = 2,
                Size = UDim2.fromScale(0.2, 1),
                BackgroundColor3 = Theme.backgroundSuccess,
                OnClick = function() -- OnClick | line: 199
                    -- upvalues: v4 (copy), v9 (copy), v11 (copy), v12 (copy), RuntimeLib (copy), AudioManager (copy), Players (copy), GameSound (copy)
                    AudioManager:playAudio(GameSound.UI_CLICK_2)

                    local v19 = v12:getValue()

                    if not v19 then
                        return nil
                    end

                    v11(v19.Text):andThen(function(p10) -- line: 206
                        -- upvalues: v4 (copy), v9 (copy), RuntimeLib (copy), Players (copy)
                        RuntimeLib.Promise.defer(function() -- line: 50
                            -- upvalues: p10 (copy), v4 (copy), Players (copy)
                            local UserThumbnailAsync, UserThumbnailAsync2 = Players:GetUserThumbnailAsync(p10, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)

                            if UserThumbnailAsync2 then
                                return v4(UserThumbnailAsync)
                            end
                        end)
                        v9(p10)
                    end)
                end,
                CornerRadius = UDim.new(0, 3),
                Disabled = v5,
                Loading = v5
            }),
            src.createElement("TextLabel", {
                TextTransparency = 0.6,
                RichText = true,
                TextScaled = true,
                BackgroundTransparency = 1,
                LayoutOrder = 3,
                Text = v7,
                Size = UDim2.new(0.1, 0, 1, 0),
                TextXAlignment = Enum.TextXAlignment.Left,
                TextColor3 = ColorUtil.WHITE
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 14
                })
            })
        })
    })
end

return {
    ClanProfileInviteInput = src2.new(src)(v2)
}
