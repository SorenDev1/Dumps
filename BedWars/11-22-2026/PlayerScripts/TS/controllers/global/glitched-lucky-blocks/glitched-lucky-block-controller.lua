-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local RandomUtil, AudioManager, SpriteSheetPlayer, WatchCollectionTag = out.RandomUtil, out.AudioManager, out.SpriteSheetPlayer, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local GlitchedMatchAnnouncement = RuntimeLib.import(script, script.Parent, "glitched-match-announcement").GlitchedMatchAnnouncement
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 30
        return "GlitchedLuckyBlockController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 36
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 40
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "GlitchedLuckyBlockController"
    p1.firstAnnouncement = true
end

function self.KnitStart(p2) -- line: 45
    -- upvalues: AudioManager (copy), WatchCollectionTag (copy), KnitClient (copy), src (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), BalanceFile (copy), ItemType (copy), default (copy), GameSound (copy), PlaceUtil (copy), GlitchedMatchAnnouncement (copy)
    KnitController.KnitStart(p2)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.GLITCHED_LUCKY_BLOCK, {
        sounds = {
            GameSound.TV_STATIC,
            GameSound.GLITCHED_LUCKY_BLOCK_DAMAGE,
            GameSound.GLITCHED_LUCKY_BLOCK_TELEPORT,
            GameSound.GLITCH_OVERLAY,
            GameSound.GLITCH_OVERLAY_2
        }
    })

    if PlaceUtil.isGameServer() then
        default.Client:OnEvent("EnableGlitchedMatch", function() -- line: 51
            -- upvalues: p2 (copy), AudioManager (copy), src (copy), Players (copy), BalanceFile (copy), GameSound (copy), GlitchedMatchAnnouncement (copy)
            local v3 = src.mount(src.createElement("ScreenGui", {}, {
                src.createElement(GlitchedMatchAnnouncement, {
                    tonedDownEffects = not p2.firstAnnouncement
                })
            }), Players.LocalPlayer:FindFirstChildOfClass("PlayerGui"))

            task.delay(BalanceFile.GLITCH_LB_ANNOUNCEMENT_DURATION, function() -- line: 57
                -- upvalues: v3 (copy), AudioManager (copy), src (copy), GameSound (copy)
                AudioManager:playAudio(GameSound.GLITCH_OVERLAY_2, {
                    volumeMultiplier = 0.7
                })
                src.unmount(v3)
            end)
            p2.firstAnnouncement = false
        end)
    end

    WatchCollectionTag("GlitchedLuckyBlock", function(p3) -- line: 66
        -- upvalues: p2 (copy)
        p2:playGlitchOverlayEffect(p3)
        p2:loopGlitchParticlesOnBlock(p3)
    end)
    ClientSyncEvents.PlaceBlock:connect(function(p4) -- line: 70
        -- upvalues: p2 (copy), AudioManager (copy), ItemType (copy), GameSound (copy)
        if p4.blockType ~= ItemType.GLITCHED_LUCKY_BLOCK then
            return nil
        end

        p2:playGlitchParticlesOnBlock(p4.blockPosition)
        AudioManager:playAudio(GameSound.TV_STATIC, {
            volumeMultiplier = 0.05,
            playbackSpeedMultiplier = math.random(0.5, 1.5)
        })
    end)
    ClientSyncEvents.DamageBlock:connect(function(p5) -- line: 80
        -- upvalues: p2 (copy), AudioManager (copy), ItemType (copy), GameSound (copy)
        if p5.blockType ~= ItemType.GLITCHED_LUCKY_BLOCK then
            return nil
        end

        AudioManager:playAudio(GameSound.TV_STATIC, {
            volumeMultiplier = 0.05,
            playbackSpeedMultiplier = math.random(0.5, 1.5)
        })
        AudioManager:playAudio(GameSound.GLITCHED_LUCKY_BLOCK_DAMAGE)
        p2:playGlitchParticlesOnBlock(p5.blockPosition)
    end)
end

