-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage = services.Players, services.ReplicatedStorage
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 22
        return "PlunderController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 28
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 32
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "PlunderController"
end

function self.KnitStart(p2) -- line: 36
    -- upvalues: default (copy), AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), KnitController (copy), getItemMeta (copy), ItemUtil (copy), default2 (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    default2.Client:OnEvent("PlunderProc", function(p3, p4, p5, p6) -- line: 38
        -- upvalues: default (copy), AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), getItemMeta (copy), ItemUtil (copy), GameSound (copy)
        local PrimaryPart = p3.PrimaryPart

        if PrimaryPart then
            local v3 = p3 == Players.LocalPlayer.Character

            if v3 and not p6 then
                AudioManager:playAudio(GameSound.CONFETTI, {
                    category = AudioCategory.EFFECTS
                })
            end

            local n1 = 0
            local PrimaryPartPosition = PrimaryPart.Position

            if if p5 == nil then p5 else p5.PrimaryPart then
                PrimaryPartPosition = p5.PrimaryPart.Position
            end

            Players:GetPlayerFromCharacter(p3)

            local v4 = ReplicatedStorage:WaitForChild("Items", 10)

            if v4 then
                for _, v5 in p4 do
                    local v6 = math.min(v5.amount, 5)
                    local v7 = v4:WaitForChild(v5.itemType, 10)

                    if v7 then
                        local v8 = ItemUtil.cloneItemIntoModel(v7)
                        local n2 = 0
                        local v9 = false

                        while true do
                            if v9 then
                                n2 += 1
                            else
                                v9 = true
                            end

                            if n2 < math.ceil(v6) then
                                task.spawn(function() -- line: 84
                                    -- upvalues: PrimaryPart (copy), v3 (copy), n1 (ref), PrimaryPartPosition (ref), v5 (copy), v8 (copy), AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), getItemMeta (copy), GameSound (copy)
                                    task.wait(math.random() * 0.2)
                                    KnitClient2.Controllers.ReceiveItemEffectController:playEffect(v8, PrimaryPartPosition, function() -- line: 86
                                        -- upvalues: PrimaryPart (copy)
                                        return PrimaryPart.CFrame
                                    end, 0.5 + math.random() * 0.2):andThen(function(p7) -- line: 89
                                        -- upvalues: PrimaryPart (copy), v3 (copy), n1 (ref), v5 (copy), AudioCategory (copy), AudioManager (copy), getItemMeta (copy), GameSound (copy)
                                        if not p7 then
                                            return
                                        end

                                        local PICKUP_ITEM_DROP = GameSound.PICKUP_ITEM_DROP
                                        local t4 = {
                                            volumeMultiplier = 0.8,
                                            position = if v3 then nil else PrimaryPart.Position
                                        }
                                        local v10 = n1

                                        n1 += 1
                                        t4.playbackSpeedMultiplier = v10 / 50 + 1
                                        AudioManager:playAudio(PICKUP_ITEM_DROP, t4)

                                        local pickUpOverlaySound = getItemMeta(v5.itemType).pickUpOverlaySound
                                        local AudioManager2, t5, Position, v11

                                        if pickUpOverlaySound == "" then
                                            v11 = true
                                        elseif pickUpOverlaySound then
                                            AudioManager2 = AudioManager
                                            t5 = {
                                                volumeMultiplier = 0.9
                                            }

                                            if not v3 then
                                                Position = PrimaryPart.Position
                                            end

                                            v11 = false
                                        else
                                            v11 = true
                                        end

                                        if v11 then
                                            return
                                        end

                                        t5.position = Position

                                        local v12 = n1

                                        n1 += 1
                                        t5.playbackSpeedMultiplier = v12 / 50 + 1
                                        t5.category = AudioCategory.EFFECTS
                                        AudioManager2:playAudio(pickUpOverlaySound, t5)
                                    end)
                                end)
                                continue
                            end

                            break
                        end

                        continue
                    end

                    default.Warn("PlunderController: \"" .. v5.itemType .. "\" did not appear under " .. v4:GetFullName())
                end

                return
            end

            default.Warn("PlunderController: \"Items\" did not appear under " .. ReplicatedStorage:GetFullName())
        end

        return nil
    end)
end

function self.attachGlitchEffect(_, p9) -- line: 125
    -- upvalues: KnitClient (copy)
    local PrimaryPart = p9.PrimaryPart

    if PrimaryPart then
        KnitClient.Controllers.GlitchEffectsController:playGlitchExplosion(PrimaryPart.Position, {
            parent = PrimaryPart
        })
    end
end

KnitClient.CreateController(self.new())

return nil
