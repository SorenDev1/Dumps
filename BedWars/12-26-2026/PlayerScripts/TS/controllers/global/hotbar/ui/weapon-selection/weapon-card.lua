-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, AudioManager = out.ColorUtil, out.AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local TweenService, UserInputService = services.TweenService, services.UserInputService
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local getWeaponMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weapon-util").getWeaponMeta
local WeaponCard = src.Component:extend("WeaponCard")

function WeaponCard.init(p1) -- line: 18
    -- upvalues: Maid (copy), src (copy)
    p1.hoverMaid = Maid.new()
    p1.ref = src.createRef()
    p1.maid = Maid.new()
end

function WeaponCard.didMount(p2) -- line: 23
    -- upvalues: AudioManager (copy), UserInputService (copy), GameSound (copy)
    if #UserInputService:GetConnectedGamepads() ~= 0 then
        local v1 = p2.ref:getValue()

        if v1 then
            p2.maid:GiveTask(v1.SelectionGained:Connect(function() -- line: 27
                -- upvalues: AudioManager (copy), GameSound (copy)
                AudioManager:playAudio(GameSound.UI_CLICK)
            end))
        end
    end
end

function WeaponCard.willUnmount(p3) -- line: 33
    p3.maid:DoCleaning()
end

function WeaponCard.render(p4) -- line: 36
    -- upvalues: ColorUtil (copy), AudioManager (copy), src (copy), TweenService (copy), ClientStore (copy), BedwarsImageId (copy), GameSound (copy), getWeaponMeta (copy)
    local v2 = getWeaponMeta(p4.props.weapon)
    local t1 = {
        [src.Ref] = p4.ref,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = ColorUtil.BLACK,
        BackgroundTransparency = p4.props.Selected and 0.25 or 0.5,
        BorderSizePixel = 1,
        BorderMode = "Outline",
        BorderColor3 = ColorUtil.hexColor(16771973),
        LayoutOrder = p4.props.LayoutOrder,
        AutoButtonColor = false,
        Selectable = true,
        [src.Event.MouseButton1Click] = function() -- line: 49
            -- upvalues: p4 (copy), AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLICK)
            p4.props.OnClick()
        end,
        [src.Event.MouseButton2Click] = function() -- line: 53
            -- upvalues: p4 (copy), AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLICK)

            local OnRightClick = p4.props.OnRightClick

            if OnRightClick ~= nil then
                OnRightClick()
            end
        end,
        [src.Event.MouseEnter] = function(p5) -- line: 60
            -- upvalues: p4 (copy), TweenService (copy)
            p4.hoverMaid:DoCleaning()

            if p4.props.Selected then
                return
            end

            local v3 = TweenService:Create(p5, TweenInfo.new(0.12), {
                BackgroundTransparency = 0.25
            })

            p4.hoverMaid:GiveTask(function() -- line: 66
                -- upvalues: v3 (copy)
                v3:Cancel()
            end)
            v3:Play()
        end,
        [src.Event.MouseLeave] = function(p6) -- line: 72
            -- upvalues: p4 (copy), TweenService (copy)
            p4.hoverMaid:DoCleaning()

            if p4.props.Selected then
                return
            end

            local v5 = TweenService:Create(p6, TweenInfo.new(0.12), {
                BackgroundTransparency = p4.props.Selected and 0.25 or 0.5
            })

            p4.hoverMaid:GiveTask(function() -- line: 78
                -- upvalues: v5 (copy)
                v5:Cancel()
            end)
            v5:Play()
        end
    }
    local t4 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.02, 0)
        }),
        src.createElement("UIStroke", {
            Color = if p4.props.Selected then Color3.fromRGB(255, 227, 66) else ColorUtil.WHITE,
            Thickness = p4.props.Selected and 2 or 1,
            Transparency = p4.props.Selected and 0 or 0.5
        })
    }
    local v7 = #t4
    local t5 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        ImageTransparency = 0,
        Image = v2.image,
        ScaleType = Enum.ScaleType.Fit,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    }
    local t6 = {}
    local v8 = #t6
    local v9 = p4.props[src.Children]

    if v9 then
        for v10, v11 in v9 do
            if type(v10) == "number" then
                t6[v8 + v10] = v11
            else
                t6[v10] = v11
            end
        end
    end

    t4[v7 + 1] = src.createElement("ImageLabel", t5, t6)

    local v12 = ClientStore:getState().Bedwars.weapon == p4.props.weapon and src.createFragment({
        Results = src.createElement("Frame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = 0,
            Size = UDim2.fromScale(1, 1)
        }, {
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                ImageTransparency = 0.6,
                Size = UDim2.fromScale(0.85, 0.85),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Image = BedwarsImageId.CIRCLE_HOLLOW,
                ImageColor3 = ColorUtil.hexColor(16772696)
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            }),
            src.createElement("TextLabel", {
                Text = "Selected",
                TextSize = 20,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0.85, 0.85),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                TextColor3 = ColorUtil.hexColor(16772696),
                Font = Enum.Font.LuckiestGuy
            })
        })
    })

    if v12 then
        t4[v7 + 2] = v12
    end

    t4[#t4 + 1] = v2 and src.createFragment({
        KitNameTag = src.createElement("Frame", {
            BackgroundTransparency = 0.55,
            Size = UDim2.fromScale(1, 0.3),
            Position = UDim2.fromScale(0, 1),
            AnchorPoint = Vector2.new(0, 1),
            BackgroundColor3 = ColorUtil.BLACK
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                VerticalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0.035, 0)
            }),
            src.createElement("TextLabel", {
                TextScaled = true,
                TextXAlignment = "Left",
                BackgroundTransparency = 1,
                TextTransparency = 0,
                LayoutOrder = 2,
                AnchorPoint = Vector2.new(0, 0.5),
                Size = UDim2.fromScale(1, 0.4),
                Text = v2.name,
                TextColor3 = ColorUtil.WHITE,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
            }),
            src.createElement("TextLabel", {
                TextScaled = true,
                TextXAlignment = "Left",
                BackgroundTransparency = 1,
                TextTransparency = 0,
                LayoutOrder = 2,
                AnchorPoint = Vector2.new(0, 0.5),
                Size = UDim2.fromScale(0.8, 0.6),
                Text = v2.description,
                TextColor3 = ColorUtil.WHITE,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Light)
            })
        })
    })

    return src.createElement("ImageButton", t1, t4)
end

return {
    WeaponCard = WeaponCard
}
