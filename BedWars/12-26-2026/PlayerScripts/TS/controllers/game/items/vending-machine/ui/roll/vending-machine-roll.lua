-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Empty, RandomUtil, AudioManager = out.Empty, out.RandomUtil, out.AudioManager
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local TweenService, Workspace = services.TweenService, services.Workspace
local ItemViewport = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "inventory", "ui", "item-viewport").ItemViewport
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local VendingMachineRewardId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "items", "vending-machine", "vending-machine-reward").VendingMachineRewardId
local VendingMachineRewardMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "items", "vending-machine", "vending-machine-reward-meta").VendingMachineRewardMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound

local function v2(p1, p2) -- line: 18
    -- upvalues: Empty (copy), RandomUtil (copy), AudioManager (copy), v1 (copy), src (copy), TweenService (copy), Workspace (copy), ItemViewport (copy), BedwarsImageId (copy), VendingMachineRewardId (copy), VendingMachineRewardMeta (copy), GameSound (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3 = src.createRef()
    local v4
    local v5 = v1.values(VendingMachineRewardMeta)
    local t1 = {}
    local n1 = 0

    for v6, v7 in v5 do
        local _ = v6 - 1

        if (v7.id ~= VendingMachineRewardId.NONE and v7.id ~= v4 and not v7.disabled) == true then
            n1 += 1
            t1[n1] = v7
        end
    end

    local function v8(p3) -- line: 37
        return p3.id
    end

    local v10 = table.create(#t1)

    for v11, v12 in t1 do
        local _ = v11 - 1

        v10[v11] = v12.id
    end

    local function v13() -- line: 47
        -- upvalues: v10 (copy), RandomUtil (copy)
        return RandomUtil.fromList(unpack(v10))
    end

    local v14 = useState(tick())
    local v15, v16 = useState(v13())
    local v17, v18 = useState(false)
    local v19 = false

    useEffect(function() -- line: 54
        -- upvalues: p1 (copy), v4 (ref), v10 (copy), v14 (copy), v16 (copy), v18 (copy), v19 (ref), RandomUtil (copy), AudioManager (copy), Workspace (copy), GameSound (copy)
        if v19 == true then
            return nil
        end

        local v20 = true

        task.spawn(function() -- line: 59
            -- upvalues: v20 (ref), p1 (copy), v4 (ref), v10 (copy), v14 (copy), v16 (copy), v18 (copy), v19 (ref), RandomUtil (copy), AudioManager (copy), Workspace (copy), GameSound (copy)
            if p1.dispenseTime == 0 then
                return nil
            end

            task.delay(p1.dispenseTime - Workspace:GetServerTimeNow(), function() -- line: 63
                -- upvalues: v20 (ref), p1 (copy), v16 (copy), v18 (copy), v19 (ref), AudioManager (copy), GameSound (copy)
                if not v20 then
                    return nil
                end

                v19 = true
                v16(p1.choosenReward)
                v18(true)
                task.spawn(function() -- line: 70
                    -- upvalues: p1 (copy), AudioManager (copy), GameSound (copy)
                    AudioManager:playAudio(GameSound.VENDING_ROLL_PRIZE, {
                        position = p1.soundPosition
                    })
                end)
            end)

            repeat
                local v21 = tick() - v14
                local v22 = RandomUtil.fromList(unpack(v10))

                v4 = v22
                v16(v22)
                task.spawn(function() -- line: 83
                    -- upvalues: p1 (copy), AudioManager (copy), GameSound (copy)
                    AudioManager:playAudio(GameSound.VENDING_ROLL_TICK, {
                        position = p1.soundPosition
                    })
                end)

                local v24 = math.clamp(v21 / 4, 0.1, 1) * 0.8
                local v25 = task.wait(v24)
                local v26
                local v27 = v25

                if v25 == 0 then
                elseif v25 == v25 and v25 then
                    v26 = v20 and not v19
                    v27 = v26
                end
            until v27 == 0 or v27 ~= v27 or not v27
        end)

        return function() -- line: 96
            -- upvalues: v20 (ref)
            v20 = false
        end
    end, {
        p1.choosenReward,
        v14,
        p1.dispenseTime
    })
    useEffect(function() -- line: 100
        -- upvalues: v3 (copy), v17 (copy), TweenService (copy)
        local v28 = true

        if not v17 then
            return nil
        end

        local v29 = v3:getValue()

        if not v29 then
            return nil
        end

        task.spawn(function() -- line: 109
            -- upvalues: v28 (ref), v29 (copy), TweenService (copy)
            local v30 = true

            repeat
                local v31 = TweenInfo.new(2.5, Enum.EasingStyle.Quad)
                local t2 = {
                    ImageTransparency = v30 and 0.4 or 0.6
                }

                t2.Size = v29.Size + (if v30 then UDim2.fromScale(0.2, 0.2) else UDim2.fromScale(-0.2, -0.2))

                local v32 = TweenService:Create(v29, v31, t2)

                v32:Play()
                v32.Completed:Wait()
                v30 = not v30
            until not v28
        end)

        return function() -- line: 129
            -- upvalues: v28 (ref)
            v28 = false
        end
    end, { v17 })

    local v33 = if v15 ~= 0 and v15 == v15 and v15 then VendingMachineRewardMeta[v15] else nil
    local v34 = UDim2.fromScale(0.5, 0.5)

    if v17 then
        v34 = UDim2.fromScale(0.7, 0.7)
    end

    local v35 = v33 ~= nil

    if v35 then
        local t3 = {}
        local v36 = #t3
        local v37 = v17 and src.createElement("ImageLabel", {
            [src.Ref] = v3,
            Image = BedwarsImageId.VENDING_RING,
            Size = UDim2.fromScale(2.5, 2.5),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            SizeConstraint = "RelativeXX",
            ImageTransparency = 0.8
        })

        if v37 then
            t3[v36 + 1] = v37
        end

        local v38 = #t3
        local v39 = v33.item ~= nil and src.createElement(ItemViewport, {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            SizeConstraint = "RelativeXX",
            ItemType = v33.item.itemType,
            Size = v34,
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5)
        })

        if v39 then
            t3[v38 + 1] = v39
        end

        local v40 = #t3
        local v41 = v33.custom ~= nil and src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            SizeConstraint = "RelativeXX",
            Image = v33.custom.image,
            Size = v34,
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5)
        })

        if v41 then
            t3[v40 + 1] = v41
        end

        v35 = src.createFragment(t3)
    end

    local t4 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t5 = {}
    local v42 = #t5

    if v35 then
        t5[v42 + 1] = v35
    end

    return src.createElement(Empty, t4, t5)
end

return {
    VendingMachineRoll = src2.new(src)(v2)
}
