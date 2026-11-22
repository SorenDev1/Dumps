-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ButtonComponent, DeviceUtil, ImageId, AudioManager = out.ButtonComponent, out.DeviceUtil, out.ImageId, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local SocialConnectionsConnectInfoCard = RuntimeLib.import(script, script.Parent.Parent, "social-connections-connect-info-card").SocialConnectionsConnectInfoCard

local function v1(p1, p2) -- line: 14
    -- upvalues: ButtonComponent (copy), DeviceUtil (copy), ImageId (copy), AudioManager (copy), KnitClient (copy), src (copy), GameSound (copy), Theme (copy), SocialConnectionsConnectInfoCard (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(false)
    local v4, v5 = useState("")

    useEffect(function() -- line: 19
        -- upvalues: p1 (copy), v5 (copy), DeviceUtil (copy), KnitClient (copy)
        local v6 = true

        if not p1.store.SocialConnections.supportTasks.joinedGroup and not DeviceUtil.isHoarceKat() then
            task.spawn(function() -- line: 22
                -- upvalues: v6 (ref), v5 (copy), KnitClient (copy)
                repeat
                    KnitClient.Controllers.SocialConnectionsController:getJoinedGroupStatus():andThen(function(p3) -- line: 26
                        -- upvalues: v6 (ref), v5 (copy)
                        if p3 then
                            v6 = false
                            v5("")
                        end
                    end)

                    local v7 = task.wait(10)

                    if v7 ~= 0 and v7 == v7 then
                        v7 = v7 and v6
                    end
                until v7 == 0 or v7 ~= v7 or not v7
            end)
        end

        return function() -- line: 41
            -- upvalues: v6 (ref)
            v6 = false
        end
    end, {})

    local t1 = {}
    local v8 = #t1
    local t2 = {
        Text = "<b>Join</b> the Easy.gg Roblox Group",
        LayoutOrder = 3,
        Size = UDim2.new(1, 0, 0, 46),
        ImageId = ImageId.USERS_SOLID
    }
    local t3 = {}
    local v9 = #t3
    local v10 = not p1.store.SocialConnections.supportTasks.joinedGroup

    v10 = v10 and src.createFragment({
        src.createElement(ButtonComponent, {
            Text = "Verify",
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -10, 0.5, 0),
            Size = UDim2.new(0.25, -10, 0.5, 0),
            Loading = v2,
            OnClick = function() -- OnClick | line: 62
                -- upvalues: v3 (copy), v5 (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
                v3(true)
                KnitClient.Controllers.SocialConnectionsController:getJoinedGroupStatus():andThen(function(p4) -- line: 65
                    -- upvalues: v3 (copy), v5 (copy), AudioManager (copy), GameSound (copy)
                    if p4 then
                        v5("")
                    else
                        AudioManager:playAudio(GameSound.ERROR_NOTIFICATION)
                        v5("Not joined")
                    end

                    v3(false)
                end)
            end
        }),
        src.createElement("TextLabel", {
            RichText = true,
            TextSize = 12,
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -10, 0.87, 0),
            Size = UDim2.new(0.25, -10, 0, 12),
            Text = v4,
            TextColor3 = Theme.backgroundError,
            TextXAlignment = Enum.TextXAlignment.Center,
            Font = Enum.Font.Roboto
        })
    })

    if v10 then
        t3[v9 + 1] = v10
    end

    t1[v8 + 1] = src.createElement(SocialConnectionsConnectInfoCard, t2, t3)

    return src.createFragment(t1)
end

return {
    SocialConnectionsGroup = src2.new(src)(v1)
}
