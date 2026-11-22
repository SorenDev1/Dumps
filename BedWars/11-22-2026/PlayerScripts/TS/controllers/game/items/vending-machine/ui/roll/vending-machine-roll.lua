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

    local v9 = table.create(#t1)

    for v10, v11 in t1 do
        local _ = v10 - 1

        v9[v10] = v11.id
    end

    local function v12() -- line: 47
        -- upvalues: v9 (copy), RandomUtil (copy)
        return RandomUtil.fromList(unpack(v9))
    end

    local v13 = useState(tick())
    local v14, v15 = useState(v12())
    local v16, v17 = useState(false)
    local v18 = false

    useEffect(function() -- line: 54
        -- upvalues: p1 (copy), v4 (ref), v9 (copy), v13 (copy), v15 (copy), v17 (copy), v18 (ref), RandomUtil (copy), AudioManager (copy), Workspace (copy), GameSound (copy)
        if v18 == true then
            return nil
        end

        local v19 = true

        task.spawn(function() -- line: 59
            -- upvalues: v19 (ref), p1 (copy), v4 (ref), v9 (copy), v13 (copy), v15 (copy), v17 (copy), v18 (ref), RandomUtil (copy), AudioManager (copy), Workspace (copy), GameSound (copy)
            if p1.dispenseTime == 0 then
                return nil
            end

            task.delay(p1.dispenseTime - Workspace:GetServerTimeNow(), function() -- line: 63
                -- upvalues: v19 (ref), p1 (copy), v15 (copy), v17 (copy), v18 (ref), AudioManager (copy), GameSound (copy)
                if not v19 then
                    return nil
                end

                v18 = true
                v15(p1.choosenReward)
                v17(true)
                task.spawn(function() -- line: 70
                    -- upvalues: p1 (copy), AudioManager (copy), GameSound (copy)
                    AudioManager:playAudio(GameSound.VENDING_ROLL_PRIZE, {
                        position = p1.soundPosition
                    })
                end)
            end)

            repeat
                local v20 = tick() - v13
                local v21 = RandomUtil.fromList(unpack(v9))

                v4 = v21
                v15(v21)
                task.spawn(function() -- line: 83
                    -- upvalues: p1 (copy), AudioManager (copy), GameSound (copy)
                    AudioManager:playAudio(GameSound.VENDING_ROLL_TICK, {
                        position = p1.soundPosition
                    })
                end)

                local v23 = math.clamp(v20 / 4, 0.1, 1) * 0.8
                local v24 = task.wait(v23)
                local v25
                local v26 = v24

                if v24 == 0 then
                elseif v24 == v24 and v24 then
                    v25 = v19 and not v18
                    v26 = v25
                end
            until v26 == 0 or v26 ~= v26 or not v26
        end)

        return function() -- line: 96
            -- upvalues: v19 (ref)
            v19 = false
        end
    end, {
        p1.choosenReward,
        v13,
        p1.dispenseTime
    })
    useEffect(function() -- line: 100
        -- upvalues: v3 (copy), v16 (copy), TweenService (copy)
        local v27 = true

        if not v16 then
            return nil
        end

        local v28 = v3:getValue()

        if not v28 then
            return nil
        end

        task.spawn(function() -- line: 109
            -- upvalues: v27 (ref), v28 (copy), TweenService (copy)
            local v29 = true

            repeat
                local v30 = TweenInfo.new(2.5, Enum.EasingStyle.Quad)
                local t2 = {
                    ImageTransparency = v29 and 0.4 or 0.6
                }

                t2.Size = v28.Size + (if v29 then UDim2.fromScale(0.2, 0.2) else UDim2.fromScale(-0.2, -0.2))

                local v31 = TweenService:Create(v28, v30, t2)

                v31:Play()
                v31.Completed:Wait()
                v29 = not v29
            until not v27
        end)

        return function() -- line: 129
            -- upvalues: v27 (ref)
            v27 = false
        end
    end, { v16 })

    local v32 = if v14 ~= 0 and v14 == v14 and v14 then VendingMachineRewardMeta[v14] else nil
    local v33 = UDim2.fromScale(0.5, 0.5)

    if v16 then
        v33 = UDim2.fromScale(0.7, 0.7)
    end

    local v34 = v32 ~= nil

    if v34 then
        local t3 = {}
        local v35 = #t3
        local v36 = v16 and src.createElement("ImageLabel", {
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

        if v36 then
            t3[v35 + 1] = v36
        end

        local v37 = #t3
        local v38 = v32.item ~= nil and src.createElement(ItemViewport, {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            SizeConstraint = "RelativeXX",
            ItemType = v32.item.itemType,
            Size = v33,
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5)
        })

        if v38 then
            t3[v37 + 1] = v38
        end

        local v39 = #t3
        local v40 = v32.custom ~= nil and src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            SizeConstraint = "RelativeXX",
            Image = v32.custom.image,
            Size = v33,
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5)
        })

        if v40 then
            t3[v39 + 1] = v40
        end

        v34 = src.createFragment(t3)
    end

    local t4 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t5 = {}
    local v41 = #t5

    if v34 then
        t5[v41 + 1] = v34
    end

    return src.createElement(Empty, t4, t5)
end

return {
    VendingMachineRoll = src2.new(src)(v2)
}
