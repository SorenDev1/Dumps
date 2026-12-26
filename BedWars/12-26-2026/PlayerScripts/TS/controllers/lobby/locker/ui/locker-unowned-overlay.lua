-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local RewardUnobtainableIndicator = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "reward", "ui", "reward-unobtainable-indicator").RewardUnobtainableIndicator
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId

return {
    LockerUnownedOverlay = function(p1) -- LockerUnownedOverlay | line: 6
        -- upvalues: src (copy), RewardUnobtainableIndicator (copy), BedwarsImageId (copy)
        local t1 = {
            UnownedTint = src.createElement("Frame", {
                BackgroundTransparency = 0.55,
                BorderSizePixel = 0,
                ZIndex = 2,
                Interactable = false,
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = Color3.fromRGB(55, 55, 55)
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 5)
                })
            }),
            UnownedLock = src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                ZIndex = 4,
                Size = UDim2.fromScale(0.14, 0.14),
                Position = UDim2.fromScale(0.06, 0.94),
                AnchorPoint = Vector2.new(0, 1),
                Image = BedwarsImageId.LOCK_ART
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            })
        }
        local v1 = #t1
        local v2 = p1.UnobtainableDescription ~= nil and src.createElement(RewardUnobtainableIndicator, {
            ZIndex = 4,
            Description = p1.UnobtainableDescription
        })

        if v2 then
            t1[v1 + 1] = v2
        end

        return src.createFragment(t1)
    end
}
