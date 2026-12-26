-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local VendingMachineState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "items", "vending-machine", "vending-machine-state").VendingMachineState
local VendingMachineIdle = RuntimeLib.import(script, script.Parent, "idle", "vending-machine-idle").VendingMachineIdle
local VendingMachineRoll = RuntimeLib.import(script, script.Parent, "roll", "vending-machine-roll").VendingMachineRoll
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1, p2) -- line: 9
    -- upvalues: src (copy), VendingMachineState (copy), VendingMachineIdle (copy), VendingMachineRoll (copy), images (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()

    useEffect(function() -- line: 13
        -- upvalues: v2 (copy)
        local v3 = true

        task.spawn(function() -- line: 15
            -- upvalues: v3 (ref), v2 (copy)
            while true do
                if v3 then
                    local v4 = v2:getValue()

                    if v4 then
                        v4.Position = UDim2.fromScale(0.5 + math.random() * 0.05, 0.5 + math.random() * 0.05)
                        task.delay(0.01, function() -- line: 22
                            -- upvalues: v4 (copy), v3 (ref)
                            if v3 then
                                v4.Position = UDim2.fromScale(0.5, 0.5)
                            end
                        end)
                        task.wait(math.random(20, 150) / 100)
                        continue
                    end

                    break
                end

                return
            end

            return nil
        end)

        return function() -- line: 30
            -- upvalues: v3 (ref)
            v3 = false
        end
    end, {})

    local t1 = {
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Size = UDim2.fromScale(1, 1)
    }
    local t2 = {
        src.createElement("UIGradient", {
            Rotation = 90,
            Color = ColorSequence.new(Color3.fromHex("D730F2"), Color3.fromHex("C167E3"))
        }),
        src.createElement("ImageLabel", {
            [src.Ref] = v2,
            Image = images.items.vending_machine.vending_machine_icon,
            Size = UDim2.fromScale(1.5, 1.5),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            ImageTransparency = 0.7,
            BackgroundTransparency = 1
        })
    }
    local v5 = #t2
    local v6 = p1.vendingMachineState == VendingMachineState.IDLE and src.createElement(VendingMachineIdle)

    if v6 then
        t2[v5 + 1] = v6
    end

    local v7 = #t2
    local v8 = p1.vendingMachineState == VendingMachineState.ROLLING and src.createElement(VendingMachineRoll, {
        choosenReward = p1.choosenReward,
        soundPosition = p1.soundPosition,
        dispenseTime = p1.dispenseTime
    })

    if v8 then
        t2[v7 + 1] = v8
    end

    return src.createElement("Frame", t1, t2)
end

return {
    VendingMachineApp = src2.new(src)(v1)
}
