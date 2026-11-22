-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty, AudioManager = out.ColorUtil, out.DeviceUtil, out.Empty, out.AudioManager
local UIUtil = out.UIUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local TweenService, Workspace = services.TweenService, services.Workspace
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound

local function v1(p1, p2) -- line: 18
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), AudioManager (copy), UIUtil (copy), KnitClient (copy), Maid (copy), src (copy), TweenService (copy), Workspace (copy), GameSound (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()
    local v3 = src.createRef()
    local v4 = src.createRef()

    useEffect(function() -- line: 24
        -- upvalues: p1 (copy), v2 (copy), v3 (copy), v4 (copy), AudioManager (copy), UIUtil (copy), KnitClient (copy), Maid (copy), TweenService (copy), Workspace (copy), GameSound (copy)
        local v5 = true
        local v6 = v2:getValue()
        local v7 = v3:getValue()
        local v8 = v4:getValue()

        if not (v6 and v7 and v8) then
            return nil
        end

        local v9 = Maid.new()
        local CurrentCamera = Workspace.CurrentCamera
        local v10 = if CurrentCamera == nil then CurrentCamera else CurrentCamera.FieldOfView

        if CurrentCamera then
            TweenService:Create(CurrentCamera, TweenInfo.new(1), {
                FieldOfView = 35
            }):Play()
        end

        local v11 = TweenService:Create(v6, TweenInfo.new(1), {
            BackgroundTransparency = 0
        })

        v11:Play()
        v9:GiveTask(v11.Completed:Connect(function() -- line: 50
            -- upvalues: v7 (copy), AudioManager (copy), TweenService (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.HALLOWEEN_LTM_LOST)
            TweenService:Create(v7, TweenInfo.new(0.5), {
                TextTransparency = 0
            }):Play()
        end))
        task.delay(#p1.hints * 4 + 1, function() -- line: 57
            -- upvalues: v5 (ref), v6 (copy), v9 (copy), CurrentCamera (copy), v10 (copy), UIUtil (copy), KnitClient (copy), TweenService (copy)
            if not v5 then
                return nil
            end

            local v12 = CurrentCamera and v10

            if v12 ~= 0 and v12 == v12 and v12 then
                TweenService:Create(CurrentCamera, TweenInfo.new(0.5), {
                    FieldOfView = v10
                }):Play()
            end

            UIUtil:setContainerTransparency(v6, 1, {
                onSetTweenInfo = TweenInfo.new(0.5)
            }, {
                exclude = { "Container" }
            })

            local v13 = TweenService:Create(v6, TweenInfo.new(1), {
                BackgroundTransparency = 1
            })

            v13:Play()
            v9:GiveTask(v13.Completed:Connect(function() -- line: 77
                -- upvalues: KnitClient (copy)
                KnitClient.Controllers.SceneDeathScreenController:unmountActiveDeathScreen()
            end))
        end)
        task.spawn(function() -- line: 82
            -- upvalues: v5 (ref), v8 (copy), p1 (copy), TweenService (copy)
            task.wait(2)

            local function v14(p3) -- line: 85
                -- upvalues: v5 (ref), v8 (copy), TweenService (copy)
                if not v5 or not v8 then
                    return nil
                end

                v8.Text = p3
                TweenService:Create(v8, TweenInfo.new(0.3), {
                    TextTransparency = 0,
                    Position = UDim2.fromScale(0, 0)
                }):Play()
                task.delay(3.7, function() -- line: 99
                    -- upvalues: v8 (copy), TweenService (copy)
                    TweenService:Create(v8, TweenInfo.new(0.3), {
                        TextTransparency = 1,
                        Position = UDim2.fromScale(0, -0.1)
                    }):Play()
                end)
            end

            for v15, v16 in p1.hints do
                local _ = v15 - 1

                v14(v16)
                task.wait(4)
            end
        end)

        return function() -- line: 115
            -- upvalues: v5 (ref), v9 (copy)
            v9:DoCleaning()
            v5 = false
        end
    end)

    local createFragment = src.createFragment
    local t1 = {}
    local createElement = src.createElement
    local t2 = {
        DisplayOrder = 1000,
        IgnoreGuiInset = true,
        ResetOnSpawn = false
    }
    local t3 = {}
    local createElement2 = src.createElement
    local t4 = {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = ColorUtil.BLACK,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScaleType = "Crop",
        ZIndex = 1,
        [src.Ref] = v2
    }
    local t5 = {}
    local createElement3 = src.createElement
    local t6 = {
        Size = UDim2.fromScale(1, 1)
    }
    local createElement4 = src.createElement

    if DeviceUtil.isSmallScreen() then
    end

    local t8 = {}

    t8.PaddingTop = UDim.new(0.05, 0)

    if DeviceUtil.isSmallScreen() then
    end

    t8.PaddingBottom = UDim.new(0.05, 0)

    if DeviceUtil.isSmallScreen() then
    end

    t8.PaddingLeft = UDim.new(0.03, 0)

    if DeviceUtil.isSmallScreen() then
    end

    t8.PaddingRight = UDim.new(0.03, 0)
    t5.Content = createElement3(Empty, t6, {
        createElement4("UIPadding", t8),
        TextContainer = src.createElement(Empty, {
            ZIndex = 3,
            Position = UDim2.fromScale(0.5, 0.35),
            AnchorPoint = Vector2.new(0.5, 0),
            Size = UDim2.fromScale(0.4, 0.4)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                HorizontalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0.05, 0)
            }),
            src.createElement("TextLabel", {
                Size = UDim2.fromScale(1, 0),
                AutomaticSize = "Y",
                SizeConstraint = "RelativeXX",
                Text = "<b>YOU DIED!</b>",
                TextXAlignment = "Center",
                Font = Enum.Font.Roboto,
                TextColor3 = Color3.fromHex("89ffd4"),
                RichText = true,
                TextScaled = true,
                BackgroundTransparency = 1,
                TextTransparency = 1,
                LayoutOrder = 2,
                ZIndex = 3,
                [src.Ref] = v3
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = DeviceUtil.isSmallScreen() and 46 or 66
                })
            }),
            src.createElement("TextLabel", {
                Size = UDim2.fromScale(1, 0.2),
                Text = "",
                TextXAlignment = "Center",
                TextYAlignment = "Top",
                Font = Enum.Font.Roboto,
                TextColor3 = ColorUtil.WHITE,
                RichText = true,
                TextScaled = true,
                BackgroundTransparency = 1,
                TextTransparency = 1,
                LayoutOrder = 3,
                ZIndex = 3,
                [src.Ref] = v4
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = DeviceUtil.isSmallScreen() and 24 or 30
                })
            })
        })
    })
    t3.Container = createElement2("ImageLabel", t4, t5)
    t1.DeathScreenGui = createElement("ScreenGui", t2, t3)

    return createFragment(t1)
end

return {
    SceneDeathScreen = src2.new(src)(v1)
}
