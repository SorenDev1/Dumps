-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, SpriteSheetPlayer = out.DeviceUtil, out.SpriteSheetPlayer
local KnitServer = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitServer
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local EmoteDisplayType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteDisplayType
local EmoteUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-utils").EmoteUtils
local EmoteMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-meta").EmoteMeta
local t1 = {
    [EmoteDisplayType.IMAGE_DEFAULT] = function(p1) -- line: 15
        -- upvalues: TweenService (copy)
        TweenService:Create(p1, TweenInfo.new(0.4, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
            ImageTransparency = 0,
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(1, 1)
        }):Play()

        return (TweenService:Create(p1, TweenInfo.new(0.4, Enum.EasingStyle.Exponential, Enum.EasingDirection.In), {
            ImageTransparency = 1,
            Position = UDim2.fromScale(0.5, 1),
            Size = UDim2.fromScale(0, 0)
        }))
    end
}

local function v1(p2, p3) -- line: 32
    -- upvalues: RuntimeLib (copy), DeviceUtil (copy), SpriteSheetPlayer (copy), KnitServer (copy), Maid (copy), src (copy), EmoteDisplayType (copy), EmoteUtils (copy), EmoteMeta (copy), t1 (copy)
    local useEffect = p3.useEffect
    local v2 = EmoteMeta[p2.Emote]
    local v3 = src.createRef()

    useEffect(function() -- line: 36
        -- upvalues: p2 (copy), v2 (copy), v3 (copy), RuntimeLib (copy), SpriteSheetPlayer (copy), KnitServer (copy), Maid (copy), EmoteDisplayType (copy), EmoteUtils (copy), t1 (copy)
        local v4 = v3:getValue()

        if not v4 then
            return nil
        end

        local v5 = Maid.new()
        local v6 = if v2.emoteDisplayType == nil then t1[EmoteDisplayType.IMAGE_DEFAULT](v4) else t1[v2.emoteDisplayType](v4)

        if v2.animatedImage then
            local v7 = true
            local n1 = 0

            v5:GiveTask(function() -- line: 51
                -- upvalues: v7 (ref)
                v7 = false

                return v7
            end)
            task.spawn(function() -- line: 55
                -- upvalues: v4 (copy), v7 (ref), n1 (ref), v2 (copy)
                while true do
                    local v8 = v7 and task.wait(0.2)

                    if v8 ~= 0 and v8 == v8 and v8 then
                        v4.Image = v2.animatedImage[n1 + 1]
                        n1 = (n1 + 1) % #v2.animatedImage
                        continue
                    end

                    break
                end
            end)
        elseif v2.spritesheet then
            local v9 = SpriteSheetPlayer.new(v4, v2.spritesheet)

            v9:play()
            v5:GiveTask(function() -- line: 68
                -- upvalues: v9 (copy)
                v9:stop()
                v9:disconnect()
            end)
        end

        RuntimeLib.Promise.delay(EmoteUtils.emoteDuration - v6.TweenInfo.Time):andThen(function() -- line: 74
            -- upvalues: v5 (copy), v6 (copy), p2 (copy), KnitServer (copy)
            if p2.Player then
                KnitServer.Services.EmoteService:playEndEmoteSounds(p2.Emote, p2.Player)
                v5:GiveTask(v6.Completed:Connect(function() -- line: 77
                    -- upvalues: p2 (copy), KnitServer (copy)
                    if p2.Player then
                        KnitServer.Services.EmoteService:cleanUpEmote(p2.Player)
                    end
                end))
                v6:Play()
            end
        end)

        return function() -- line: 86
            -- upvalues: v5 (copy), p2 (copy), KnitServer (copy)
            v5:DoCleaning()

            if p2.Player then
                KnitServer.Services.EmoteService:cleanUpEmote(p2.Player)
            end
        end
    end, {})

    return src.createFragment({
        EmoteImage = src.createElement("BillboardGui", {
            StudsOffsetWorldSpace = Vector3.new(0, 2.6, 0),
            MaxDistance = 100,
            ResetOnSpawn = true,
            AutoLocalize = false,
            Size = if DeviceUtil.isHoarceKat() then UDim2.fromScale(60, 10) else UDim2.fromScale(6, 2.5)
        }, {
            src.createElement("ImageLabel", {
                [src.Ref] = v3,
                AnchorPoint = Vector2.new(0.5, 1),
                Position = UDim2.fromScale(0.5, 1),
                Size = UDim2.fromScale(0, 0),
                Image = v2.image,
                BackgroundTransparency = 1,
                ImageTransparency = 1,
                ScaleType = "Fit"
            })
        })
    })
end

return {
    EmoteImage = src2.new(src)(v1)
}
