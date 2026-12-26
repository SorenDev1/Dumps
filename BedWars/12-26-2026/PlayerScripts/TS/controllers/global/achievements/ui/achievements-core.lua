-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, Empty, AudioManager = out.DeviceUtil, out.Empty, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AchievementId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "achievement", "achievement-id").AchievementId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local AchievementsList = RuntimeLib.import(script, script.Parent, "achievements-list").AchievementsList
local AchievementsSidebar = RuntimeLib.import(script, script.Parent, "sidebar", "achievements-sidebar").AchievementsSidebar

local function v1(p1, p2) -- line: 17
    -- upvalues: DeviceUtil (copy), Empty (copy), AudioManager (copy), src (copy), Players (copy), ClientStore (copy), AchievementId (copy), default (copy), GameSound (copy), AchievementsList (copy), AchievementsSidebar (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(if DeviceUtil.isHoarceKat() then AchievementId.MULTIKILLCHAIN_1 else nil)
    local v4

    if p1.ViewingAsLocalPlayer then
        v4 = p1.store.Lobby.profileData
    else
        local profileData = p1.ProfileData

        v4 = profileData

        if not profileData then
            v4 = p1.store.Lobby.currentlyViewingProfileData
        end
    end

    useEffect(function() -- line: 22
        -- upvalues: p1 (copy), v4 (ref), Players (copy), ClientStore (copy), default (copy)
        if not v4 and p1.ViewingAsLocalPlayer then
            task.spawn(function() -- line: 24
                -- upvalues: v4 (ref), Players (copy), ClientStore (copy), default (copy)
                default.Client:Get("RequestProfileData"):CallServerAsync(Players.LocalPlayer):andThen(function(p3) -- line: 25
                    -- upvalues: v4 (ref), ClientStore (copy)
                    if p3 then
                        ClientStore:dispatch({
                            type = "LobbySetProfileData",
                            profileData = p3
                        })
                        v4 = p3
                    end
                end)
            end)
        end
    end)

    local t1 = {
        Size = UDim2.fromScale(1, 1)
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v5, v6 in FrameProps do
            t1[v5] = v6
        end
    end

    local t2 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 10)
        })
    }
    local v7 = #t2
    local t3 = {
        FrameProps = {
            Size = if p1.ViewingOnProfile then UDim2.fromScale(1, 1) else UDim2.fromScale(0.7, 1) - UDim2.fromOffset(10, 0)
        },
        ProfileData = v4,
        OnSelect = function(p4) -- line: 70
            -- upvalues: v2 (copy), v3 (copy), AudioManager (copy), GameSound (copy)
            if p4 == v2 then
                v3(nil)
            else
                v3(p4)
            end

            AudioManager:playAudio(GameSound.UI_CLICK_2)
        end,
        Selected = v2,
        ViewingOnProfile = p1.ViewingOnProfile
    }

    t2[v7 + 1] = src.createElement(AchievementsList, t3)

    local v8 = v4 and not p1.ViewingOnProfile and src.createElement(AchievementsSidebar, {
        FrameProps = {
            Size = UDim2.fromScale(0.3, 1)
        },
        ProfileData = v4,
        SelectedAch = v2
    })

    if v8 then
        t2[v7 + 2] = v8
    end

    return src.createElement(Empty, t1, t2)
end

local v9 = src2.new(src)(v1)

return {
    AchievementsCore = src3.connect(function(p5, p6) -- line: 94
        local t5 = {}

        for v10, v11 in p6 do
            t5[v10] = v11
        end

        t5.store = p5

        return t5
    end)(v9)
}
