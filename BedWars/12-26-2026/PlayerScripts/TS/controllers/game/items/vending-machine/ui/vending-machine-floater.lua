-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local ItemViewport = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "global", "inventory", "ui", "item-viewport").ItemViewport

local function v1(p1, p2) -- line: 7
    -- upvalues: src (copy), TweenService (copy), ItemViewport (copy)
    local _, useEffect, useMemo = p2.useState, p2.useEffect, p2.useMemo
    local v2 = src.createRef()
    local v3 = src.createRef()
    local v4 = src.createRef()

    local function v5() -- line: 14
        return UDim2.fromScale(math.random(2, 98) / 100, math.random(2, 98) / 100)
    end

    local v6 = UDim2.fromScale(math.random(2, 98) / 100, math.random(2, 98) / 100)
    local v7 = math.random(-40, 40)

    useEffect(function() -- line: 19
        -- upvalues: v2 (copy), v4 (copy), v6 (ref), TweenService (copy)
        local v8 = true

        task.spawn(function() -- line: 21
            -- upvalues: v8 (ref), v2 (copy), v4 (copy), v6 (ref), TweenService (copy)
            while true do
                if v8 then
                    local v9 = v2:getValue()

                    if not v9 then
                        break
                    end

                    local v10 = UDim2.fromScale(math.random(2, 98) / 100, math.random(2, 98) / 100)
                    local v11 = math.random(-40, 40)
                    local v12 = math.random(800, 1600) / 100
                    local v13 = TweenService:Create(v9, TweenInfo.new(v12, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                        Position = v10,
                        Rotation = v11
                    })

                    v13:Play()

                    local v14 = v4:getValue()

                    if v14 then
                        local v15 = TweenService:Create(v14, TweenInfo.new(v12 / 2, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
                            TextTransparency = 0
                        })

                        v15:Play()
                        v15.Completed:Connect(function() -- line: 41
                            -- upvalues: v9 (copy), v12 (copy), v14 (copy), v8 (ref), TweenService (copy)
                            if not (v9 and v8) then
                                return nil
                            end

                            TweenService:Create(v14, TweenInfo.new(v12 / 2, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
                                TextTransparency = 1
                            }):Play()
                        end)
                    end

                    v13.Completed:Wait()
                    v6 = v10
                    continue
                end

                return
            end

            return nil
        end)

        return function() -- line: 55
            -- upvalues: v8 (ref)
            v8 = false
        end
    end, {})

    return (useMemo(function() -- line: 59
        -- upvalues: p1 (copy), v2 (copy), v3 (copy), v4 (copy), v6 (ref), v7 (copy), src (copy), ItemViewport (copy)
        local t1 = {
            [src.Ref] = v2,
            Size = UDim2.fromScale(0.3, 0.3),
            Position = v6,
            Rotation = v7,
            AnchorPoint = Vector2.new(0.5, 0.5),
            SizeConstraint = "RelativeXX",
            BackgroundTransparency = 1,
            BorderSizePixel = 1
        }
        local t2 = {}
        local v16 = #t2
        local v17 = p1.item ~= nil and src.createElement(ItemViewport, {
            ImageTransparency = 0.1,
            ItemType = p1.item
        })

        if v17 then
            t2[v16 + 1] = v17
        end

        local v18 = #t2
        local v19 = p1.image ~= nil and src.createElement("ImageLabel", {
            [src.Ref] = v3,
            Image = p1.image,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            ImageTransparency = 0.2
        })

        if v19 then
            t2[v18 + 1] = v19
        end

        local v20 = #t2
        local v21 = p1.item == nil and p1.image == nil and src.createElement("TextLabel", {
            [src.Ref] = v4,
            Text = "?",
            Font = "LuckiestGuy",
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextScaled = true,
            TextTransparency = math.random(),
            BorderSizePixel = 0,
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromScale(1.5, 1.5),
            BackgroundTransparency = 1
        })

        if v21 then
            t2[v20 + 1] = v21
        end

        return src.createElement("Frame", t1, t2)
    end, {}))
end

return {
    VendingMachineFloater = src2.new(src)(v1)
}
