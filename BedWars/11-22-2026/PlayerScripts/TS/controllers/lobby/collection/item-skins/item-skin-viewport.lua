-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local getItemSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-meta").getItemSkinMeta
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local ModelUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "model-util").ModelUtil

local function v1(p1, p2) -- line: 9
    -- upvalues: make (copy), src (copy), getItemSkinMeta (copy), ItemUtil (copy), ModelUtil (copy)
    local _, useEffect, useBinding = p2.useState, p2.useEffect, p2.useBinding
    local v2 = src.createRef()
    local v3 = useBinding(src.createRef())
    local v4, v5 = useBinding(false)
    local v6 = getItemSkinMeta(p1.ItemSkin)
    local renderImage = v6.renderImage

    useEffect(function() -- line: 18
        -- upvalues: p1 (copy), v2 (copy), v3 (copy), v4 (copy), v5 (copy), v6 (copy), make (copy), ItemUtil (copy), ModelUtil (copy)
        local v7 = v2:getValue()

        if not v7 then
            return nil
        end

        if not v4:getValue() then
            v7.Ambient = Color3.fromRGB(162, 162, 162)
            v7.LightColor = Color3.fromRGB(255, 255, 255)
            v7.LightDirection = Vector3.new(0, -1, 0)
            v7.CurrentCamera = v3:getValue():getValue()
        end

        (function() -- line: 29
            -- upvalues: p1 (copy), v2 (copy), v3 (copy), v6 (copy), make (copy), ItemUtil (copy), ModelUtil (copy)
            local v9 = v2:getValue()

            if v9 == nil then
                return nil
            end

            local Model = v9:FindFirstChildWhichIsA("Model")

            if Model ~= nil then
                Model:Destroy()
            end

            local v10 = v9:FindFirstChildWhichIsA("WorldModel") or make("WorldModel", {
                Name = "ItemSkin",
                Parent = v9
            })
            local v11 = ItemUtil.createItemInstance(v6.itemType, 1, p1.ItemSkin)

            if not v11 then
                return nil
            end

            local Descendants = v11:GetDescendants()

            local function v12(p3) -- line: 73
                if p3:IsA("BasePart") then
                    p3.Anchored = false
                end

                local DisableInPlayerViewport = p3:GetAttribute("DisableInPlayerViewport")

                if DisableInPlayerViewport ~= 0 and DisableInPlayerViewport == DisableInPlayerViewport and DisableInPlayerViewport ~= "" and DisableInPlayerViewport then
                    p3:Destroy()
                end
            end

            for v13, v14 in Descendants do
                local _ = v13 - 1

                if v14:IsA("BasePart") then
                    v14.Anchored = false
                end

                local DisableInPlayerViewport = v14:GetAttribute("DisableInPlayerViewport")

                if DisableInPlayerViewport ~= 0 and DisableInPlayerViewport == DisableInPlayerViewport and DisableInPlayerViewport ~= "" and DisableInPlayerViewport then
                    v14:Destroy()
                end
            end

            local Descendants2 = v11:GetDescendants()

            local function v15(p4) -- line: 87
                if p4:IsA("LocalScript") then
                    p4:Destroy()
                end
            end

            for v16, v17 in Descendants2 do
                local _ = v16 - 1

                if v17:IsA("LocalScript") then
                    v17:Destroy()
                end
            end

            task.defer(function() -- line: 95
                -- upvalues: v11 (copy), v10 (copy), v3 (copy), ModelUtil (copy)
                if not v11 then
                    return nil
                end

                v11.Parent = v10

                local Handle = v11:FindFirstChild("Handle")

                if Handle then
                    Handle:PivotTo(CFrame.new() * CFrame.Angles(0, -0.3490658503988659, 0))
                else
                    warn("No primary part found")
                end

                task.wait(0.01)

                local _CFrame = Handle.CFrame
                local Descendants = v11:GetDescendants()

                local function v18(p5) -- line: 114
                    return p5:IsA("BasePart")
                end

                local t1 = {}
                local n1 = 0

                for v19, v20 in Descendants do
                    local _ = v19 - 1

                    if v20:IsA("BasePart") == true then
                        n1 += 1
                        t1[n1] = v20
                    end
                end

                local Descendants2 = v11:GetDescendants()

                local function v21(p6) -- line: 128
                    return p6:IsA("Attachment")
                end

                local t2 = {}
                local n2 = 0

                for v22, v23 in Descendants2 do
                    local _ = v22 - 1

                    if v23:IsA("Attachment") == true then
                        n2 += 1
                        t2[n2] = v23
                    end
                end

                local v24 = ModelUtil.computeBoundingBox(_CFrame, t1, t2)
                local v25 = v24[1]
                local v26 = v24[2]
                local v27 = (math.max(v26.X, v26.Y, v26.Z) * -1 / 1.3 - 3) * 50
                local v28 = Handle.CFrame * v25
                local v29 = v28 + Vector3.new(0, 0.8 * 50, v27)
                local v30 = v3:getValue():getValue()

                if v30 then
                    v30.CFrame = CFrame.new(v29, v28)
                end
            end)
        end)()
        v5(true)
    end, { p1.ItemSkin })

    return src.createElement("Frame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1)
    }, {
        if renderImage == nil then src.createFragment({
            Viewport = src.createElement("ViewportFrame", {
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = Color3.fromRGB(0, 0, 0),
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                ImageTransparency = p1.ViewportTransparency,
                [src.Ref] = v2
            }, {
                src.createElement("Camera", {
                    FieldOfView = 1,
                    [src.Ref] = v3:getValue()
                })
            })
        }) else src.createElement("ImageLabel", {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Image = renderImage,
            ImageTransparency = p1.ViewportTransparency
        })
    })
end

return {
    ItemSkinViewport = src2.new(src)(v1)
}
