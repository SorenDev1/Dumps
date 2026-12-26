-- https://lua.expert

local ColorUtil = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil

return {
    TutorialTheme = {
        iron = ColorUtil.richTextColor(ColorUtil.hexColor(10413803)),
        diamond = ColorUtil.richTextColor(ColorUtil.hexColor(65520)),
        emerald = ColorUtil.richTextColor(ColorUtil.hexColor(4063091)),
        upgrade = ColorUtil.richTextColor(ColorUtil.hexColor(16764160)),
        highlightGreen = ColorUtil.richTextColor(ColorUtil.hexColor(12517329)),
        recall = ColorUtil.richTextColor(ColorUtil.hexColor(16755200)),
        item = ColorUtil.richTextColor(ColorUtil.hexColor(16757375)),
        bed = ColorUtil.richTextColor(ColorUtil.hexColor(12505599)),
        enemy = ColorUtil.richTextColor(ColorUtil.hexColor(16742263)),
        woolBlue = ColorUtil.richTextColor(ColorUtil.hexColor(4836850)),
        highlightBlue = ColorUtil.richTextColor(ColorUtil.hexColor(12505599))
    }
}
