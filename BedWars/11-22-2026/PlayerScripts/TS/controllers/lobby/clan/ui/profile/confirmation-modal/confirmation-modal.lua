-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ButtonComponent, ColorUtil, DeviceUtil, Empty = out.ButtonComponent, out.ColorUtil, out.DeviceUtil, out.Empty
local AudioManager, UIUtil = out.AudioManager, out.UIUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local GuiService, UserInputService = services.GuiService, services.UserInputService
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 19
    -- upvalues: Flamework (copy), ButtonComponent (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), AudioManager (copy), UIUtil (copy), src (copy), GuiService (copy), UserInputService (copy), BedwarsAppIds (copy), GameSound (copy), Theme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(false)
    local v4 = src.createRef()
    local v5 = src.createRef()
    local v6 = "ConfirmationModalGroup_" .. p1.Title

    useEffect(function() -- line: 27
        -- upvalues: p1 (copy), v4 (copy), v5 (copy), v6 (copy), AudioManager (copy), UIUtil (copy), GuiService (copy), UserInputService (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.UI_OPEN_2)

        if UserInputService.GamepadEnabled then
            UIUtil:selectGui(v5:getValue())
            GuiService:AddSelectionParent(v6, v4:getValue())
        end

        return function() -- line: 33
            -- upvalues: p1 (copy), v6 (copy), AudioManager (copy), UIUtil (copy), GuiService (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLOSE_2)
            GuiService:RemoveSelectionGroup(v6)

            if p1.PreviouslySelected then
                UIUtil:selectGui(p1.PreviouslySelected)
            end
        end
    end, {})

    local t1 = {
        Size = UDim2.new(DeviceUtil.isSmallScreen() and 0.5 or 0.3, 0, 0, 300),
        AutomaticSize = "Y",
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = Theme.backgroundPrimary,
        BorderSizePixel = 0,
        Selectable = false,
        AutoButtonColor = false,
        Active = true,
        Modal = true,
        [src.Ref] = v4
    }
    local t3 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.03, 0)
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.08, 0),
            PaddingBottom = UDim.new(0.08, 0),
            PaddingLeft = UDim.new(DeviceUtil.isSmallScreen() and 0.08 or 0.05, 0),
            PaddingRight = UDim.new(DeviceUtil.isSmallScreen() and 0.08 or 0.05, 0)
        })
    }
    local v8 = #t3
    local v9 = p1.Body ~= nil

    if v9 then
        local t4 = {
            AutomaticSize = "Y",
            TextScaled = true,
            RichText = true,
            Font = "Roboto",
            BackgroundTransparency = 1,
            TextXAlignment = "Center",
            TextTransparency = 0.3,
            LayoutOrder = 1,
            Size = UDim2.new(1, 0, 0, 36),
            Text = p1.Body,
            TextColor3 = ColorUtil.WHITE
        }
        local TextBodyProps = p1.TextBodyProps

        if TextBodyProps then
            for v10, v11 in TextBodyProps do
                t4[v10] = v11
            end
        end

        v9 = src.createElement("TextLabel", t4, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 20
            })
        })
    end

    local t5 = {
        AutomaticSize = "Y",
        Size = UDim2.new(1, 0, 0, 50)
    }
    local t6 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            HorizontalAlignment = "Center",
            Padding = UDim.new(0.1, 0)
        }),
        src.createElement("TextLabel", {
            AutomaticSize = "XY",
            SizeConstraint = "RelativeXY",
            TextScaled = true,
            RichText = true,
            Font = "Roboto",
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.new(1, 0, 0, 24),
            Text = "<b>" .. p1.Title .. "</b>",
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 24
            })
        })
    }
    local v12 = #t6

    if v9 then
        t6[v12 + 1] = v9
    end

    t3[v8 + 1] = src.createElement(Empty, t5, t6)

    local v13 = not p1.HideSecondaryBtn

    if v13 then
        local t7 = {
            TextSize = 18,
            Size = UDim2.new(0.3, 0, 0, 40),
            Text = "Cancel",
            BackgroundColor3 = Theme.backgroundPrimary,
            OnClick = function() -- OnClick | line: 133
                -- upvalues: p1 (copy), Flamework (copy), AudioManager (copy), BedwarsAppIds (copy), GameSound (copy)
                AudioManager:playAudio(GameSound.UI_CLICK)

                local OnSecondaryBtnClick = p1.OnSecondaryBtnClick

                if OnSecondaryBtnClick ~= nil then
                    OnSecondaryBtnClick()
                end

                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.CONFIRMATION_MODAL)
            end,
            Selectable = true,
            LayoutOrder = 1,
            [src.Ref] = v5
        }
        local SecondaryBtnProps = p1.SecondaryBtnProps

        if SecondaryBtnProps then
            for v14, v15 in SecondaryBtnProps do
                t7[v14] = v15
            end
        end

        v13 = src.createFragment({
            SecondaryButton = src.createElement(ButtonComponent, t7)
        })
    end

    local t8 = {
        LayoutOrder = 4,
        Position = UDim2.fromScale(0.5, 1),
        AnchorPoint = Vector2.new(0.5, 1),
        Size = UDim2.new(1, 0, 0, 40)
    }
    local t9 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.05, 0)
        })
    }
    local v16 = #t9

    if v13 then
        t9[v16 + 1] = v13
    end

    local v17 = #t9
    local t10 = {
        TextSize = 18,
        Text = "Accept",
        Selectable = true,
        LayoutOrder = 2,
        Size = UDim2.new(0.3, 0, 0, 40),
        BackgroundColor3 = Theme.backgroundSuccess,
        OnClick = function() -- OnClick | line: 180
            -- upvalues: p1 (copy), v3 (copy), Flamework (copy), AudioManager (copy), BedwarsAppIds (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLICK)
            p1.OnPrimaryBtnClick(v3)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.CONFIRMATION_MODAL)
        end,
        Loading = v2
    }
    local PrimaryBtnProps = p1.PrimaryBtnProps

    if PrimaryBtnProps then
        for v18, v19 in PrimaryBtnProps do
            t10[v18] = v19
        end
    end

    t9.PrimaryButton = src.createElement(ButtonComponent, t10)

    local AdditionalButtons = p1.AdditionalButtons

    if AdditionalButtons ~= nil then
        local function v20(p3, p4) -- line: 198
            -- upvalues: Flamework (copy), ButtonComponent (copy), AudioManager (copy), src (copy), BedwarsAppIds (copy), GameSound (copy), Theme (copy)
            local t11 = {
                TextSize = 18,
                Text = "",
                Selectable = true,
                Size = UDim2.new(0.3, 0, 0, 40),
                BackgroundColor3 = Theme.backgroundPrimary,
                OnClick = function() -- OnClick | line: 204
                    -- upvalues: p3 (copy), Flamework (copy), AudioManager (copy), BedwarsAppIds (copy), GameSound (copy)
                    AudioManager:playAudio(GameSound.UI_CLICK)

                    if p3.onClick() then
                        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.CONFIRMATION_MODAL)
                    end
                end,
                LayoutOrder = p4 + 3
            }

            for v21, v22 in p3.buttonProps do
                t11[v21] = v22
            end

            local t12 = {}
            local v23 = #t12

            for v24, v25 in p3.childElements do
                t12[v23 + v24] = v25
            end

            return src.createElement(ButtonComponent, t11, t12)
        end

        local v26 = table.create(#AdditionalButtons)

        for v27, v28 in AdditionalButtons do
            v26[v27] = v20(v28, v27 - 1, AdditionalButtons)
        end

        AdditionalButtons = v26
    end

    if AdditionalButtons then
        for v29, v30 in AdditionalButtons do
            t9[v17 + v29] = v30
        end
    end

    t3.ActionButtons = src.createElement(Empty, t8, t9)

    return src.createElement("ImageButton", t1, t3)
end

return {
    ConfirmationModal = src2.new(src)(v1)
}
