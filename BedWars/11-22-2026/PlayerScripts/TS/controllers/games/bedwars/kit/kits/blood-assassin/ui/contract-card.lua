-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, Workspace = services.Players, services.Workspace
local BedwarsClassMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "class", "bedwars-class-meta").BedwarsClassMeta
local BloodAssassinUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "blood-assassin", "blood-assassin-util").BloodAssassinUtil
local BloodUpgradeMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "blood-assassin", "blood-upgrade-meta").BloodUpgradeMeta
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1, p2) -- line: 20
    -- upvalues: ColorUtil (copy), Empty (copy), KnitClient (copy), Maid (copy), src (copy), Players (copy), Workspace (copy), BedwarsClassMeta (copy), BloodAssassinUtil (copy), BloodUpgradeMeta (copy), getItemMeta (copy), ItemType (copy), GamePlayerUtil (copy), images (copy)
    local useEffect, useState = p2.useEffect, p2.useState
    local image = getItemMeta(ItemType.WOOD_SWORD).image

    if image == nil then
        image = ""
    end

    local v2

    if p1.ContractInfo.rewardExplanation.assassin then
        v2 = images.kits.blood_assassin.abilities.blood_assassin_ability_icon
    else
        local kitClass = p1.ContractInfo.rewardExplanation.kitClass

        if kitClass ~= 0 and kitClass == kitClass and kitClass then
            v2 = BedwarsClassMeta[p1.ContractInfo.rewardExplanation.kitClass].imageId
        elseif p1.ContractInfo.rewardExplanation.gear then
            local image = getItemMeta(p1.ContractInfo.rewardExplanation.gear).image

            if image == nil then
                image = ""
            end

            v2 = image
        else
            v2 = image
        end
    end

    local v3 = if p1.ContractInfo.target == nil then nil else KnitClient.Controllers.TeamController:getPlayerTeam(p1.ContractInfo.target)
    local v4 = BloodUpgradeMeta[p1.ContractInfo.rewardUpgrade]
    local v5, v6 = useState("0 blocks away")
    local _math = math
    local activationTime = p1.ContractInfo.activationTime

    if activationTime == nil then
        activationTime = Workspace:GetServerTimeNow()
    end

    local v7 = activationTime + BloodAssassinUtil.ABANDON_TIME_SEC - Workspace:GetServerTimeNow()
    local v8, v9 = useState((_math.round(v7)))

    useEffect(function() -- line: 51
        -- upvalues: p1 (copy), v6 (copy), v9 (copy), Maid (copy), Players (copy), Workspace (copy), BloodAssassinUtil (copy)
        local v10 = Maid.new()
        local v11 = true

        task.spawn(function() -- line: 54
            -- upvalues: v11 (ref), p1 (copy), v6 (copy), v9 (copy), Players (copy), Workspace (copy), BloodAssassinUtil (copy)
            while true do
                local v12 = task.wait(0.1)

                if v12 ~= 0 and v12 == v12 then
                    v12 = v12 and v11
                end

                local _math, _math2, activationTime, v13

                if v12 == 0 then
                    v13 = true
                elseif v12 == v12 and v12 then
                    _math = math
                    _math2 = math
                    activationTime = p1.ContractInfo.activationTime

                    if activationTime == nil then
                        activationTime = Workspace:GetServerTimeNow()
                    end

                    v13 = false
                else
                    v13 = true
                end

                if v13 then
                    break
                end

                local v14 = activationTime + BloodAssassinUtil.ABANDON_TIME_SEC - Workspace:GetServerTimeNow()
                local v15 = _math2.round(v14)

                v9((_math.max(0, v15)))

                if p1.ContractInfo.target then
                    if p1.ContractInfo.target.Parent == Players then
                        local Character = p1.ContractInfo.target.Character
                        local LocalPlayer = Players.LocalPlayer

                        if LocalPlayer ~= nil then
                            LocalPlayer = LocalPlayer.Character
                        end

                        local v16 = not (if Character == nil then Character else Character.PrimaryPart)

                        if not v16 then
                            v16 = not (if LocalPlayer == nil then LocalPlayer else LocalPlayer.PrimaryPart)
                        end

                        if v16 then
                            v6("respawning")
                        else
                            local _math = math
                            local v17 = (LocalPlayer.PrimaryPart.Position - Character.PrimaryPart.Position).Magnitude / 3

                            v6(tostring((_math.floor(v17))) .. " blocks away")
                        end
                    else
                        v6("0 blocks away")
                    end
                end
            end
        end)

        return function() -- line: 105
            -- upvalues: v10 (copy), v11 (ref)
            v11 = false
            v10:DoCleaning()
        end
    end, {})

    local t1 = {
        BackgroundTransparency = 0.4,
        Size = p1.Size,
        BackgroundColor3 = ColorUtil.BLACK,
        LayoutOrder = p1.LayoutOrder
    }
    local t2 = {}
    local v19 = #t2
    local v20 = v4.perk == true and src.createElement("UIStroke", {
        Color = ColorUtil.WHITE
    }, {
        src.createElement("UIGradient", {
            Rotation = -88,
            Color = ColorSequence.new(ColorUtil.hexColor(15360512), ColorUtil.hexColor(16766464))
        })
    })

    if v20 then
        t2[v19 + 1] = v20
    end

    local v21 = #t2

    t2[v21 + 1] = src.createElement("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0.01592356687898089, 0)
    })
    t2[v21 + 2] = src.createElement("ImageLabel", {
        LayoutOrder = 0,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.09554140127388536, 0.7605633802816901),
        Image = v2
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })

    local t3 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(0.2760084925690021, 0.7605633802816901)
    }
    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.035211267605633804, 0)
        }),
        src.createElement("TextLabel", {
            LayoutOrder = 0,
            TextScaled = true,
            BackgroundTransparency = 1,
            AutoLocalize = false,
            Text = if p1.ContractInfo.target then GamePlayerUtil.getGamePlayer(p1.ContractInfo.target):getDisplayName() else "spleenhook",
            Size = UDim2.fromScale(1, 0.37037037037037035),
            Font = Enum.Font.ArialBold,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextColor3 = ColorUtil.WHITE
        })
    }
    local v23 = #t5
    local v24 = v3 and src.createElement("TextLabel", {
        LayoutOrder = 1,
        TextScaled = true,
        BackgroundTransparency = 1,
        Text = string.upper(v3.name) .. " TEAM",
        Size = UDim2.fromScale(1, 0.23148148148148148),
        Font = Enum.Font.ArialBold,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextColor3 = v3.color
    })

    if v24 then
        t5[v23 + 1] = v24
    end

    t5[#t5 + 1] = src.createElement("TextLabel", {
        LayoutOrder = 2,
        TextScaled = true,
        BackgroundTransparency = 1,
        Text = v5,
        Size = UDim2.fromScale(1, 0.23148148148148148),
        Font = Enum.Font.ArialBold,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextColor3 = ColorUtil.hexColor(9408399)
    })
    t2[v21 + 3] = src.createElement(Empty, t3, t5)

    local t6 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.3184713375796178, 0.7605633802816901)
    }
    local t7 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.035211267605633804, 0)
        })
    }
    local v25 = #t7
    local t8 = {
        LayoutOrder = 0,
        TextScaled = true,
        BackgroundTransparency = 1,
        Text = string.upper(v4.display),
        Size = UDim2.fromScale(1, 0.37037037037037035),
        Font = Enum.Font.ArialBold,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextColor3 = if v4.perk then ColorUtil.WHITE else ColorUtil.hexColor(13158600)
    }
    local t9 = {}
    local v26 = #t9
    local v27 = v4.perk == true and src.createElement("UIGradient", {
        Rotation = -88,
        Color = ColorSequence.new(ColorUtil.hexColor(15360512), ColorUtil.hexColor(16766464))
    })

    if v27 then
        t9[v26 + 1] = v27
    end

    t7[v25 + 1] = src.createElement("TextLabel", t8, t9)
    t7[v25 + 2] = src.createElement("TextLabel", {
        LayoutOrder = 1,
        BackgroundTransparency = 1,
        TextWrap = true,
        Text = v4.description(p1.ContractInfo.rewardValue),
        Size = UDim2.fromScale(1, 0.7037037037037037),
        Font = Enum.Font.ArialBold,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        TextColor3 = ColorUtil.WHITE,
        TextSize = p1.DescriptionTextSize
    })
    t2[v21 + 4] = src.createElement(Empty, t6, t7)
    t2[v21 + 5] = src.createElement(Empty, {
        LayoutOrder = 3,
        Size = UDim2.fromScale(0, 1)
    })
    t2[v21 + 6] = src.createElement("ImageButton", {
        LayoutOrder = 4,
        Size = UDim2.fromScale(0.22823779193205945, 0.5),
        BackgroundColor3 = ColorUtil.WHITE,
        [src.Event.MouseButton1Click] = function() -- line: 251
            -- upvalues: p1 (copy), v8 (copy), KnitClient (copy)
            if p1.ActiveContract then
                if v8 == 0 then
                    KnitClient.Controllers.BloodAssassinController:updateActiveContract(nil, true)
                end

                return nil
            end

            KnitClient.Controllers.BloodAssassinController:updateActiveContract(p1.ContractInfo, true)
        end
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }),
        src.createElement("UIGradient", {
            Rotation = -45,
            Color = if not (p1.ActiveContract and v8 > 0) then ColorSequence.new(ColorUtil.hexColor(16727614), ColorUtil.hexColor(15278112)) else ColorSequence.new(ColorUtil.hexColor(2105636))
        }),
        src.createElement("TextLabel", {
            RichText = true,
            TextScaled = true,
            BackgroundTransparency = 1,
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromScale(1, 0.45),
            Text = "<b>" .. (if not p1.ActiveContract then "ACCEPT" elseif v8 == 0 then "DROP" else "DROP " .. tostring(v8) .. "s") .. "</b>",
            Font = Enum.Font.JosefinSans,
            TextColor3 = ColorUtil.WHITE
        })
    })

    return src.createElement("Frame", t1, t2)
end

return {
    ContractCard = src2.new(src)(v1)
}
