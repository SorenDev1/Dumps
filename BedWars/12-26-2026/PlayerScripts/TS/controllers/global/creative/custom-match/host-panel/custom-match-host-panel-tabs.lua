-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, AudioManager, UIUtil = out.ColorUtil, out.DeviceUtil, out.AudioManager, out.UIUtil
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound

local function v1(p1, p2) -- line: 13
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), AudioManager (copy), UIUtil (copy), Maid (copy), src (copy), TweenService (copy), GameSound (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()
    local v3 = Maid.new()
    local v4 = p1.Tab == p1.ActiveTab

    useEffect(function() -- line: 19
        -- upvalues: p1 (copy), v2 (copy), DeviceUtil (copy), UIUtil (copy)
        if p1.GamepadShouldAutoSelect and DeviceUtil.isGamepadControls() then
            UIUtil:selectGui((v2:getValue()))
        end
    end, {})

    return src.createElement("TextButton", {
        Size = UDim2.new(0.8, 0, 0, 30),
        BackgroundColor3 = ColorUtil.BLACK,
        BackgroundTransparency = v4 and 0.7 or 1,
        Font = "Roboto",
        Text = "<b>" .. p1.Name .. "</b>",
        TextColor3 = ColorUtil.WHITE,
        TextScaled = true,
        RichText = true,
        TextTransparency = v4 and 0 or 0.3,
        TextXAlignment = "Center",
        TextYAlignment = "Center",
        [src.Event.Activated] = function() -- line: 37
            -- upvalues: p1 (copy), AudioManager (copy), GameSound (copy)
            p1.SetTab(p1.Tab)
            AudioManager:playAudio(GameSound.UI_CLICK)
        end,
        [src.Event.MouseEnter] = function(p3) -- line: 41
            -- upvalues: v3 (copy), v4 (copy), TweenService (copy)
            if v4 then
                return nil
            end

            v3:DoCleaning()

            local v6 = TweenService:Create(p3, TweenInfo.new(0.12), {
                BackgroundTransparency = 0.8
            })

            v6:Play()
            v3:GiveTask(function() -- line: 50
                -- upvalues: v6 (copy)
                v6:Cancel()
            end)
        end,
        [src.Event.MouseLeave] = function(p4) -- line: 54
            -- upvalues: v3 (copy), v4 (copy), TweenService (copy)
            if v4 then
                return nil
            end

            v3:DoCleaning()

            local v8 = TweenService:Create(p4, TweenInfo.new(0.12), {
                BackgroundTransparency = v4 and 0.7 or 1
            })

            v8:Play()
            v3:GiveTask(function() -- line: 63
                -- upvalues: v8 (copy)
                v8:Cancel()
            end)
        end,
        LayoutOrder = p1.LayoutOrder,
        [src.Ref] = v2
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 5)
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.15, 0),
            PaddingBottom = UDim.new(0.15, 0),
            PaddingLeft = UDim.new(0.15, 0),
            PaddingRight = UDim.new(0.15, 0)
        }),
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 18
        })
    })
end

return {
    CustomMatchHostPanelTab = src2.new(src)(v1)
}
