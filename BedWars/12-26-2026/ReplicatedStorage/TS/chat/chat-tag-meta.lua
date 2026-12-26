-- https://lua.expert

local ChatTagType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "chat", "chat-tag-type").ChatTagType

return {
    ChatTagMeta = {
        [ChatTagType.CLAN] = {
            displayOrder = 0
        },
        [ChatTagType.RANK] = {
            displayOrder = 1
        }
    }
}
