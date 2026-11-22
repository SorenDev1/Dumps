-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, ColorUtil, AudioManager = out.AudioCategory, out.ColorUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").BedwarsKitMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local sounds = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "sounds")

local function v1(p1, p2) -- line: 15
    -- upvalues: AudioCategory (copy), ColorUtil (copy), AudioManager (copy), src (copy), TweenService (copy), BedwarsKit (copy), BedwarsKitMeta (copy), BedwarsImageId (copy), Theme (copy), sounds (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2 = BedwarsKitMeta[p1.bedwarsKit]
    local v3 = p1.bedwarsKit == BedwarsKit.SORCERER
    local v4 = src.createRef()
    local v5 = src.createRef()
    local v6, v7 = useState(nil)
    local v8, v9 = useState(nil)
    local v10, v11 = useState(nil)
    local v12, v13 = useState(nil)

    if not p1.Selected then
        if v8 then
            v8:Play()
        end

        if v12 then
            v12:Play()
        end
    end

    useEffect(function() -- line: 34
        -- upvalues: v4 (copy), v5 (copy), v7 (copy), v9 (copy), v11 (copy), v13 (copy), AudioCategory (copy), AudioManager (copy), TweenService (copy), sounds (copy)
        local v14 = v4:getValue()
        local v15 = v5:getValue()

        if not v14 or not v15 then
            return nil
        end

        task.delay(0.4, function() -- line: 44
            -- upvalues: AudioCategory (copy), AudioManager (copy), sounds (copy)
            AudioManager:playAudio(sounds.kits.mage.whim_cast_base_2, {
                category = AudioCategory.UI
            })
        end)

        local v16 = TweenService:Create(v14, TweenInfo.new(0.4, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            ImageTransparency = 0.1
        })

        v16:Play()
        v16.Completed:Connect(function() -- line: 53
            -- upvalues: v14 (copy), TweenService (copy)
            TweenService:Create(v14, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                ImageTransparency = 0.5
            }):Play()
        end)
        TweenService:Create(v15, TweenInfo.new(0.6000000000000001, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            BackgroundTransparency = 0.3
        }):Play()

        local v17 = TweenService:Create(v14, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            ImageTransparency = 0
        })
        local v18 = TweenService:Create(v14, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            ImageTransparency = 0.5
        })
        local v19 = TweenService:Create(v15, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            Size = UDim2.fromScale(0.27, 1.08)
        })
        local v20 = TweenService:Create(v15, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Size = UDim2.fromScale(0.25, 1)
        })

        v7(v17)
        v9(v18)
        v11(v19)
        v13(v20)
    end, {})

    return src.createFragment({
        [p1.bedwarsKit .. "CharacterPanel"] = src.createElement("ImageButton", {
            [src.Ref] = v5,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = p1.Position,
            Size = UDim2.fromScale(0.25, 1),
            BackgroundColor3 = ColorUtil.BLACK,
            BackgroundTransparency = 1,
            [src.Event.Activated] = function() -- line: 88
                -- upvalues: p1 (copy)
                p1.OnClick()
            end,
            [src.Event.MouseEnter] = function() -- line: 91
                -- upvalues: p1 (copy), v6 (copy), v10 (copy)
                if p1.Selected then
                    return nil
                end

                if v6 then
                    v6:Play()
                end

                if v10 then
                    v10:Play()
                end
            end,
            [src.Event.MouseLeave] = function() -- line: 102
                -- upvalues: p1 (copy), v8 (copy), v12 (copy)
                if p1.Selected then
                    return nil
                end

                if v8 then
                    v8:Play()
                end

                if v12 then
                    v12:Play()
                end
            end,
            ClipsDescendants = true,
            BorderSizePixel = 0
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 8)
            }),
            src.createElement("ImageLabel", {
                [src.Ref] = v4,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.fromScale(1.5, 1.5),
                Position = UDim2.fromScale(0.5, 0.5),
                BackgroundColor3 = Theme.backgroundPrimary,
                BorderSizePixel = 0,
                Image = if v3 then BedwarsImageId.DEATH_ADDER_FLIPPED else v2.renderImage,
                BackgroundTransparency = 1,
                ScaleType = Enum.ScaleType.Crop,
                ImageTransparency = 1
            })
        })
    })
end

return {
    HalloweenAbilityCharacterPanel = src2.new(src)(v1)
}
