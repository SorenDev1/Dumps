-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, ConstantManager, GameQueryUtil, AudioManager = out.AudioCategory, out.ConstantManager, out.GameQueryUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local InOutQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InOutQuad
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local v1 = ConstantManager.registerConstants(script, {
    P1XRange = NumberRange.new(-30, 30),
    P1YRange = NumberRange.new(-15, 15),
    P1ZRange = NumberRange.new(-15, 15)
})
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "ReceiveItemEffectController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 37
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "ReceiveItemEffectController"
    p1.random = Random.new()
end

function self.KnitStart(p2) -- line: 42
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

self.playEffect = RuntimeLib.async(function(p3, p4, p5, p6, p7, p8) -- line: 45
    -- upvalues: GameQueryUtil (copy), InOutQuad (copy), Workspace (copy), default (copy), v1 (copy)
    local v5 = p4
    local ServerTimeNow = Workspace:GetServerTimeNow()
    local v6, v7

    if p8 == 0 then
        v7 = false
    elseif p8 == p8 and p8 then
        v6 = p8
        v7 = true
    else
        v7 = false
    end

    if not v7 then
        v6 = ServerTimeNow
    end

    local v8 = ServerTimeNow - v6
    local v9 = p6()

    if not v9 then
        return false
    end

    local Position = (v9 * CFrame.new(p3.random:NextNumber(v1.P1XRange.Min, v1.P1XRange.Max), p3.random:NextNumber(v1.P1YRange.Min, v1.P1YRange.Max), p3.random:NextNumber(v1.P1ZRange.Min, v1.P1ZRange.Max))):Lerp(v9, 0.5).Position
    local clone = p4:Clone()

    v5 = clone

    local Descendants = clone:GetDescendants()

    local function v10(p9) -- line: 59
        -- upvalues: GameQueryUtil (copy)
        return GameQueryUtil:setQueryIgnored(p9, true)
    end

    for v11, v12 in Descendants do
        local _ = v11 - 1

        GameQueryUtil:setQueryIgnored(v12, true)
    end

    clone.Parent = Workspace

    local v13 = true

    default(p7 - v8, InOutQuad, function(p10) -- line: 67
        -- upvalues: v5 (ref), p5 (copy), p6 (copy), Position (copy), v13 (ref)
        local v15 = p6()

        if v15 ~= nil then
            v15 = v15.Position
        end

        if not v15 then
            v13 = false

            return nil
        end

        local v16 = p5:Lerp(Position, p10):Lerp(Position:Lerp(v15, p10), p10)
        local v17 = v5

        v17:PivotTo(CFrame.new(v16) * CFrame.Angles(0, 6.283185307179586 * p10, 0))
    end, v8, 1):Wait()
    v5:Destroy()

    return v13
end)

function self.playEffectForItems(p11, p12, p13, p14, p15, p16) -- line: 89
    -- upvalues: AudioCategory (copy), AudioManager (copy), ReplicatedStorage (copy), getItemMeta (copy), ItemUtil (copy), GameSound (copy)
    local v18 = if p16 == nil then 5 else p16
    local n1 = 0

    for _, v19 in p12 do
        local v20 = math.min(v19.amount, v18)

        if v18 < v19.amount then
            v20 += math.log(v19.amount - v18 + 1, 2)
        end

        local v22 = ReplicatedStorage:WaitForChild("Items", 10)

        if v22 then
            local v23 = v22:WaitForChild(v19.itemType, 3)

            if v23 then
                local v24 = ItemUtil.cloneItemIntoModel(v23)
                local n2 = 0
                local v25 = false

                while true do
                    if v25 then
                        n2 += 1
                    else
                        v25 = true
                    end

                    if n2 < math.ceil(v20) then
                        task.spawn(function() -- line: 120
                            -- upvalues: p11 (copy), p13 (copy), p14 (copy), p15 (copy), n1 (ref), v19 (copy), v24 (copy), AudioCategory (copy), AudioManager (copy), getItemMeta (copy), GameSound (copy)
                            task.wait(math.random() * 0.2)
                            p11:playEffect(v24, p13, p14, 0.5 + math.random() * 0.2):andThen(function(p17) -- line: 123
                                -- upvalues: p14 (copy), p15 (copy), n1 (ref), v19 (copy), AudioCategory (copy), AudioManager (copy), getItemMeta (copy), GameSound (copy)
                                if not p17 then
                                    return
                                end

                                local PICKUP_ITEM_DROP = GameSound.PICKUP_ITEM_DROP
                                local v26

                                if p15 ~= "PlayLocally" then
                                    v26 = p14()

                                    if v26 ~= nil then
                                        v26 = v26.Position
                                    end
                                end

                                local t4 = {
                                    position = v26
                                }

                                t4.volumeMultiplier = 0.8

                                local v27 = n1

                                n1 += 1
                                t4.playbackSpeedMultiplier = v27 / 50 + 1
                                AudioManager:playAudio(PICKUP_ITEM_DROP, t4)

                                local pickUpOverlaySound = getItemMeta(v19.itemType).pickUpOverlaySound
                                local AudioManager2, t5, v28, v29

                                if pickUpOverlaySound == "" then
                                    v29 = true
                                elseif pickUpOverlaySound then
                                    AudioManager2 = AudioManager
                                    t5 = {}

                                    if p15 ~= "PlayLocally" then
                                        v28 = p14()

                                        if v28 ~= nil then
                                            v28 = v28.Position
                                        end
                                    end

                                    v29 = false
                                else
                                    v29 = true
                                end

                                if v29 then
                                    return
                                end

                                t5.position = v28
                                t5.volumeMultiplier = 0.9

                                local v30 = n1

                                n1 += 1
                                t5.playbackSpeedMultiplier = v30 / 50 + 1
                                t5.category = AudioCategory.GAMEPLAY
                                AudioManager2:playAudio(pickUpOverlaySound, t5)
                            end)
                        end)
                        continue
                    end

                    break
                end
            end
        end
    end
end

KnitClient.CreateController(self.new())

return nil
