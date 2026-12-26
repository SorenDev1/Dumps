-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local TutorialTaskTracker = RuntimeLib.import(script, script.Parent, "tutorial-task-tracker").TutorialTaskTracker

return function(p1) -- line: 7
    -- upvalues: ColorUtil (copy), Maid (copy), src (copy), TutorialTaskTracker (copy)
    local t1 = {
        {
            id = "collect_iron",
            currentProgress = 5,
            completed = true,
            meta = {
                totalProgress = 5,
                description = "Collect <font color=\"" .. ColorUtil.richTextColor(ColorUtil.hexColor(10413803)) .. "\">iron</font>"
            },
            maid = Maid.new()
        },
        {
            id = "collect_diamond",
            currentProgress = 1,
            completed = false,
            meta = {
                totalProgress = 5,
                description = "Collect <font color=\"" .. ColorUtil.richTextColor(ColorUtil.hexColor(65520)) .. "\">diamonds</font>"
            },
            maid = Maid.new()
        },
        {
            id = "buy_sword",
            currentProgress = 1,
            completed = false,
            meta = {
                totalProgress = 5,
                description = "Use <font color=\"" .. ColorUtil.richTextColor(ColorUtil.hexColor(10413803)) .. "\">iron</font> to buy a <font color=\"" .. ColorUtil.richTextColor(ColorUtil.hexColor(12830463)) .. "\">sword</font>"
            },
            maid = Maid.new()
        }
    }
    local v1 = src.mount(src.createElement(TutorialTaskTracker, {
        CurrentTasks = t1,
        ScreenSizeY = p1.AbsoluteSize.Y
    }), p1)

    return function() -- line: 40
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
