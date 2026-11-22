-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService

local function v1(p1, p2) -- line: 7
    -- upvalues: Maid (copy), src (copy), TweenService (copy)
    local useEffect = p2.useEffect
    local v2 = src.createRef()

    useEffect(function() -- line: 10
        -- upvalues: v2 (copy), Maid (copy), TweenService (copy)
        local v3 = v2:getValue()

        if not v3 then
            return nil
        end

        local v4 = Maid.new()
        local v5 = TweenService:Create(v3, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
            Transparency = 0.05
        })
        local v6 = TweenService:Create(v3, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
            Transparency = 0.75
        })

        v4:GiveTask(v5.Completed:Connect(function() -- line: 22
            -- upvalues: v4 (copy), v6 (copy)
            v4:GiveTask(task.delay(0.5, function() -- line: 23
                -- upvalues: v6 (copy)
                v6:Play()
            end))
        end))
        v4:GiveTask(function() -- line: 27
            -- upvalues: v5 (copy)
            v5:Cancel()
            v5:Destroy()
        end)
        v4:GiveTask(v6.Completed:Connect(function() -- line: 31
            -- upvalues: v4 (copy), v5 (copy)
            v4:GiveTask(task.delay(0.5, function() -- line: 32
                -- upvalues: v5 (copy)
                v5:Play()
            end))
        end))
        v4:GiveTask(function() -- line: 36
            -- upvalues: v6 (copy)
            v6:Cancel()
            v6:Destroy()
        end)
        v5:Play()

        return function() -- line: 41
            -- upvalues: v3 (copy), v4 (copy)
            v4:Destroy()
            v3.Transparency = 0
        end
    end, { p1.Blink })

    return src.createElement("UIStroke", {
        [src.Ref] = v2,
        Thickness = 2,
        Color = p1.Color,
        Transparency = 0.3
    })
end

return {
    PlayerVoteStroke = src2.new(src)(v1)
}
