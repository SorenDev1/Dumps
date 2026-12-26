-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TweenService = services.Players, services.TweenService
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "FadeUtil"
    end
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 22
end

function self.fade(_, p3, p4, p5, p6, p7) -- line: 24
    -- upvalues: RuntimeLib (copy), default (copy), make (copy), Players (copy), TweenService (copy)
    return RuntimeLib.Promise.new(function(p8) -- line: 25
        -- upvalues: p3 (copy), p4 (copy), p5 (copy), p6 (copy), p7 (copy), default (copy), make (copy), Players (copy), TweenService (copy)
        local v3 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

        if not v3 then
            default.Warn("[FadeUtil] PlayerGui was not available after 5 seconds.")
            p8()

            return nil
        end

        local v4 = make("Frame", {
            BorderSizePixel = 0,
            Transparency = 1,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = p6 or Color3.fromRGB(0, 0, 0)
        })

        if p7 then
            make("TextLabel", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                TextScaled = true,
                Text = p7.text,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.fromScale(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                TextColor3 = p7.color,
                Font = p7.font
            }).Parent = v4
        end

        local v5 = make("ScreenGui", {
            Name = "FadeScreenGui",
            ResetOnSpawn = false,
            IgnoreGuiInset = true,
            Parent = v3,
            Children = { v4 }
        })
        local v6 = TweenService:Create(v4, TweenInfo.new(p3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            Transparency = 0
        })

        v6:Play()

        local connection

        connection = v6.Completed:Connect(function() -- line: 67
            -- upvalues: p8 (copy), v4 (copy), v5 (copy), connection (ref), p4 (copy), p5 (copy), TweenService (copy)
            connection:Disconnect()
            task.delay(p4, function() -- line: 69
                -- upvalues: p8 (copy), v4 (copy), v5 (copy), p5 (copy), TweenService (copy)
                local v7 = TweenService:Create(v4, TweenInfo.new(p5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                    Transparency = 1
                })

                v7:Play()

                local connection

                connection = v7.Completed:Connect(function() -- line: 75
                    -- upvalues: connection (ref), p8 (copy), v5 (copy)
                    connection:Disconnect()
                    v5:Destroy()
                    p8()
                end)
            end)
        end)
    end)
end

return {
    FadeUtil = self
}
