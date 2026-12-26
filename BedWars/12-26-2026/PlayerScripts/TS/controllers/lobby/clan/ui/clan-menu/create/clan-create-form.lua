-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ButtonComponent, ColorUtil, DeviceUtil, Empty = out.ButtonComponent, out.ColorUtil, out.DeviceUtil, out.Empty
local AudioManager = out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local HostPanelSetting = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "creative", "custom-match", "host-panel", "components", "host-panel-setting").HostPanelSetting
local HostPanelTextBox = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "creative", "custom-match", "host-panel", "components", "host-panel-textbox").HostPanelTextBox
local TextBoxCharacterCounter = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "gift", "ui", "gifting", "gifting-form", "text-box-character-counter").TextBoxCharacterCounter
local ClanUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-util").ClanUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(_, p2) -- line: 20
    -- upvalues: ButtonComponent (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), AudioManager (copy), KnitClient (copy), src (copy), Players (copy), HostPanelSetting (copy), HostPanelTextBox (copy), TextBoxCharacterCounter (copy), ClanUtil (copy), BedwarsImageId (copy), GameSound (copy), Theme (copy)
    local useState = p2.useState
    local v2 = src.createRef()
    local v3, v4 = useState("")
    local v5, v6 = useState("")
    local v7, v8 = useState("")
    local v9, v10 = useState(false)
    local v11, v12 = useState("")

    local function v13() -- line: 28
        -- upvalues: v3 (copy), v5 (copy), v7 (copy), v10 (copy), v12 (copy), AudioManager (copy), KnitClient (copy), ClanUtil (copy), GameSound (copy)
        if v3 == "" then
            v12("Your clan must have a name.")

            return nil
        end

        if v5 == "" then
            v12("Your clan must have tag.")

            return nil
        end

        if #v5 < ClanUtil.CLAN_TAG_MIN_CHAR_LIMIT then
            v12("Your clan tag must be at least " .. tostring(ClanUtil.CLAN_TAG_MIN_CHAR_LIMIT) .. " characters.")

            return nil
        end

        v10(true)
        v12("")
        KnitClient.Controllers.ClanController:submitClanCreateForm({
            name = v3,
            tag = v5,
            introduction = v7
        }):andThen(function(p3) -- line: 47
            -- upvalues: v10 (copy), v12 (copy), AudioManager (copy), GameSound (copy)
            v10(false)

            if not p3 then
                v12("Unable to create a clan right now. Please try again.")
                AudioManager:createAudioPlayer(GameSound.ERROR_NOTIFICATION)

                return nil
            end

            local errorMessage = p3.errorMessage

            if errorMessage ~= "" and errorMessage then
                v12(p3.errorMessage)
                AudioManager:createAudioPlayer(GameSound.ERROR_NOTIFICATION)
            end
        end)
    end

    if not DeviceUtil.isHoarceKat() then
        ClanUtil.hasClanPass(Players.LocalPlayer)
    end

    local t1 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t2 = {}
    local v14 = #t2
    local t3 = {
        Size = UDim2.fromScale(1, 0.8)
    }
    local t6 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.05, 0)
        }),
        src.createElement(HostPanelSetting, {
            Name = "Name*",
            Hint = "(Max " .. tostring(ClanUtil.CLAN_NAME_CHAR_LIMIT) .. " Characters)"
        }, {
            src.createElement(HostPanelTextBox, {
                PlaceholderText = "Your clan name",
                MaxCharacters = ClanUtil.CLAN_NAME_CHAR_LIMIT,
                OnFocusLost = v4
            })
        }),
        src.createElement(HostPanelSetting, {
            Name = "Tag*",
            Hint = "(" .. tostring(ClanUtil.CLAN_TAG_MIN_CHAR_LIMIT) .. "-" .. tostring(ClanUtil.CLAN_TAG_MAX_CHAR_LIMIT) .. " Characters)"
        }, {
            src.createElement(HostPanelTextBox, {
                PlaceholderText = "Your clan tag",
                MaxCharacters = ClanUtil.CLAN_TAG_MAX_CHAR_LIMIT,
                OnFocusLost = v6
            })
        }),
        src.createElement(Empty, {
            Size = UDim2.fromScale(1, 0.45)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                Padding = UDim.new(0.05, 0)
            }),
            src.createElement(HostPanelTextBox, {
                Size = UDim2.fromScale(1, 0.9),
                MaxCharacters = ClanUtil.CLAN_INTRO_CHAR_LIMIT,
                PlaceholderText = "Please enter an introduction for players viewing your clan. This can be changed later.",
                Label = "Clan Introduction <font transparency=\".3\">(Optional)</font>",
                OnFocusLost = v8,
                Font = "Roboto",
                TextXAlignment = "Left",
                TextYAlignment = "Top",
                MultiLine = true,
                [src.Ref] = v2
            }, {
                uipadding = src.createElement("UIPadding", {
                    PaddingTop = UDim.new(0, 10),
                    PaddingBottom = UDim.new(0, 10),
                    PaddingLeft = UDim.new(0, 10),
                    PaddingRight = UDim.new(0, 10)
                }),
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 6)
                })
            }),
            src.createElement(TextBoxCharacterCounter, {
                AutomaticSize = "Y",
                SizeConstraint = "RelativeXX",
                Size = UDim2.new(1, 0, 0, 0),
                TextXAlignment = Enum.TextXAlignment.Right,
                TextBox = v2,
                MaxCharCount = ClanUtil.CLAN_INTRO_CHAR_LIMIT
            })
        })
    }
    local v18 = #t6
    local v19 = v11 ~= "" and src.createElement("Frame", {
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 0.1),
        BackgroundColor3 = ColorUtil.hexColor(16735324)
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }),
        src.createElement("TextLabel", {
            AutomaticSize = "Y",
            SizeConstraint = "RelativeXX",
            TextScaled = true,
            RichText = true,
            Font = "Roboto",
            BackgroundTransparency = 1,
            TextXAlignment = "Center",
            TextYAlignment = "Center",
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromScale(1, 0),
            Text = "<b>Error:</b> " .. v11,
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 18
            })
        })
    })

    if v19 then
        t6[v18 + 1] = v19
    end

    t2[v14 + 1] = src.createElement(Empty, t3, t6)

    local t7 = {
        Size = UDim2.fromScale(1, 0.2),
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0, 1)
    }
    local t8 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Bottom",
            Padding = UDim.new(0, 6)
        })
    }
    local v20 = #t8
    local t9 = {
        Selectable = false,
        Size = UDim2.new(1, 0, 0, 50),
        BackgroundColor3 = Theme.backgroundSuccess,
        OnClick = v13,
        Loading = v9
    }
    local t10 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Center",
            Padding = UDim.new(0, 10)
        })
    }
    local v21 = #t10
    local v22 = not v9 and src.createElement("ImageLabel", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScaleType = "Fit",
        SizeConstraint = "RelativeYY",
        Image = BedwarsImageId.CLAN,
        ImageColor3 = Color3.fromRGB(255, 255, 255),
        Size = UDim2.fromScale(0.65, 0.55),
        AnchorPoint = Vector2.new(1, 0.5)
    })

    if v22 then
        t10[v21 + 1] = v22
    end

    t10[#t10 + 1] = src.createElement("TextLabel", {
        AutomaticSize = "X",
        SizeConstraint = "RelativeXX",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        TextScaled = true,
        RichText = true,
        Font = "Roboto",
        TextXAlignment = "Left",
        Text = "<b>" .. (v9 and "Loading" or "Create Clan") .. "</b>",
        Size = UDim2.fromScale(0, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        TextColor3 = Color3.fromRGB(255, 255, 255)
    }, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 20
        })
    })
    t8[v20 + 1] = src.createElement(ButtonComponent, t9, t10)
    t2[v14 + 2] = src.createElement(Empty, t7, t8)

    return src.createElement(Empty, t1, t2)
end

return {
    ClanCreateForm = src2.new(src)(v1)
}
