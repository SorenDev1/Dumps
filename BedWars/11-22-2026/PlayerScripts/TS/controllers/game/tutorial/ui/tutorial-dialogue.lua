-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out", "shared", "util", "color-util").ColorUtil
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out", "shared", "util", "device-util").DeviceUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContextActionService, UserInputService = services.ContextActionService, services.UserInputService
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local v1 = if DeviceUtil.isGamepadControls() then Enum.KeyCode.ButtonX else Enum.KeyCode.V

local function v2(p1, p2) -- line: 18
    -- upvalues: RuntimeLib (copy), AudioCategory (copy), AudioManager (copy), ColorUtil (copy), DeviceUtil (copy), KnitClient (copy), src (copy), ContextActionService (copy), UserInputService (copy), BedwarsImageId (copy), default (copy), Theme (copy), v1 (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3 = src.createRef()
    local v4 = src.createRef()
    local v5, v6 = useState(if DeviceUtil.isHoarceKat() then 1 else 0)
    local v7 = DeviceUtil.isSmallScreen()
    local v8 = if v7 then 1.25 else 0.6
    local v9 = false
    local v10, advanceDialogue

    useEffect(function() -- line: 28
        -- upvalues: p1 (copy), v3 (copy), v5 (copy), v10 (ref), advanceDialogue (ref), ContextActionService (copy), UserInputService (copy)
        v10(v3, p1.Dialogue[v5 + 1], 0.01, p1.TalkSound)
        ContextActionService:BindAction("advance_dialogue", function(_, p4, _) -- line: 30
            -- upvalues: advanceDialogue (ref)
            if p4 == Enum.UserInputState.Begin then
                advanceDialogue()
            end
        end, false, Enum.KeyCode.V)

        local connection = UserInputService.InputBegan:Connect(function(p6) -- line: 35
            -- upvalues: advanceDialogue (ref)
            if p6.KeyCode == Enum.KeyCode.ButtonX then
                advanceDialogue()
            end
        end)

        return function() -- line: 40
            -- upvalues: connection (copy), ContextActionService (copy)
            ContextActionService:UnbindAction("advance_dialogue")
            connection:Disconnect()
        end
    end)
    v10 = RuntimeLib.async(function(p7, p8, p9, p10) -- line: 45
        -- upvalues: v9 (ref), AudioCategory (copy), AudioManager (copy), DeviceUtil (copy)
        v9 = true

        local v11 = p7:getValue()

        if not v11 or #p8 <= 0 then
            return nil
        end

        v11.MaxVisibleGraphemes = 0
        v11.Text = p8

        local v12 = string.gsub(p8, "<[^<>]->", "")

        for v13, v14 in utf8.graphemes(v12) do
            local _ = {
                v13,
                v14
            }

            if not v9 then
                v11.MaxVisibleGraphemes = #v12

                return nil
            end

            v11.MaxVisibleGraphemes += 1

            local v15 = v11.MaxVisibleGraphemes % 2 == 0 and p10
            local v16 = if v15 ~= "" and v15 and not DeviceUtil.isHoarceKat() then AudioManager:playAudio(p10, {
                volumeMultiplier = 3,
                playbackSpeedMultiplier = 0.85 + math.random() * 0.2,
                category = AudioCategory.UI
            }) else nil

            task.wait(p9)

            if v16 ~= nil then
                v16:Destroy()
            end
        end

        v9 = false
    end)

    function advanceDialogue() -- line: 84
        -- upvalues: p1 (copy), v3 (copy), v4 (copy), v5 (copy), v6 (copy), v9 (ref), v10 (ref), DeviceUtil (copy), KnitClient (copy), default (copy)
        if v9 then
            v9 = false
        elseif v5 < #p1.Dialogue - 1 then
            v6(v5 + 1)
            v10(v3, p1.Dialogue[v5 + 1], 0.01, p1.TalkSound)
        else
            if DeviceUtil.isHoarceKat() then
                return nil
            end

            local v18 = v4:getValue()

            if v18 then
                v18.Visible = false
            end

            default.Client:Get("TutorialDialogueClose"):SendToServer({
                tutorialType = p1.TutorialType
            })
            KnitClient.Controllers.TutorialController:closeDialogue()
        end
    end

    local function prevDialogue() -- line: 106
        -- upvalues: p1 (copy), v3 (copy), v5 (copy), v6 (copy), v9 (ref), v10 (ref)
        if v9 then
            v9 = false
        elseif v5 > 0 then
            v6(v5 - 1)
            v10(v3, p1.Dialogue[v5 + 1], 0.01, p1.TalkSound)
        end
    end

    local t1 = {
        ResetOnSpawn = false,
        DisplayOrder = 999
    }
    local t2 = {
        TapAnywhereToAdvance = src.createElement("TextButton", {
            Size = UDim2.fromScale(1, 1),
            Text = "",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 0,
            [src.Event.Activated] = function() -- line: 127
                -- upvalues: advanceDialogue (ref)
                advanceDialogue()
            end
        })
    }
    local _ = #t2
    local t3 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        ZIndex = 1,
        Size = if v7 then UDim2.fromScale(0.82, 0.28) else UDim2.fromScale(0.5, 0.25),
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.fromScale(0.5, 0.9)
    }
    local t4 = {}
    local _ = #t4
    local t5 = {
        [src.Ref] = v4,
        Size = UDim2.fromScale(1, 0.8),
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.5, 0),
        BorderSizePixel = 1,
        BackgroundColor3 = Theme.backgroundSecondary,
        BackgroundTransparency = 0,
        Text = "",
        AutoButtonColor = false,
        ZIndex = 1,
        [src.Event.Activated] = function() -- line: 154
            -- upvalues: advanceDialogue (ref)
            advanceDialogue()
        end
    }
    local t8 = {
        DialogueText = src.createElement("TextLabel", {
            [src.Ref] = v3,
            Size = UDim2.fromScale(0.9, 0.9),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Text = "",
            TextColor3 = ColorUtil.WHITE,
            Font = Enum.Font.Roboto,
            FontSize = if DeviceUtil.isSmallScreen() then Enum.FontSize.Size14 else Enum.FontSize.Size24,
            RichText = true,
            TextWrapped = true,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 2
        }),
        src.createElement("UIStroke", {
            Thickness = DeviceUtil.isSmallScreen() and 3 or 5,
            Color = Theme.backgroundPrimary
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.1, 0)
        })
    }
    local _ = #t8
    local t9 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 3,
        Size = UDim2.fromScale(v8 * 0.24, v8 * 0.3),
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.fromScale(1.02, 1.1)
    }
    local t10 = {}
    local _ = #t10
    local t11 = {
        Size = UDim2.fromScale(0.58, 1),
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.fromScale(1, 0.5),
        BackgroundColor3 = Theme.backgroundPrimary,
        ZIndex = 4,
        [src.Event.Activated] = function() -- line: 199
            -- upvalues: advanceDialogue (ref)
            advanceDialogue()
        end
    }
    local t13 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            Padding = UDim.new(0, 4)
        }),
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 5,
            Size = UDim2.fromScale(1, 0.5),
            Image = if #p1.Dialogue - 1 <= v5 then BedwarsImageId.CHECK_SOLID else BedwarsImageId.TRIANGLE_ARROW_RIGHT,
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            ScaleType = Enum.ScaleType.Fit
        })
    }
    local v21 = #t13
    local v22 = not DeviceUtil.isMobileControls()

    v22 = v22 and src.createFragment({
        NextDialogueHotkey = src.createElement("TextLabel", {
            AutomaticSize = "X",
            TextTransparency = 0.3,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 5,
            Size = UDim2.fromScale(0, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(1, 1),
            Text = "(" .. (v1 == Enum.KeyCode.ButtonX and "X" or "V") .. ")",
            TextColor3 = ColorUtil.WHITE,
            Font = Enum.Font.Roboto,
            FontSize = if DeviceUtil.isSmallScreen() then Enum.FontSize.Size12 else Enum.FontSize.Size14
        })
    })

    if v22 then
        t13[v21 + 1] = v22
    end

    t13[#t13 + 1] = src.createElement("UICorner", {
        CornerRadius = UDim.new(0.2, 0)
    })
    t10.AdvanceDialogueButton = src.createElement("ImageButton", t11, t13)
    t10.PreviousDialogueButton = src.createElement("ImageButton", {
        Size = UDim2.fromScale(0.4, 1),
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.fromScale(0, 0.5),
        BackgroundColor3 = Theme.backgroundPrimary,
        Visible = v5 > 0,
        ZIndex = 4,
        [src.Event.Activated] = function() -- line: 254
            -- upvalues: p1 (copy), v3 (copy), v5 (copy), v6 (copy), v9 (ref), v10 (ref)
            if v9 then
                v9 = false
            elseif v5 > 0 then
                v6(v5 - 1)
                v10(v3, p1.Dialogue[v5 + 1], 0.01, p1.TalkSound)
            end
        end
    }, {
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 5,
            Size = UDim2.fromScale(1, 0.5),
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
            Image = BedwarsImageId.TRIANGLE_ARROW_LEFT,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            ScaleType = Enum.ScaleType.Fit
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.2, 0)
        })
    })
    t8.DialogueButtons = src.createElement("Frame", t9, t10)
    t4.DialogueBox = src.createElement("TextButton", t5, t8)
    t2.TutorialDialogueWrapper = src.createElement("Frame", t3, t4)

    return src.createFragment({
        TutorialDialogue = src.createElement("ScreenGui", t1, t2)
    })
end

return {
    TutorialDialogue = src2.new(src)(v2)
}
