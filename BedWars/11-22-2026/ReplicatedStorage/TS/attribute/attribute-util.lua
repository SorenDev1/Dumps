-- https://lua.expert

local Maid = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")

return {
    WatchAttribute = function(p1, p2, p3) -- WatchAttribute | line: 4
        -- upvalues: Maid (copy)
        local v1 = Maid.new()

        task.spawn(function() -- line: 6
            -- upvalues: p1 (copy), p2 (copy), p3 (copy)
            p3(p1:GetAttribute(p2))
        end)
        v1:GiveTask(p1:GetAttributeChangedSignal(p2):Connect(function() -- line: 9
            -- upvalues: p1 (copy), p2 (copy), p3 (copy)
            p3(p1:GetAttribute(p2))
        end))

        return v1
    end
}
