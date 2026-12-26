-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, UIUtil = out.DeviceUtil, out.UIUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local WizardAbilityButton = RuntimeLib.import(script, script.Parent, "wizard-ability-button").WizardAbilityButton

local function v1(p1, p2) -- line: 11
    -- upvalues: Flamework (copy), DeviceUtil (copy), UIUtil (copy), src (copy), BedwarsImageId (copy), WizardAbilityButton (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = DeviceUtil.isMobileControls() or DeviceUtil.isSmallScreen()
    local ItemPrimary = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):getActionKeycodes("ItemPrimary")

    if ItemPrimary ~= nil then
        ItemPrimary = ItemPrimary[1].Name
    end

    local ItemSecondary = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):getActionKeycodes("ItemSecondary")

    if ItemSecondary ~= nil then
        ItemSecondary = ItemSecondary[1].Name
    end

    local v3 = src.createRef()

    useEffect(function() -- line: 26
        -- upvalues: v3 (copy)
        local v4 = v3:getValue()

        if not v4 then
            return nil
        end

        v4:SetAttribute("ActionBarLayoutOrder", 1000)
    end, {})

    local function v5(p3) -- line: 34
        -- upvalues: v2 (copy), src (copy)
        local t1 = {
            BorderSizePixel = 0,
            BackgroundTransparency = 0,
            Size = UDim2.new(0, 30, 0.3, 0),
            Position = UDim2.fromScale(0.5, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = Color3.fromRGB(46, 46, 46)
        }
        local t2 = {}
        local v6 = #t2
        local v7 = p3.AspectRatio ~= nil and src.createElement("UIAspectRatioConstraint", {
            AspectRatio = p3.AspectRatio
        })

        if v7 then
            t2[v6 + 1] = v7
        end

        local v8 = #t2

        t2[v8 + 1] = src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        })

        local v9 = v8 + 2

        if v2 then
            t2[v9] = src.createElement("ImageLabel", {
                SizeConstraint = "RelativeYY",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Image = p3.MobileImage,
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.fromScale(1, 1),
                ScaleType = Enum.ScaleType.Fit
            })
        else
            t2[v9] = src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                TextScaled = true,
                RichText = true,
                Size = UDim2.fromScale(0.8, 0.7),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Text = "<b>" .. tostring(p3.Hotkey) .. "</b>",
                Font = Enum.Font.Roboto,
                TextColor3 = Color3.fromRGB(255, 255, 255)
            })
        end

        return src.createFragment({
            HotkeyComponent = src.createElement("Frame", t1, t2)
        })
    end

    local t4 = {
        Size = if v2 then UDim2.fromScale(0.25, 0.135) else UDim2.fromScale(1, 0.07),
        Position = if v2 then UDim2.fromScale(0.275, 0.75) else UIUtil:getActionBarPosition(),
        AnchorPoint = Vector2.new(0.5, 1),
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        [src.Ref] = v3
    }
    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.01, 0)
        })
    }
    local v10 = #t5
    local t6 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 0.5,
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    }
    local t7 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = #p1.Abilities * 0.8
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        })
    }
    local v11 = #t7
    local Abilities = p1.Abilities
    local v13 = table.create(#Abilities)

    for v14, v15 in Abilities do
        local _ = v14 - 1

        v13[v14] = src.createElement(WizardAbilityButton, {
            extra = false,
            ChangeAbility = p1.ChangeAbility,
            activeAbility = p1.activeAbility,
            ability = v15
        })
    end

    local t8 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.8, 0.8),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t9 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.05, 0)
        })
    }
    local v16 = #t9

    for v17, v18 in v13 do
        t9[v16 + v17] = v18
    end

    t7.AbilityButtons = src.createElement("Frame", t8, t9)

    local v19 = #p1.Abilities > 1 and src.createElement(v5, {
        Hotkey = ItemPrimary,
        MobileImage = BedwarsImageId.SWAP_MOBILE
    })

    if v19 then
        t7[v11 + 1] = v19
    end

    t5.SwapAbilitiesContainer = src.createElement("Frame", t6, t7)

    local ExtraAbilities = p1.ExtraAbilities

    local function v20(p4, _) -- line: 160
        -- upvalues: p1 (copy), ItemSecondary (ref), v5 (copy), src (copy), BedwarsImageId (copy), WizardAbilityButton (copy)
        return src.createFragment({
            ExtraAbilitiesContainer = src.createElement("Frame", {
                BorderSizePixel = 0,
                BackgroundTransparency = 0.5,
                LayoutOrder = 2,
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = #p1.ExtraAbilities * 0.8
                }),
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 6)
                }),
                AbilityButtons = src.createElement("Frame", {
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(0.8, 0.8),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5)
                }, {
                    src.createElement("UIListLayout", {
                        FillDirection = Enum.FillDirection.Horizontal,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0.05, 0)
                    }),
                    src.createElement(WizardAbilityButton, {
                        extra = true,
                        ChangeAbility = p1.ChangeAbility,
                        activeAbility = p1.activeAbility,
                        ability = p4
                    })
                }),
                src.createElement(v5, {
                    AspectRatio = 1,
                    Hotkey = ItemSecondary,
                    MobileImage = BedwarsImageId.TOUCH
                })
            })
        })
    end

    local v23 = table.create(#ExtraAbilities)

    for v24, v25 in ExtraAbilities do
        v23[v24] = v20(v25, v24 - 1, ExtraAbilities)
    end

    for v26, v27 in v23 do
        t5[v10 + v26] = v27
    end

    return src.createFragment({
        WizardAbilityBar = src.createElement("Frame", t4, t5)
    })
end

return {
    WizardAbilityBarCore = src2.new(src)(v1)
}
