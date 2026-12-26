-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Empty, AudioManager, SpriteSheetPlayer, UIUtil = out.Empty, out.AudioManager, out.SpriteSheetPlayer, out.UIUtil
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local EngineerFilmEffect = RuntimeLib.import(script, script.Parent.Parent.Parent, "games", "bedwars", "kit", "kits", "watcher", "ui", "engineer-film-effect").EngineerFilmEffect
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local GlitchedText = RuntimeLib.import(script, script.Parent, "glitched-text", "glitched-text").GlitchedText
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1, p2) -- line: 18
    -- upvalues: Empty (copy), AudioManager (copy), SpriteSheetPlayer (copy), UIUtil (copy), Maid (copy), make (copy), src (copy), Workspace (copy), EngineerFilmEffect (copy), BalanceFile (copy), GameSound (copy), GlitchedText (copy), images (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()
    local v3 = src.createRef()
    local v4, v5 = src.createBinding(1)

    useEffect(function() -- line: 24
        -- upvalues: p1 (copy), v2 (copy), v3 (copy), v5 (copy), AudioManager (copy), SpriteSheetPlayer (copy), UIUtil (copy), Maid (copy), make (copy), src (copy), Workspace (copy), BalanceFile (copy), GameSound (copy), GlitchedText (copy), images (copy)
        local v6 = Maid.new()
        local v7 = if p1.tonedDownEffects then 1 else 11
        local v8 = v3:getValue()

        if v8 then
            AudioManager:playAudio(GameSound.ERROR_NOTIFICATION, {
                volumeMultiplier = 0.5
            })

            local t1 = {
                Text = "Glitched Lucky Block!"
            }
            local t2 = {
                AnchorPoint = Vector2.new(0.5, 1)
            }

            t2.Position = UIUtil:getActionBarPosition() - UDim2.new(0, 0, 0.1, 0)
            t2.Size = UDim2.new(0.8, 0, 0.1, 0)
            t1.FrameProps = t2
            t1.TextLabelProps = {
                TextTransparency = 0,
                TextScaled = true,
                RichText = true,
                BackgroundTransparency = 1,
                ZIndex = 3,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0.5, 0),
                Size = UDim2.new(1, 0, 1, 0),
                Font = Enum.Font.SciFi,
                TextColor3 = Color3.fromRGB(255, 255, 255)
            }
            src.mount(src.createElement(GlitchedText, t1), v8)
            task.wait(0.75)
            task.spawn(function() -- line: 59
                -- upvalues: v8 (copy), v7 (copy), AudioManager (copy), UIUtil (copy), src (copy), GameSound (copy), GlitchedText (copy)
                local n1 = 0
                local v9 = false

                while true do
                    if v9 then
                        n1 += 1
                    else
                        v9 = true
                    end

                    if not (n1 < v7 - 1) then
                        break
                    end

                    local v11 = n1 == math.round(v7 / 2) - 1

                    AudioManager:playAudio(GameSound.ERROR_NOTIFICATION, {
                        volumeMultiplier = 0.5
                    })

                    local t3 = {
                        Text = n1 == 0 and "Glitched Lucky Block" or "CRITICAL ERROR!"
                    }
                    local t4 = {
                        AnchorPoint = Vector2.new(0.5, 1)
                    }

                    t4.Position = UIUtil:getActionBarPosition() - UDim2.new(0, 0, 0.1, 0)
                    t4.Size = UDim2.new(0.8, 0, v11 and 0.1 or 0.05, 0)
                    t3.FrameProps = t4
                    t3.TextLabelProps = {
                        TextScaled = true,
                        RichText = true,
                        BackgroundTransparency = 1,
                        ZIndex = 3,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.new(0.5, 0, 0.5, 0),
                        Size = UDim2.new(1, 0, 1, 0),
                        Font = Enum.Font.SciFi,
                        TextColor3 = Color3.fromRGB(255, 255, 255),
                        TextTransparency = v11 and 0 or 0.3
                    }
                    src.mount(src.createElement(GlitchedText, t3), v8)
                    task.wait(0.05)
                end
            end)
        end

        AudioManager:playAudio(GameSound.GLITCH_OVERLAY_2, {
            volumeMultiplier = 0.6
        })
        v5(0.925)

        local v12 = AudioManager:playAudio(GameSound.TV_STATIC, {
            looped = true,
            volumeMultiplier = p1.tonedDownEffects and 0.1 or 0.175
        })

        v6:GiveTask(function() -- line: 116
            -- upvalues: v12 (copy)
            if v12 ~= nil then
                v12:Stop()
            end

            if v12 ~= nil then
                v12:Destroy()
            end
        end)

        local v13 = v2:getValue()
        local v14

        if v13 then
            local v15 = SpriteSheetPlayer.new(v13, {
                imageWidth = 807,
                imageHeight = 1023,
                rows = 4,
                columns = 3,
                sprites = 12,
                image = images.effects.glitch.glitched_block_blue_lines_overlay,
                imageTransparency = p1.tonedDownEffects and 0.75 or 0.6,
                config = {
                    framesPerSecond = 30,
                    numLoops = p1.tonedDownEffects and 1 or 2
                }
            })

            v14 = v15
            v15:play()
            AudioManager:playAudio(GameSound.GLITCH_OVERLAY)
        end

        local CurrentCamera = Workspace.CurrentCamera

        if CurrentCamera then
            local v16 = make("DepthOfFieldEffect", {
                Name = "GlitchDOF",
                InFocusRadius = 15,
                Parent = CurrentCamera
            })
            local v17 = make("BlurEffect", {
                Name = "GlitchBlur",
                Size = 24,
                Parent = CurrentCamera
            })

            v6:GiveTask(v16)
            v6:GiveTask(v17)
        end

        task.delay(BalanceFile.GLITCH_LB_ANNOUNCEMENT_DURATION - 0.2, function() -- line: 163
            -- upvalues: v6 (copy), v14 (ref), v5 (copy), AudioManager (copy), GameSound (copy)
            v5(0.75)

            local v18 = v14

            if v18 ~= nil then
                v18:play()
            end

            AudioManager:playAudio(GameSound.GLITCH_OVERLAY)
            v6:DoCleaning()
        end)
    end, {})

    local t9 = {
        src.createElement("ImageLabel", {
            Size = UDim2.fromScale(1, 1),
            [src.Ref] = v2,
            BackgroundTransparency = 1,
            ZIndex = 10
        }),
        src.createElement(Empty, {
            Size = UDim2.fromScale(1, 0.8),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            [src.Ref] = v3
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                HorizontalAlignment = "Center",
                Padding = UDim.new(0.03, 0)
            })
        })
    }
    local v19 = #t9
    local v20 = not p1.tonedDownEffects and src.createElement(EngineerFilmEffect, {
        transparency = v4
    })

    if v20 then
        t9[v19 + 1] = v20
    end

    return src.createFragment(t9)
end

return {
    GlitchedMatchAnnouncement = src2.new(src)(v1)
}
