-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local TutorialType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "tutorial", "tutorial-type").TutorialType
local TutorialDialogue = RuntimeLib.import(script, script.Parent, "tutorial-dialogue").TutorialDialogue

return function(p1) -- line: 8
    -- upvalues: ColorUtil (copy), src (copy), Theme (copy), TutorialType (copy), TutorialDialogue (copy)
    local t1 = {
        "hello <b>world</b>!",
        "welcome to my <font color=\"" .. ColorUtil.richTextColor(Theme.backgroundError) .. "\">tutorial</font> :)"
    }
    local v1 = src.mount(src.createElement(TutorialDialogue, {
        TutorialType = TutorialType.BEGINNER,
        Dialogue = t1
    }), p1)

    return function() -- line: 14
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
