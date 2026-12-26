-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnnouncementVariant, TextAnnouncementBordered = out.AnnouncementVariant, out.TextAnnouncementBordered
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")

return function(p1) -- line: 7
    -- upvalues: AnnouncementVariant (copy), TextAnnouncementBordered (copy), src (copy)
    local v1 = AnnouncementVariant.text({
        message = "Test Announcement",
        duration = 5,
        variant = "textWithBG",
        textlabel = {
            props = {
                Size = UDim2.fromScale(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.6)
            },
            tween = {
                disabled = true
            }
        },
        position = UDim2.fromScale(0.5, 0.2)
    })
    local v2 = src.mount(src.createElement(TextAnnouncementBordered, {
        Announcement = v1
    }), p1)

    return function() -- line: 26
        -- upvalues: v2 (copy), src (copy)
        return src.unmount(v2)
    end
end
