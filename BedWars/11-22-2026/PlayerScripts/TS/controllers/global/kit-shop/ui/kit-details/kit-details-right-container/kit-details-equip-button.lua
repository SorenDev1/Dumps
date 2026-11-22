-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, ColorUtil, Countdown, DeviceUtil = out.AudioCategory, out.ColorUtil, out.Countdown, out.DeviceUtil
local AudioManager, UIUtil = out.AudioManager, out.UIUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 19
    -- upvalues: AudioCategory (copy), ColorUtil (copy), Countdown (copy), DeviceUtil (copy), AudioManager (copy), UIUtil (copy), src (copy), Workspace (copy), ClientStore (copy), BedwarsKit (copy), BedwarsImageId (copy), default (copy), GameSound (copy), Theme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()
    local v3, v4 = useState(false)
    local t1 = {}

    for v5, v6 in p1 do
        t1[v5] = v6
    end

    t1.SelectedKit = nil
    t1.Equipped = nil
    t1.ActiveRental = nil
    useEffect(function() -- line: 32
        -- upvalues: v2 (copy), DeviceUtil (copy), UIUtil (copy)
        if DeviceUtil.isGamepadControls() then
            UIUtil:selectGui((v2:getValue()))
        end
    end, {})

    local t2 = {
        BackgroundColor3 = ColorUtil.WHITE
    }

    for v8, v9 in t1 do
        t2[v8] = v9
    end

    local t3 = {
        src.createElement("UIGradient", {
            Rotation = 90,
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(48, 206, 92)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(41, 166, 76))
            })
        })
    }
    local v10 = #t3

    v3 = v3 and src.createElement("UIStroke", {
        Transparency = 0.35,
        Thickness = 2,
        Color = if p1.Equipped then Theme.mcGreen else ColorUtil.brighten(Theme.mcGreen, 0.2)
    }, {
        src.createElement("UIGradient", {
            Rotation = -90,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.5, 1),
                NumberSequenceKeypoint.new(1, 1)
            })
        })
    })

    if v3 then
        t3[v10 + 1] = v3
    end

    local v11 = #t3
    local ActiveRental = p1.ActiveRental

    if ActiveRental ~= nil then
        ActiveRental = ActiveRental.endTime
    end

    local v12 = ActiveRental ~= nil

    if v12 then
        local t5 = {
            BackgroundTransparency = 0.5,
            ZIndex = 10,
            Size = UDim2.fromScale(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 1),
            AnchorPoint = Vector2.new(0.5, 0),
            BackgroundColor3 = ColorUtil.BLACK
        }
        local t6 = {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(1, 0)
            })
        }
        local v13 = #t6
        local t7 = {
            EndTime = p1.ActiveRental.endTime
        }
        local ServerTimeNow = Workspace:GetServerTimeNow()
        local ActiveRental = p1.ActiveRental

        if ActiveRental ~= nil then
            ActiveRental = ActiveRental.endTime
        end

        t7.PreText = " (" .. (ActiveRental < ServerTimeNow and "Expired" or "")
        t7.PostText = ")"
        t7.TextLabel = {
            TextTransparency = 0.3,
            ZIndex = 10,
            Size = UDim2.fromScale(1, 1)
        }
        t6[v13 + 1] = src.createElement(Countdown, t7)
        v12 = src.createElement("Frame", t5, t6)
    end

    local t8 = {
        Size = UDim2.fromScale(0.8, 0.7),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        TextScaled = true,
        Text = p1.Equipped and "EQUIPPED" or "EQUIP KIT",
        TextTransparency = p1.Equipped and 0.4 or 0,
        TextColor3 = if p1.Equipped then ColorUtil.BLACK else ColorUtil.WHITE,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center,
        [src.Event.Activated] = function() -- line: 115
            -- upvalues: p1 (copy), AudioCategory (copy), DeviceUtil (copy), AudioManager (copy), ClientStore (copy), BedwarsKit (copy), default (copy), GameSound (copy)
            local v14 = if p1.Equipped then BedwarsKit.NONE else p1.SelectedKit

            if DeviceUtil.isHoarceKat() then
                ClientStore:dispatch({
                    type = "SetBedwarsKit",
                    kit = v14
                })

                return nil
            end

            default.Client:Get("BedwarsActivateKit"):CallServerAsync({
                kit = v14
            }):andThen(function(p3) -- line: 127
                -- upvalues: v14 (copy), AudioCategory (copy), AudioManager (copy), ClientStore (copy), GameSound (copy)
                if p3 then
                    AudioManager:playAudio(GameSound.ARMOR_UNEQUIP, {
                        category = AudioCategory.UI
                    })
                    ClientStore:dispatch({
                        type = "SetBedwarsKit",
                        kit = v14
                    })
                end
            end)
        end,
        [src.Event.MouseEnter] = function() -- line: 140
            -- upvalues: v4 (copy), AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_HOVER)
            v4(true)
        end,
        [src.Event.MouseLeave] = function() -- line: 144
            -- upvalues: v4 (copy)
            v4(false)
        end,
        [src.Ref] = v2
    }
    local t9 = {}
    local v15 = #t9

    if v12 then
        t9[v15 + 1] = v12
    end

    t3[v11 + 1] = src.createElement("TextButton", t8, t9)

    local v16 = p1.ActiveRental and src.createElement("Frame", {
        Size = UDim2.fromScale(0.6, 0.6),
        Position = UDim2.fromScale(1, 0),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(1, 0)
        }),
        src.createElement("UIGradient", {
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(73, 83, 255)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(114, 122, 255))
            })
        }),
        src.createElement("ImageLabel", {
            ScaleType = "Fit",
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.7, 0.7),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Image = BedwarsImageId.HUD_TIMER_ICON
        })
    })

    if v16 then
        t3[v11 + 2] = v16
    end

    t3[#t3 + 1] = src.createElement("UICorner", {
        CornerRadius = UDim.new(0.1, 0)
    })

    return src.createElement("Frame", t2, t3)
end

return {
    KitDetailsEquipButton = src2.new(src)(v1)
}
