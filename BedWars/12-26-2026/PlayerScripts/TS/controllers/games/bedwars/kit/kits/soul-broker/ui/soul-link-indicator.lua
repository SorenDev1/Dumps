-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local SoulBrokerConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "soul-broker", "soul-broker-constants").SoulBrokerConstants
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId

local function v1(p1, p2) -- line: 8
    -- upvalues: src (copy), TweenService (copy), SoulBrokerConstants (copy), BedwarsImageId (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()

    useEffect(function() -- line: 12
        -- upvalues: v2 (copy), TweenService (copy)
        local v3 = v2:getValue()

        if not v3 then
            return nil
        end

        local v5 = TweenService:Create(v3, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Rotation = 0,
            Size = UDim2.fromScale(1, 1)
        })

        v5:Play()

        return function() -- line: 23
            -- upvalues: v5 (copy)
            v5:Destroy()
        end
    end, {})

    return src.createElement("BillboardGui", {
        AlwaysOnTop = true,
        Size = UDim2.fromOffset(25, 25)
    }, {
        src.createElement("ImageLabel", {
            [src.Ref] = v2,
            Size = UDim2.fromScale(2, 2),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Image = if p1.IsEnemy then BedwarsImageId.SOUL_LINK_ICON else BedwarsImageId.SHIELD,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ImageColor3 = if p1.IsEnemy then nil else SoulBrokerConstants.SOUL_LINK_COLOR,
            ZIndex = 1,
            Rotation = 45
        })
    })
end

return {
    SoulLinkIndicator = src2.new(src)(v1)
}
