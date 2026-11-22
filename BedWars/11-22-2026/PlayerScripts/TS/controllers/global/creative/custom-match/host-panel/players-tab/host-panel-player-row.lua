-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, DropdownComponent, Empty = out.ColorUtil, out.DeviceUtil, out.DropdownComponent, out.Empty
local OfflinePlayerUtil, AudioManager = out.OfflinePlayerUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local MenuComponent = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "menu", "menu-component").MenuComponent
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "custom-match", "custom-match-role")
local CustomMatchRole, CustomMatchRoleAttribute = v1.CustomMatchRole, v1.CustomMatchRoleAttribute
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local HostPanelTextBox = RuntimeLib.import(script, script.Parent.Parent, "components", "host-panel-textbox").HostPanelTextBox

local function v2(p1, p2) -- line: 24
    -- upvalues: RuntimeLib (copy), ColorUtil (copy), DeviceUtil (copy), DropdownComponent (copy), Empty (copy), OfflinePlayerUtil (copy), AudioManager (copy), KnitClient (copy), src (copy), Players (copy), MenuComponent (copy), CustomMatchRole (copy), CustomMatchRoleAttribute (copy), EntityUtil (copy), BedwarsImageId (copy), default (copy), GameSound (copy), Theme (copy), HostPanelTextBox (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3, v4 = useState("")
    local v5 = OfflinePlayerUtil.getPlayer(p1.OfflinePlayer)
    local customMatch = p1.store.Game.customMatch

    if customMatch ~= nil then
        customMatch = customMatch.hostUserId
    end

    local v6 = customMatch == p1.OfflinePlayer.userId
    local v7 = not not (v5 and v5:GetAttribute(CustomMatchRoleAttribute) == CustomMatchRole.COHOST)
    local v8, v9 = useState({
        map = {
            Red = {
                text = "<font color=\"#E32743\">Red</font>",
                value = "Red"
            },
            Blue = {
                text = "<font color=\"#49B4F2\">Blue</font>",
                value = "Blue"
            }
        },
        dropDownItems = {
            {
                text = "<font color=\"#E32743\">Red</font>",
                value = "Red"
            },
            {
                text = "<font color=\"#49B4F2\">Blue</font>",
                value = "Blue"
            }
        }
    })
    local t1 = {}

    for v10, v11 in p1 do
        t1[v10] = v11
    end

    local Team = t1.Team

    if Team == nil then
        Team = "Spectator"
    end

    useEffect(function() -- line: 64
        -- upvalues: p1 (copy), v4 (copy), v9 (copy), RuntimeLib (copy), DeviceUtil (copy), KnitClient (copy), Players (copy)
        local v12 = true

        if DeviceUtil.isHoarceKat() then
            return nil
        end

        local v13 = KnitClient.Controllers.TeamController:getTeamDropdown(true)

        if v13 and v13.dropDownItems then
            v9({
                map = v13.map,
                dropDownItems = v13.dropDownItems
            })
        end

        local v14 = KnitClient.Controllers.CustomMatchController.playerAvatarImages[p1.OfflinePlayer.userId]

        if v14 == "" or not v14 then
            RuntimeLib.Promise.defer(function() -- line: 82
                -- upvalues: v12 (ref), p1 (copy), v4 (copy), KnitClient (copy), Players (copy)
                local UserThumbnailAsync, UserThumbnailAsync2 = Players:GetUserThumbnailAsync(p1.OfflinePlayer.userId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)

                if not (UserThumbnailAsync2 and v12) then
                    return
                end

                v4(UserThumbnailAsync)

                local playerAvatarImages = KnitClient.Controllers.CustomMatchController.playerAvatarImages

                playerAvatarImages[p1.OfflinePlayer.userId] = UserThumbnailAsync

                return playerAvatarImages
            end)
        else
            v4(v14)
        end

        return function() -- line: 93
            -- upvalues: v12 (ref)
            v12 = false
        end
    end, {})

    local function v15(p3, p4) -- line: 97
        -- upvalues: AudioManager (copy), KnitClient (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.UI_CLICK)

        local v16 = KnitClient.Controllers.TeamController:getTeamById(p4)

        if v16 then
            KnitClient.Controllers.CustomMatchController:setPlayerTeam(p3, v16.name)
        end
    end

    local function v17(p5, p6) -- line: 104
        -- upvalues: KnitClient (copy)
        KnitClient.Controllers.CustomMatchController:setPlayerMaxHealth(p5, p6)
    end

    local function v18() -- line: 107
        -- upvalues: p1 (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.UI_CLICK)
        KnitClient.Controllers.CustomMatchController:blacklistPlayer(p1.OfflinePlayer)
    end

    local function v19() -- line: 111
        -- upvalues: p1 (copy), OfflinePlayerUtil (copy), AudioManager (copy), default (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.UI_CLICK)

        local v20 = OfflinePlayerUtil.getPlayer(p1.OfflinePlayer)

        if v20 then
            default.Client:Get("BanPlayer"):CallServerAsync(v20)
        end
    end

    local function v21() -- line: 118
        -- upvalues: p1 (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.UI_CLICK)
        KnitClient.Controllers.CustomMatchController:toggleCohost(p1.OfflinePlayer)
    end

    local t2 = {
        {
            text = "Blacklist",
            callback = v18
        }
    }
    local customMatch2 = p1.store.Game.customMatch

    if customMatch2 ~= nil then
        customMatch2 = customMatch2.hostUserId
    end

    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer ~= nil then
        LocalPlayer = LocalPlayer.UserId
    end

    if customMatch2 == LocalPlayer then
        table.insert(t2, {
            text = (v7 and "Remove" or "Give") .. " Cohost",
            callback = v21
        })
    end

    if p1.HasGameBanPermission then
        table.insert(t2, {
            text = "Game Ban",
            callback = v19
        })
    end

    local v22 = if v6 then BedwarsImageId.CROWN_SOLID elseif v7 then BedwarsImageId.SAFETY_HELMET_SOLID else ""
    local t5 = {
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 40),
        BackgroundColor3 = Theme.backgroundPrimary,
        LayoutOrder = p1.Index
    }
    local t6 = {}
    local v23 = #t6
    local t7 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t8 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.15, 0),
            PaddingBottom = UDim.new(0.15, 0),
            PaddingLeft = UDim.new(0.03, 0),
            PaddingRight = UDim.new(0.03, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 12)
        })
    }
    local v24 = #t8
    local t9 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(0.4, 1)
    }
    local t10 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.05, 0)
        }),
        src.createElement("ImageLabel", {
            LayoutOrder = 1,
            ScaleType = "Fit",
            SizeConstraint = "RelativeYY",
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Image = v3
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(100, 0)
            })
        })
    }
    local v25 = #t10
    local t11 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.76, 1)
    }
    local t12 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.05, 0)
        })
    }
    local v26 = #t12
    local t13 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0.55)
    }
    local t14 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.03, 0)
        })
    }
    local v27 = #t14
    local v28 = v22 ~= "" and src.createFragment({
        RankIcon = src.createElement("ImageLabel", {
            SizeConstraint = "RelativeYY",
            ScaleType = "Fit",
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 1),
            Image = v22
        })
    })

    if v28 then
        t14[v27 + 1] = v28
    end

    t14[#t14 + 1] = src.createElement("TextLabel", {
        TextScaled = true,
        RichText = true,
        Font = "Roboto",
        TextXAlignment = "Left",
        TextYAlignment = "Center",
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        AutoLocalize = false,
        Position = UDim2.fromScale(0, 0),
        Size = UDim2.fromScale(v22 == "" and 1 or 0.8, 1),
        Text = "<b>" .. p1.OfflinePlayer.displayName .. "</b>",
        TextColor3 = ColorUtil.WHITE
    }, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 18
        })
    })
    t12[v26 + 1] = src.createElement(Empty, t13, t14)
    t12[v26 + 2] = src.createElement("TextLabel", {
        TextScaled = true,
        RichText = true,
        Font = "Roboto",
        TextXAlignment = "Left",
        TextYAlignment = "Center",
        TextTransparency = 0.3,
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        AutoLocalize = false,
        Size = UDim2.fromScale(1, 0.4),
        Text = "@" .. p1.OfflinePlayer.name,
        TextColor3 = ColorUtil.WHITE
    }, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 16
        })
    })
    t10[v25 + 1] = src.createElement(Empty, t11, t12)
    t8[v24 + 1] = src.createElement(Empty, t9, t10)

    local t16 = {
        LayoutOrder = 2,
        Size = UDim2.new(0.6, -12, 1, 0)
    }
    local t17 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Right",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 8)
        })
    }
    local v30 = #t17
    local t18 = {
        Size = UDim2.fromScale(0.25, 1)
    }
    local v31

    if DeviceUtil.isHoarceKat() then
        v31 = "100"
    else
        local v32 = EntityUtil:getEntity(OfflinePlayerUtil.getPlayer(p1.OfflinePlayer))

        if v32 ~= nil then
            v32 = v32:getMaxHealth()
        end

        v31 = tostring(v32)

        if v31 == nil then
            v31 = "nil"
        end
    end

    t18.Text = v31
    t18.NumbersOnly = true

    t18.OnFocusLost = function(p7) -- line: 316
        -- upvalues: p1 (copy), KnitClient (copy)
        local v33 = tonumber(p7)

        if v33 ~= 0 and v33 == v33 and v33 then
            local OfflinePlayer = p1.OfflinePlayer

            KnitClient.Controllers.CustomMatchController:setPlayerMaxHealth(OfflinePlayer, v33)
        end
    end

    t18.LayoutOrder = 1
    t17.Health = src.createElement(HostPanelTextBox, t18)

    if v8 then
        local t19 = {
            Size = UDim2.fromScale(0.25, 1),
            DefaultItem = v8.map[Team]
        }
        local v34 = v8.map[Team]

        if v34 ~= nil then
            v34 = v34.text
        end

        t19.PlaceholderText = if v34 == nil then "" else v34
        t19.Items = v8.dropDownItems

        t19.OnItemSelected = function(p8) -- line: 340
            -- upvalues: p1 (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
            local OfflinePlayer = p1.OfflinePlayer

            AudioManager:playAudio(GameSound.UI_CLICK)

            local v35 = KnitClient.Controllers.TeamController:getTeamById(p8)

            if v35 then
                KnitClient.Controllers.CustomMatchController:setPlayerTeam(OfflinePlayer, v35.name)
            end
        end

        t19.LayoutOrder = 2
        v8 = src.createElement(DropdownComponent, t19)
    end

    t17[v30 + 1] = v8
    t17[#t17 + 1] = src.createElement(MenuComponent, {
        ButtonText = "Actions",
        LayoutOrder = 3,
        Items = t2,
        Size = UDim2.new(0.25, 0, 1, 0)
    })
    t8[v24 + 2] = src.createElement(Empty, t16, t17)
    t6[v23 + 1] = src.createElement(Empty, t7, t8)

    return src.createFragment({
        HostPanelPlayerRow = src.createElement("Frame", t5, t6)
    })
end

return {
    HostPanelPlayerRow = src2.new(src)(v2)
}