function self.playGlitchOverlayEffect(_, p7) -- line: 92
    -- upvalues: RandomUtil (copy), SpriteSheetPlayer (copy), make (copy), images (copy)
    local t4 = {
        {
            imageWidth = 1024,
            imageHeight = 769,
            rows = 8,
            columns = 4,
            sprites = 31,
            image = images.effects.glitch.glitched_block_blue_flash_overlay,
            config = {
                framesPerSecond = 30,
                loopDelay = 5
            }
        },
        {
            imageWidth = 807,
            imageHeight = 1023,
            rows = 4,
            columns = 3,
            sprites = 12,
            image = images.effects.glitch.glitched_block_blue_lines_overlay,
            config = {
                framesPerSecond = 30,
                loopDelay = 5
            }
        }
    }
    local v4 = Random.new()
    local EnumItems = Enum.NormalId:GetEnumItems()

    local function v5(p8) -- line: 119
        -- upvalues: p7 (copy), t4 (copy), v4 (copy), RandomUtil (copy), SpriteSheetPlayer (copy), make (copy)
        local v6 = make("SurfaceGui", {
            Brightness = 3,
            Name = "SpriteSheet_Player_" .. p8.Name,
            Face = p8,
            Parent = p7
        })
        local v7 = make("ImageLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Parent = v6
        })
        local v8 = SpriteSheetPlayer.new(v7, RandomUtil.randomArraySelectN(t4, 1)[1])

        task.delay(v4:NextNumber(0, 2), function() -- line: 133
            -- upvalues: v8 (copy)
            v8:play()
        end)
    end

    for v9, v10 in EnumItems do
        v5(v10, v9 - 1, EnumItems)
    end

    local v11 = make("Part", {
        Name = "Floating_Pixels_Layer",
        Size = Vector3.new(3.2, 3.2, 3.2),
        Transparency = 1,
        Anchored = true,
        CanCollide = false,
        CanQuery = false,
        Position = p7.Position,
        Parent = p7
    })
    local EnumItems2 = Enum.NormalId:GetEnumItems()

    local function v12(p9) -- line: 154
        -- upvalues: v4 (copy), v11 (copy), make (copy)
        local v13 = make("SurfaceGui", {
            PixelsPerStud = 3,
            Name = "Floating_Layer_" .. p9.Name,
            Face = p9,
            Parent = v11,
            SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
        })
        local t5 = {
            Color3.fromHex("#3ca7bf"),
            Color3.fromHex("#62197c"),
            Color3.fromHex("#163050"),
            Color3.fromHex("#1e546f"),
            Color3.fromHex("#44125d"),
            Color3.fromHex("#26073e"),
            Color3.fromHex("#f2f2fe")
        }
        local v14 = v4:NextInteger(2, 4)
        local n1 = 0
        local v15 = false

        while true do
            if v15 then
                n1 += 1
            else
                v15 = true
            end

            if n1 < v14 then
                make("ImageLabel", {
                    BorderSizePixel = 0,
                    Size = UDim2.new(0, v4:NextInteger(1, 3), 0, 1),
                    Position = UDim2.fromOffset(v4:NextInteger(0, 8), v4:NextInteger(0, 8)),
                    BackgroundColor3 = t5[v4:NextInteger(0, #t5 - 1) + 1],
                    Parent = v13
                })
                continue
            end

            break
        end
    end

    for v16, v17 in EnumItems2 do
        v12(v17, v16 - 1, EnumItems2)
    end
end

function self.playGlitchParticlesOnBlock(_, p11, p12, p13) -- line: 190
    -- upvalues: BlockEngine (copy), ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy)
    task.spawn(function() -- line: 191
        -- upvalues: p11 (copy), p12 (copy), p13 (copy), BlockEngine (copy), ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy)
        local clone = ReplicatedStorage.Assets.Effects.GlitchedLuckyBlockEffect:Clone()

        clone.Name = "GlitchedLuckyBlockEffect"
        clone.Parent = Workspace
        clone.Transparency = 1

        local v18 = BlockEngine:getWorldPosition(p11)

        clone.CFrame = CFrame.new(v18)

        local t6 = {
            clone
        }
        local t7 = {
            destroyAfterSec = 1.5
        }
        local v19 = p12

        t7.sizeMultiplier = if p12 == nil then 1.3 else v19

        local v20 = p13

        t7.particleMultiplier = if p13 == nil then 1.3 else v20
        EffectUtil:playEffects(t6, nil, t7)
    end)
end

function self.loopGlitchParticlesOnBlock(p14, p15) -- line: 218
    task.spawn(function() -- line: 219
        -- upvalues: p14 (copy), p15 (copy)
        while true do
            local v21 = task.wait(math.random(8, 17))

            if v21 ~= 0 and v21 == v21 then
                v21 = v21 and p15.Parent ~= nil
            end

            if v21 ~= 0 and v21 == v21 and v21 then
                p14:playGlitchParticlesOnBlock(p15.Position)
                continue
            end

            break
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
