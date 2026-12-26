-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager, DeviceUtil, UIUtil = out.AudioCategory, out.AudioManager, out.DeviceUtil, out.UIUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local sounds = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "sounds")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local anvilAmmo = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "survival", "anvil").anvilAmmo
local getAnvilEnchant = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "survival", "anvil-enchant").getAnvilEnchant
local SurvivalConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "survival", "survival-constants").SurvivalConstants
local t1 = {
    Common = Color3.fromRGB(190, 211, 229),
    Rare = Color3.fromRGB(86, 194, 255),
    Epic = Color3.fromRGB(207, 143, 255),
    Legendary = Color3.fromRGB(255, 202, 66)
}
local v1 = Color3.fromRGB(255, 255, 255)
local v2 = Color3.fromRGB(20, 24, 41)
local t2 = {
    damage = BedwarsImageId.STAT_UPGRADE_DAMAGE,
    sword = BedwarsImageId.SWORD_ICON,
    projectile = BedwarsImageId.BOW_ARROW_ICON_SOLID,
    health = BedwarsImageId.HEART,
    defense = BedwarsImageId.SHIELD,
    lifesteal = BedwarsImageId.LIFE_STEAL_ELEMENT,
    crit = BedwarsImageId.CRITICAL_STRIKE_ENCHANT,
    critDamage = BedwarsImageId.CARD_CRITICAL_HIT,
    healing = BedwarsImageId.OWL_HEAL,
    speed = BedwarsImageId.CARD_SPEED,
    regen = BedwarsImageId.RAPID_REGEN_ELEMENT
}
local image = getItemMeta(ItemType.IRON).image

t2.income = if image == nil then images.blocks.lucky_block.icon else image
t2.lifeOnKill = BedwarsImageId.INFECTED_HEALTH
t2.shield = BedwarsImageId.SHIELD_GEN_ELEMENT
t2.elite = BedwarsImageId.CROSSED_SWORDS
t2.thorns = BedwarsImageId.KNOCKBACK_STRIKE

local function describe(p1) -- line: 52
    -- upvalues: images (copy), getItemMeta (copy), ItemType (copy), anvilAmmo (copy), getAnvilEnchant (copy), SurvivalConstants (copy), t2 (copy)
    local reward, rarity = p1.reward, p1.rarity

    if reward.kind == "stat" then
        local title, previous, amount, unit = reward.title, reward.previous, reward.amount, reward.unit

        return {
            title = title,
            icon = t2[reward.stat],
            detail = "+" .. tostring(amount) .. unit .. "     •     " .. tostring(previous) .. " → " .. tostring(previous + amount) .. unit
        }
    end

    if reward.kind == "enchant" then
        local v6 = getAnvilEnchant(reward.enchant)

        return {
            title = v6.name .. " Enchant",
            icon = v6.image,
            detail = "Gain " .. v6.name .. " Enchant, " .. (rarity == "Rare" and "lost upon death." or "FOREVER!")
        }
    end

    local v7 = getItemMeta(reward.item)
    local image = v7.image

    if image == nil then
        image = images.blocks.lucky_block.icon
    end

    if reward.kind == "stash" then
        return {
            title = v7.displayName .. " Stash",
            icon = image,
            detail = "Gain " .. tostring(reward.amount) .. " " .. v7.displayName .. " immediately."
        }
    end

    if reward.item == ItemType.WEB_LAUNCHER then
        return {
            title = v7.displayName,
            icon = image,
            detail = "Stun penguins for " .. tostring(SurvivalConstants.WEB_STUN_SECONDS) .. "s (King Penguin: " .. tostring(SurvivalConstants.KING_WEB_STUN_SECONDS) .. "s). Keep upon death."
        }
    end

    local v9 = anvilAmmo[reward.item]
    local v10 = if v9 then " and " .. tostring(v9.initial) .. " " .. v9.name .. ". Unlock " .. v9.name .. " in the Item Shop" else ""

    return {
        title = v7.displayName,
        icon = image,
        detail = "Gain " .. v7.displayName .. v10 .. ". Keep upon death."
    }
end

