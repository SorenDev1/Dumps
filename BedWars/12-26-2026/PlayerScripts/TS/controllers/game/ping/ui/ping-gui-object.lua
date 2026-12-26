-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")

return {
    PingGuiObject = function(p1, p2, p3) -- line: 5
        -- upvalues: ColorUtil (copy), make (copy)
        local t1 = {}

        if not (if p3 == nil then p3 else p3.disableDistanceTracker) then
            local t2 = {
                Name = "DistanceTracker",
                Text = ""
            }
            local _UDim2 = UDim2
            local v1 = if if p3 == nil then p3 else p3.disablePlayerAvatar then 0.7 else 0.6
            local v2 = if p3 == nil then p3 else p3.disablePlayerAvatar

            t2.Size = _UDim2.fromScale(v1, v2 and 0.6 or 0.35)
            t2.AnchorPoint = Vector2.new(0, 0.5)

            local _UDim2_2 = UDim2
            local v3 = if p3 == nil then p3 else p3.disablePlayerAvatar

            t2.Position = _UDim2_2.fromScale(0.9, v3 and 0.5 or 0.9)
            t2.TextScaled = true
            t2.RichText = true
            t2.Font = Enum.Font.Roboto
            t2.TextColor3 = ColorUtil.WHITE
            t2.BackgroundTransparency = 1
            t2.Children = {
                make("UIStroke", {
                    Color = ColorUtil.BLACK
                })
            }
            table.insert(t1, (make("TextLabel", t2)))
        end

        if not (if p3 == nil then p3 else p3.disablePlayerAvatar) then
            table.insert(t1, (make("ImageLabel", {
                Name = "PingCreatorAvatar",
                BackgroundTransparency = 1,
                Image = "",
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.fromScale(0.9, 0.4),
                Size = UDim2.fromScale(0.5, 0.5),
                Children = {
                    make("UICorner", {
                        CornerRadius = UDim.new(1, 0)
                    }),
                    make("UIAspectRatioConstraint", {
                        AspectRatio = 1
                    })
                }
            })))
        end

        local t3 = {
            Name = "Container",
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(1, 1)
        }
        local t5 = {
            make("ImageLabel", {
                Name = "PingIcon",
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 1),
                Position = UDim2.fromScale(0.5, 0.85),
                Size = UDim2.fromScale(0.6, 0.6),
                ImageColor3 = p2 or ColorUtil.WHITE,
                Image = p1
            })
        }
        local v6 = #t5

        table.move(t1, 1, #t1, v6 + 1, t5)
        t3.Children = t5

        return make("Frame", t3)
    end
}
