-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InOutCubic, OutElastic, OutExpo = v1.InOutCubic, v1.OutElastic, v1.OutExpo
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local v2 = UDim2.fromScale(0.18, 0.1)
local v3 = UDim2.fromScale(0.22, 0.11)

local function v4(p1, p2) -- line: 19
    -- upvalues: RuntimeLib (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), InOutCubic (copy), OutElastic (copy), OutExpo (copy), src (copy), Players (copy), default (copy), BedwarsKitSkinMeta (copy), GameSound (copy), v2 (copy), v3 (copy)
    local useEffect, useBinding = p2.useEffect, p2.useBinding
    local v5, v6 = useBinding(0)
    local v7, v8 = useBinding(v2)
    local DAO_CHARGING = GameSound.DAO_CHARGING
    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer ~= nil then
        LocalPlayer = LocalPlayer.Character
    end

    local yuzi
    local v9 = DAO_CHARGING

    if LocalPlayer then
        local v10 = KnitClient.Controllers.KitController:getKitSkin(LocalPlayer)

        if v10 then
            yuzi = BedwarsKitSkinMeta[v10].yuzi

            if yuzi ~= nil then
                yuzi = yuzi.dashChargingSound
            end

            local v11 = if yuzi == "" then yuzi else yuzi and #yuzi > 0

            if v11 == "" then
            elseif v11 then
                v9 = yuzi
            end
        end
    end

    local v12 = AudioManager:playAudio(v9, {
        category = AudioCategory.EFFECTS
    })

    useEffect(function() -- line: 51
        -- upvalues: p1 (copy), v6 (copy), v8 (copy), v12 (copy), RuntimeLib (copy), AudioManager (copy), InOutCubic (copy), OutElastic (copy), OutExpo (copy), default (copy), GameSound (copy), v2 (copy), v3 (copy)
        local v13 = true

        RuntimeLib.Promise.try(function() -- line: 53
            -- upvalues: v13 (ref), p1 (copy), v6 (copy), v8 (copy), AudioManager (copy), InOutCubic (copy), OutElastic (copy), OutExpo (copy), default (copy), GameSound (copy), v2 (copy), v3 (copy)
            default(p1.chargeTime, InOutCubic, function(p3) -- line: 54
                -- upvalues: p1 (copy), v6 (copy)
                v6(p3 / p1.chargeTime)
            end, 0, p1.chargeTime):Wait()
            task.delay(0.05, function() -- line: 57
                -- upvalues: v13 (ref), AudioManager (copy), GameSound (copy)
                if v13 then
                    AudioManager:playAudio(GameSound.DAO_CHARGE_COMPLETE)
                end
            end)
            default(0.15, OutElastic, function(p4) -- line: 62
                -- upvalues: v8 (copy)
                v8(p4)
            end, v2, v3):Wait()
            default(0.2, OutExpo, function(p5) -- line: 65
                -- upvalues: v8 (copy)
                v8(p5)
            end, v3, v2)
        end)

        return function() -- line: 69
            -- upvalues: v13 (ref), v12 (copy)
            v13 = false

            if v12 ~= nil then
                v12:Stop()
            end
        end
    end)

    return src.createElement("Frame", {
        BackgroundTransparency = 0.7,
        BorderSizePixel = 0,
        Size = v7,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.7),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 10.95890410958904,
            DominantAxis = "Height"
        }),
        src.createElement("Frame", {
            BorderSizePixel = 0,
            Size = v5:map(function(p6) -- line: 90
                return UDim2.fromScale(p6, 1)
            end)
        }, {
            src.createElement("UIGradient", {
                Color = ColorSequence.new(Color3.fromRGB(255, 33, 33), Color3.fromRGB(255, 89, 89))
            })
        })
    })
end

return {
    DasherProgressBar = src2.new(src)(v4)
}