local function v11(p2, p3) -- line: 104
    -- upvalues: AudioCategory (copy), AudioManager (copy), DeviceUtil (copy), UIUtil (copy), src (copy), TweenService (copy), images (copy), sounds (copy), GameSound (copy), t1 (copy), v1 (copy), v2 (copy), describe (copy)
    local card, index, animate, choose = p2.card, p2.index, p2.animate, p2.choose
    local useState, useEffect = p3.useState, p3.useEffect
    local v12, v13 = useState(false)
    local v14, v15 = useState(not animate)
    local v16 = describe(card)
    local title, detail, icon = v16.title, v16.detail, v16.icon
    local v17 = t1[card.rarity]
    local v18 = card.rarity == "Legendary"
    local v19 = src.createRef()
    local v20 = src.createRef()

    useEffect(function() -- line: 121
        -- upvalues: index (copy), animate (copy), v15 (copy), v20 (copy), v18 (copy), AudioCategory (copy), AudioManager (copy), DeviceUtil (copy), UIUtil (copy), sounds (copy), GameSound (copy)
        local v21 = v20:getValue()

        if v21 then
            if animate then
                local v22 = UIUtil:setContainerTransparency(v21, 1, {
                    onCleanUpTweenInfo = TweenInfo.new(0.3)
                })
                local v23 = true
                local v24 = task.delay(index * 0.33, function() -- line: 139
                    -- upvalues: v21 (copy), v22 (copy), v23 (ref), index (copy), v15 (copy), v18 (copy), AudioCategory (copy), AudioManager (copy), DeviceUtil (copy), UIUtil (copy), sounds (copy), GameSound (copy)
                    v23 = false
                    v15(true)
                    v22:DoCleaning()
                    AudioManager:playAudio(if v18 then GameSound.LUCKY_BOX_REVEAL_LEGENDARY else sounds.kits.mage.whim_cast_base_2, {
                        playbackSpeedMultiplier = if v18 then 1 else 1 + index * 0.3,
                        category = AudioCategory.UI
                    })

                    if index == 0 and DeviceUtil.isGamepadControls() then
                        UIUtil:selectGui(v21)
                    end
                end)

                return function() -- line: 149
                    -- upvalues: v23 (ref), v24 (copy)
                    if v23 then
                        task.cancel(v24)
                    end
                end
            end

            if index == 0 and DeviceUtil.isGamepadControls() then
                UIUtil:selectGui(v21)
            end
        end

        return nil
    end, {})
    useEffect(function() -- line: 155
        -- upvalues: v19 (copy), TweenService (copy)
        local v26 = v19:getValue()

        if not v26 then
            return
        end

        local v27 = TweenService:Create(v26, TweenInfo.new(2, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {
            Rotation = 360
        })

        v27:Play()

        return function() -- line: 162
            -- upvalues: v27 (copy)
            return v27:Cancel()
        end
    end, {})

    local t8 = {
        [src.Ref] = v20,
        Visible = v14,
        Position = UDim2.fromScale(0, 0.14 + index * 0.26),
        Size = UDim2.fromScale(1, 0.235),
        AutoButtonColor = false,
        BackgroundColor3 = v1,
        BorderSizePixel = 0,
        [src.Event.Activated] = choose,
        [src.Event.MouseEnter] = function() -- line: 176
            -- upvalues: v13 (copy), AudioManager (copy), GameSound (copy)
            v13(true)
            AudioManager:playAudio(GameSound.UI_HOVER)
        end,
        [src.Event.MouseLeave] = function() -- line: 180
            -- upvalues: v13 (copy)
            return v13(false)
        end,
        [src.Event.SelectionGained] = function() -- line: 183
            -- upvalues: v13 (copy)
            return v13(true)
        end,
        [src.Event.SelectionLost] = function() -- line: 186
            -- upvalues: v13 (copy)
            return v13(false)
        end
    }
    local t10 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.09, 0)
        }),
        src.createElement("UIGradient", {
            Rotation = 18,
            Color = ColorSequence.new(v17:Lerp(v2, v12 and 0.36 or 0.59), v2)
        })
    }
    local v29 = #t10
    local t11 = {
        Thickness = if v12 then 4 elseif v18 then 3 else 1.5,
        Color = if v18 then v1 else v17,
        Transparency = (v12 or v18) and 0 or 0.42
    }
    local t12 = {}
    local v30 = #t12
    local v31 = v18 and src.createElement("UIGradient", {
        [src.Ref] = v19,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(248, 144, 19)),
            ColorSequenceKeypoint.new(0.45, v17),
            ColorSequenceKeypoint.new(0.55, v1),
            ColorSequenceKeypoint.new(1, v17)
        })
    })

    if v31 then
        t12[v30 + 1] = v31
    end

    t10[v29 + 1] = src.createElement("UIStroke", t11, t12)
    t10[v29 + 2] = src.createElement("ImageLabel", {
        BackgroundTransparency = 1,
        ScaleType = "Fit",
        Size = UDim2.fromScale(0.21, 0.95),
        Position = UDim2.fromScale(0.012, 0.025),
        Image = images.ui.common.icons.crystal_base,
        ImageColor3 = v17
    }, {
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            ScaleType = "Fit",
            Position = UDim2.fromScale(0.16, 0.16),
            Size = UDim2.fromScale(0.68, 0.68),
            Image = icon
        })
    })
    t10[v29 + 3] = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextXAlignment = "Left",
        Font = "GothamBold",
        TextScaled = true,
        Position = UDim2.fromScale(0.24, 0.12),
        Size = UDim2.fromScale(0.49, 0.29),
        TextColor3 = v1,
        Text = title
    })
    t10[v29 + 4] = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextXAlignment = "Right",
        Font = "GothamBold",
        TextScaled = true,
        Position = UDim2.fromScale(0.735, 0.15),
        Size = UDim2.fromScale(0.23, 0.2),
        TextColor3 = v17,
        Text = string.upper(card.rarity)
    })
    t10[v29 + 5] = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextXAlignment = "Left",
        Font = "GothamMedium",
        TextScaled = true,
        TextWrapped = true,
        Position = UDim2.fromScale(0.24, 0.46),
        Size = UDim2.fromScale(0.72, 0.42),
        TextColor3 = v1,
        Text = detail
    }, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 19
        })
    })

    return src.createElement("ImageButton", t8, t10)
