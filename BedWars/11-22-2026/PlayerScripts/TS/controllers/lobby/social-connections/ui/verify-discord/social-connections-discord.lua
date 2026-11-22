-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ButtonComponent, ColorUtil, CornerFiller, Empty = out.ButtonComponent, out.ColorUtil, out.CornerFiller, out.Empty
local ImageId, AudioManager = out.ImageId, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local SocialConnectionsConnectInfoCard = RuntimeLib.import(script, script.Parent.Parent, "social-connections-connect-info-card").SocialConnectionsConnectInfoCard
local SocialConnections = default.Client:GetNamespace("SocialConnections")

local function v1(p1, p2) -- line: 20
    -- upvalues: RuntimeLib (copy), ButtonComponent (copy), ColorUtil (copy), CornerFiller (copy), Empty (copy), ImageId (copy), AudioManager (copy), KnitClient (copy), Maid (copy), src (copy), Workspace (copy), GameSound (copy), Theme (copy), SocialConnectionsConnectInfoCard (copy), SocialConnections (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(false)
    local v4, v5 = useState("")
    local validated = p1.store.SocialConnections.connections.discord.validated
    local v6 = Maid.new()

    useEffect(function() -- line: 27
        -- upvalues: p1 (copy), v3 (copy), v5 (copy), v6 (copy), AudioManager (copy), KnitClient (copy), GameSound (copy), SocialConnections (copy)
        SocialConnections:WaitFor("VerificationStatusResolved"):andThen(function(p3) -- line: 29
            -- upvalues: p1 (copy), v3 (copy), v5 (copy), v6 (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
            v6:GiveTask(p3:Connect(function(p4, p5, p6, p7) -- line: 30
                -- upvalues: p1 (copy), v3 (copy), v5 (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
                v3(false)

                if not p5 and p5 == p1.store.SocialConnections.connections.discord.validated and not p7 then
                    v5("Cannot verify, please try again.")
                    AudioManager:playAudio(GameSound.INFO_NOTIFICATION)
                end

                if p4 == p1.store.SocialConnections.connections.discord.verificationCode then
                    if p5 == p1.store.SocialConnections.connections.discord.validated then
                        return
                    end

                    KnitClient.Controllers.SocialConnectionsController:updateDiscordStore({
                        verificationCode = p4,
                        validated = p5,
                        legacyDiscordVerification = p6
                    })
                    AudioManager:playAudio(GameSound.INFO_NOTIFICATION)
                else
                    KnitClient.Controllers.SocialConnectionsController:updateDiscordStore({
                        verificationCode = p4,
                        validated = p5,
                        legacyDiscordVerification = p6
                    })
                end

                v5("")

                return nil
            end))
        end)
        SocialConnections:Get("RegisterUser"):SendToServer()

        return function() -- line: 60
            -- upvalues: v6 (copy)
            v6:DoCleaning()
        end
    end, {})

    local t1 = {
        AutomaticSize = "Y",
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        LayoutOrder = p1.LayoutOrder
    }
    local t2 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 0)
        }),
        src.createElement(SocialConnectionsConnectInfoCard, {
            Text = "<b>Verify</b> through the Community Server link on the game page",
            CornerFill = true,
            LayoutOrder = 1,
            ImageId = ImageId.SATELITE
        })
    }
    local _ = #t2
    local t3 = {
        BorderSizePixel = 0,
        LayoutOrder = 2,
        Size = UDim2.new(1, 0, 0, 92),
        BackgroundColor3 = Theme.backgroundPrimary
    }
    local t4 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 5)
        }),
        src.createElement(CornerFiller, {
            TopLeft = true,
            TopRight = true
        })
    }
    local v7 = #t4
    local t5 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0)
    }
    local t6 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 8),
            PaddingBottom = UDim.new(0, 8),
            PaddingLeft = UDim.new(0, 10),
            PaddingRight = UDim.new(0, 10)
        })
    }
    local v8 = #t6
    local v9

    if validated then
        v9 = src.createFragment({
            DiscordConnectConnected = src.createElement("TextLabel", {
                Text = "<b>Your account has been verified!</b>",
                RichText = true,
                TextSize = 16,
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 1),
                TextColor3 = ColorUtil.WHITE,
                TextXAlignment = Enum.TextXAlignment.Left,
                Font = Enum.Font.Roboto
            })
        })
    else
        local t7 = {
            AutomaticSize = Enum.AutomaticSize.XY
        }
        local t8 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                SortOrder = Enum.SortOrder.LayoutOrder
            }),
            src.createElement("TextLabel", {
                Text = "Verification Code: ",
                AutoLocalize = false,
                TextSize = 14,
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                AutomaticSize = Enum.AutomaticSize.X,
                Size = UDim2.new(0, 0, 0, 14),
                TextColor3 = ColorUtil.WHITE,
                TextXAlignment = Enum.TextXAlignment.Left,
                FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family, Enum.FontWeight.Bold)
            })
        }
        local _ = #t8
        local t9 = {
            AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.new(0, 0, 0, 14)
        }
        local verificationCode = p1.store.SocialConnections.connections.discord.verificationCode

        t9.Text = if verificationCode == nil then "Generating Code" else verificationCode
        t9.FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family, Enum.FontWeight.Bold)
        t9.TextEditable = false
        t9.ClearTextOnFocus = false
        t9.AutoLocalize = false
        t9.TextColor3 = Theme.textPrimary
        t9.TextXAlignment = Enum.TextXAlignment.Left
        t9.TextSize = 14
        t9.BackgroundTransparency = 1
        t9.LayoutOrder = 2
        t8.DiscordVerficationCode = src.createElement("TextBox", t9)
        v9 = src.createElement(Empty, t7, t8)
    end

    local t10 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0, 0),
        Position = UDim2.fromScale(0, 0),
        Size = UDim2.fromScale(0.75, 1)
    }
    local t11 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 3)
        })
    }

    t11[#t11 + 1] = v9

    local v10 = #t11
    local v11 = not validated and src.createFragment({
        DiscordConnectInstructions = src.createElement("Frame", {
            AutomaticSize = "Y",
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.new(1, 0, 0, 0)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 0)
            }),
            src.createElement("TextLabel", {
                Text = "1. Open the BedWars game page on Roblox",
                RichText = true,
                TextSize = 12,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 12),
                TextColor3 = Theme.textSecondary,
                TextXAlignment = Enum.TextXAlignment.Left,
                Font = Enum.Font.Roboto
            }),
            src.createElement("TextLabel", {
                Text = "2. Join from the <b><font color=\"#FFFFFF\">Community Server</font></b> Social Link",
                RichText = true,
                TextSize = 12,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 12),
                TextColor3 = Theme.textSecondary,
                TextXAlignment = Enum.TextXAlignment.Left,
                Font = Enum.Font.Roboto
            }),
            src.createElement("TextLabel", {
                Text = "3. Enter your code in verification",
                RichText = true,
                TextSize = 12,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 12),
                TextColor3 = Theme.textSecondary,
                TextXAlignment = Enum.TextXAlignment.Left,
                Font = Enum.Font.Roboto
            }),
            src.createElement("TextLabel", {
                Text = "4. Return here and click <b><font color=\"#FFFFFF\">Verify</font></b>",
                RichText = true,
                TextSize = 12,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 12),
                TextColor3 = Theme.textSecondary,
                TextXAlignment = Enum.TextXAlignment.Left,
                Font = Enum.Font.Roboto
            })
        })
    })

    if v11 then
        t11[v10 + 1] = v11
    end

    t6.DiscordConnectTextInfo = src.createElement("Frame", t10, t11)

    local v12 = validated and src.createElement(ButtonComponent, {
        Text = "Unlink",
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.fromScale(1, 0.5),
        Size = UDim2.fromScale(0.25, 0.5),
        Loading = v2,
        OnClick = RuntimeLib.async(function() -- line: 260
            -- upvalues: v3 (copy), v5 (copy), RuntimeLib (copy), Workspace (copy), SocialConnections (copy)
            v3(true)

            local v13 = RuntimeLib.await(SocialConnections:Get("UnverifyUser"):CallServerAsync())
            local v14 = v13 and v13.timeout
            local v15, v16, v17

            if v14 ~= 0 and v14 == v14 and v14 then
                local v19 = math.round(v13.timeout - Workspace:GetServerTimeNow())

                v15 = v5
                v16 = tostring(v19)
                v17 = if v19 == 1 then "" else "s"
                v15("Please wait " .. v16 .. " second" .. v17 .. " before trying again.")
                v3(false)
            end
        end)
    })

    if v12 then
        t6[v8 + 1] = v12
    end

    local v20 = #t6
    local v21 = not validated

    v21 = v21 and src.createElement(ButtonComponent, {
        Text = "Verify",
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.fromScale(1, 0.5),
        Size = UDim2.fromScale(0.25, 0.5),
        Loading = v2,
        OnClick = RuntimeLib.async(function() -- line: 281
            -- upvalues: v3 (copy), v5 (copy), RuntimeLib (copy), Workspace (copy), SocialConnections (copy)
            v3(true)

            local v22 = RuntimeLib.await(SocialConnections:Get("VerifyUser"):CallServerAsync())
            local v23 = v22 and v22.timeout

            if v23 ~= 0 and v23 == v23 and v23 then
                v5("Please wait " .. tostring((math.round(v22.timeout - Workspace:GetServerTimeNow()))) .. " seconds before trying again.")
                v3(false)
            end
        end)
    })

    if v21 then
        t6[v20 + 1] = v21
    end

    t4[v7 + 1] = src.createElement("Frame", t5, t6)
    t4[v7 + 2] = src.createElement("TextLabel", {
        RichText = true,
        TextSize = 12,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 12),
        Position = UDim2.new(0, 0, 1, -12),
        Text = v4,
        TextColor3 = Theme.backgroundError,
        TextXAlignment = Enum.TextXAlignment.Right,
        Font = Enum.Font.Roboto
    })
    t2.DiscordConnectionContent = src.createElement("Frame", t3, t4)

    return src.createFragment({
        DiscordConnectionContainer = src.createElement("Frame", t1, t2)
    })
end

return {
    SocialConnectionsDiscord = src2.new(src)(v1)
}
