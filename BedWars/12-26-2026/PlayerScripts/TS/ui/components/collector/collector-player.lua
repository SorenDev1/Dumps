-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, RandomUtil, AudioManager, UIUtil = out.AudioCategory, out.RandomUtil, out.AudioManager, out.UIUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InOutExpo, OutQuint = v1.InOutExpo, v1.OutQuint
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TweenService = services.Players, services.TweenService
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local t1
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "CollectorPlayer"
    end
})

self.__index = self

function self.new(...) -- line: 31
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 35
end

function self.create(_, p3, p4, p5, p6) -- line: 37
    -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), UIUtil (copy), InOutExpo (copy), OutQuint (copy), Maid (copy), make (copy), Players (copy), TweenService (copy), default (copy), t1 (ref)
    local v4 = Maid.new()

    return {
        play = function() -- play | line: 40
            -- upvalues: p3 (copy), p4 (copy), p5 (copy), p6 (copy), v4 (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), UIUtil (copy), InOutExpo (copy), OutQuint (copy), make (copy), Players (copy), TweenService (copy), default (copy), t1 (ref)
            local t6 = {}

            if type(p6) == "table" then
                for v5, v6 in p6 do
                    t6[v5] = v6
                end
            end

            local explodePower = t6.explodePower
            local v7 = explodePower

            if explodePower == nil then
                v7 = 100
            end

            local minExplodeSpeed = t6.minExplodeSpeed
            local v8 = minExplodeSpeed

            if minExplodeSpeed == nil then
                local _math = math
                local v9 = p6

                if p6 ~= nil then
                    v9 = p6.amount
                end

                if v9 == nil then
                    local v10 = p6

                    if p6 ~= nil then
                        v10 = p6.waitSecBtwnExplodes
                    end

                    if v10 == nil then
                        v10 = 0.1
                    end

                    v9 = 1 * v10
                end

                v8 = _math.max(1, v9)
            end

            local maxExplodeSpeed = t6.maxExplodeSpeed
            local v11 = maxExplodeSpeed

            if maxExplodeSpeed == nil then
                local _math = math
                local v12 = p6

                if p6 ~= nil then
                    v12 = p6.amount
                end

                if v12 == nil then
                    local v13 = p6

                    if p6 ~= nil then
                        v13 = p6.waitSecBtwnExplodes
                    end

                    if v13 == nil then
                        v13 = 0.1
                    end

                    v12 = 1 * v13
                end

                v11 = _math.max(1, v12) + 1
            end

            local waitSecBtwnExplodes = t6.waitSecBtwnExplodes
            local v14 = waitSecBtwnExplodes

            if waitSecBtwnExplodes == nil then
                v14 = 0.1
            end

            local minSiphonSpeed = t6.minSiphonSpeed
            local v15 = minSiphonSpeed

            if minSiphonSpeed == nil then
                v15 = 0.7
            end

            local maxSiphonSpeed = t6.maxSiphonSpeed
            local v16 = maxSiphonSpeed

            if maxSiphonSpeed == nil then
                v16 = 1.6
            end

            local endStaySecs = t6.endStaySecs
            local v17 = endStaySecs

            if endStaySecs == nil then
                v17 = 0.2
            end

            local explodeSizeEasingFunction = t6.explodeSizeEasingFunction
            local v18 = explodeSizeEasingFunction

            if explodeSizeEasingFunction == nil then
                v18 = OutQuint
            end

            local siphonPosEasingFunction = t6.siphonPosEasingFunction
            local v19 = siphonPosEasingFunction

            if siphonPosEasingFunction == nil then
                v19 = InOutExpo
            end

            local t7 = {
                Name = "CollectEffectScreen",
                DisplayOrder = 200,
                ResetOnSpawn = false
            }
            local v20 = p6

            if p6 ~= nil then
                v20 = p6.parent
            end

            t7.Parent = if v20 == nil then Players.LocalPlayer:WaitForChild("PlayerGui", 5) else v20

            local v21 = make("ScreenGui", t7)

            v4:GiveTask(v21)

            local v22 = Random.new(os.time())
            local t8 = {}
            local t9 = {}

            local function v23(p7) -- line: 138
                -- upvalues: v7 (ref), v8 (ref), v11 (ref), v14 (ref), v18 (ref), v22 (copy), t9 (copy), p4 (copy), p6 (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), TweenService (copy), default (copy), t1 (ref)
                local v24 = v18

                default(0.5, v24, function(p8) -- line: 140
                    -- upvalues: p7 (copy)
                    p7.Size = p8

                    return p7.Size
                end, UDim2.fromOffset(0, 0), UDim2.fromOffset(p7.AbsoluteSize.X, p7.AbsoluteSize.Y))

                local v27 = p4 + Vector2.new((if v22:NextNumber() < 0.5 then -1 else 1) * v22:NextNumber() * v7, (if v22:NextNumber() < 0.5 then -1 else 1) * v22:NextNumber() * v7)
                local v28 = TweenService:Create(p7, TweenInfo.new(v22:NextNumber() * (v11 - v8) + v8, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                    Position = UDim2.fromOffset(v27.X, v27.Y)
                })

                table.insert(t9, v28)
                v28:Play()

                local v29 = p6

                if p6 ~= nil then
                    v29 = p6.disableSounds
                end

                if not v29 then
                    AudioManager:playAudio(RandomUtil.randomArraySelectN(t1, 1)[1], {
                        category = AudioCategory.UI
                    })
                end

                task.wait(v14)
            end

            local n1 = 0
            local v30 = false

            while true do
                if v30 then
                    n1 += 1
                else
                    v30 = true
                end

                local v31 = p6

                if p6 ~= nil then
                    v31 = p6.amount
                end

                if v31 == nil then
                    v31 = 1
                end

                if n1 < v31 then
                    local clone = p3:Clone()

                    clone.Position = UDim2.fromOffset(p4.X, p4.Y)
                    clone.Parent = v21
                    table.insert(t8, clone)
                    v23(clone)
                    continue
                end

                break
            end

            local function v32(p9) -- line: 195
                p9:Pause()
                p9:Destroy()
            end

            for v33, v34 in t9 do
                local _ = v33 - 1

                v34:Pause()
                v34:Destroy()
            end

            for v35, v36 in t8 do
                local _ = v35 - 1

                task.spawn(function() -- line: 204
                    -- upvalues: v15 (ref), v16 (ref), v17 (ref), v19 (ref), v22 (copy), v36 (copy), p5 (copy), UIUtil (copy), default (copy)
                    default(v22:NextNumber() * (v16 - v15) + v15, v19, function(p10) -- line: 206
                        -- upvalues: v36 (copy)
                        v36.Position = p10

                        return v36.Position
                    end, UDim2.fromOffset(v36.AbsolutePosition.X, v36.AbsolutePosition.Y), UDim2.fromOffset(p5.X, p5.Y)):Wait()
                    UIUtil:setContainerTransparency(v36, 1, {
                        onSetTweenInfo = TweenInfo.new(0.2)
                    })
                    task.wait(v17)
                    v36:Destroy()
                end)
            end

            task.delay(2, function() -- line: 221
                -- upvalues: v4 (copy)
                v4:DoCleaning()
            end)
        end,
        cleanup = function() -- cleanup | line: 225
            -- upvalues: v4 (copy)
            v4:DoCleaning()
        end
    }
end

t1 = {
    GameSound.BUBBLE_POP1,
    GameSound.BUBBLE_POP2,
    GameSound.BUBBLE_POP3,
    GameSound.BUBBLE_POP4,
    GameSound.BUBBLE_POP5,
    GameSound.BUBBLE_POP6
}

return {
    CollectorPlayer = self
}