end

local v32 = src2.new(src)(v11)

local function v33(p4, p5) -- line: 269
    -- upvalues: src (copy), getItemMeta (copy), ItemType (copy), t1 (copy), v1 (copy), v2 (copy), v32 (copy)
    local offer, onSelect = p4.offer, p4.onSelect
    local initial, initial2 = p5.useState("initial")
    local v34 = if offer.emerald then ItemType.SURVIVAL_EMERALD_ANVIL else ItemType.SURVIVAL_IRON_ANVIL
    local v35

    if initial == "hidden" then
        v35 = src.createElement("TextButton", {
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.fromScale(0.98, 0.35),
            Size = UDim2.fromOffset(148, 40),
            Text = "Choose upgrade",
            TextColor3 = v1,
            BackgroundColor3 = v2,
            Font = "GothamBold",
            TextSize = 14,
            [src.Event.Activated] = function() -- line: 286
                -- upvalues: initial2 (copy)
                return initial2("reopened")
            end
        }, {
            src.createElement("UICorner"),
            src.createElement("UIStroke", {
                ApplyStrokeMode = "Border",
                Thickness = 2,
                Color = t1.Legendary
            })
        })
    else
        local t14 = {
            Text = "",
            Modal = true,
            AutoButtonColor = false,
            BackgroundTransparency = 0.32,
            BackgroundColor3 = Color3.fromRGB(4, 7, 17),
            Size = UDim2.fromScale(1, 1)
        }
        local t15 = {}
        local v36 = #t15
        local cards = offer.cards

        local function v37(p6, p7) -- line: 309
            -- upvalues: onSelect (copy), initial (copy), src (copy), v32 (copy)
            return src.createFragment({
                [tostring(p7)] = src.createElement(v32, {
                    index = p7,
                    animate = initial == "initial",
                    card = p6,
                    choose = function() -- choose | line: 315
                        -- upvalues: p7 (copy), onSelect (copy)
                        return onSelect(p7)
                    end
                })
            })
        end

        local v40 = table.create(#cards)

        for v41, v42 in cards do
            v40[v41] = v37(v42, v41 - 1, cards)
        end

        local t18 = {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.94, 0.93)
        }
        local t20 = {
            src.createElement("UISizeConstraint", {
                MaxSize = Vector2.new(650, 580)
            }),
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1.22
            }),
            src.createElement("TextLabel", {
                TextScaled = true,
                BackgroundTransparency = 1,
                Font = "GothamBlack",
                Text = string.upper(getItemMeta(v34).displayName),
                TextColor3 = if offer.emerald then Color3.fromRGB(100, 245, 183) else v1,
                Size = UDim2.fromScale(1, 0.07)
            }),
            src.createElement("TextLabel", {
                Text = "Choose one upgrade",
                TextScaled = true,
                BackgroundTransparency = 1,
                Font = "GothamMedium",
                TextColor3 = v1,
                Size = UDim2.fromScale(1, 0.04),
                Position = UDim2.fromScale(0, 0.075)
            })
        }
        local v45 = #t20

        for v46, v47 in v40 do
            t20[v45 + v46] = v47
        end

        t20[#t20 + 1] = src.createElement("TextButton", {
            Text = "Choose later",
            Font = "GothamBold",
            TextScaled = true,
            TextColor3 = v1,
            BackgroundColor3 = v2,
            Size = UDim2.fromScale(0.32, 0.076),
            Position = UDim2.fromScale(0.34, 0.924),
            [src.Event.Activated] = function() -- line: 371
                -- upvalues: initial2 (copy)
                return initial2("hidden")
            end
        }, {
            src.createElement("UICorner"),
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 17
            })
        })
        t15[v36 + 1] = src.createElement("Frame", t18, t20)
        v35 = src.createElement("TextButton", t14, t15)
    end

    local t22 = {
        ResetOnSpawn = false,
        DisplayOrder = 70,
        ZIndexBehavior = "Sibling"
    }
    local t23 = {}

    t23[#t23 + 1] = v35

    return src.createElement("ScreenGui", t22, t23)
end

return {
    anvilIcons = t2,
    AnvilPicker = src2.new(src)(v33)
}
