-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, DeviceUtil, Empty, OfflinePlayerUtil = out.AutoCanvasScrollingFrame, out.DeviceUtil, out.Empty, out.OfflinePlayerUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local ClanProfileInviteEntry = RuntimeLib.import(script, script.Parent, "clan-profile-invite-entry").ClanProfileInviteEntry

local function v1(_, p2) -- line: 13
    -- upvalues: AutoCanvasScrollingFrame (copy), DeviceUtil (copy), Empty (copy), OfflinePlayerUtil (copy), src (copy), Players (copy), Theme (copy), ClanProfileInviteEntry (copy)
    local _ = p2.useState
    local v2

    if DeviceUtil.isHoarceKat() then
        v2 = {
            OfflinePlayerUtil.Dummy.SnickTrix,
            OfflinePlayerUtil.Dummy.spleenhook,
            OfflinePlayerUtil.Dummy.grilme99,
            OfflinePlayerUtil.Dummy.grilme99,
            OfflinePlayerUtil.Dummy.grilme99,
            OfflinePlayerUtil.Dummy.grilme99,
            OfflinePlayerUtil.Dummy.grilme99,
            OfflinePlayerUtil.Dummy.grilme99,
            OfflinePlayerUtil.Dummy.grilme99,
            OfflinePlayerUtil.Dummy.grilme99,
            OfflinePlayerUtil.Dummy.grilme99,
            OfflinePlayerUtil.Dummy.grilme99,
            OfflinePlayerUtil.Dummy.grilme99,
            OfflinePlayerUtil.Dummy.grilme99,
            OfflinePlayerUtil.Dummy.grilme99
        }

        local function v3(p3, p4) -- line: 18
            return p3.displayName < p4.displayName
        end

        table.sort(v2, v3)
    else
        local Players2 = Players:GetPlayers()

        local function v4(p5) -- line: 25
            -- upvalues: Players (copy)
            return p5 ~= Players.LocalPlayer
        end

        local t1 = {}
        local n1 = 0

        for v5, player in Players2 do
            local _ = v5 - 1

            if player ~= Players.LocalPlayer == true then
                n1 += 1
                t1[n1] = player
            end
        end

        local function v6(p6) -- line: 38
            -- upvalues: OfflinePlayerUtil (copy)
            return OfflinePlayerUtil.getOfflinePlayer(p6)
        end

        v2 = table.create(#t1)

        for v8, v9 in t1 do
            local _ = v8 - 1

            v2[v8] = OfflinePlayerUtil.getOfflinePlayer(v9)
        end

        local function v10(p7, p8) -- line: 47
            return p7.displayName < p8.displayName
        end

        table.sort(v2, v10)
    end

    local v11

    if #v2 == 0 then
        v11 = src.createElement("TextLabel", {
            Text = "<b>No players in your current server to invite.</b>",
            TextXAlignment = "Center",
            TextYAlignment = "Center",
            BackgroundTransparency = 1,
            TextTransparency = 0,
            BorderSizePixel = 0,
            TextScaled = true,
            RichText = true,
            Font = "Roboto",
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.8),
            TextColor3 = Theme.textPrimary
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 24
            })
        })
    else
        local t2 = {
            Size = UDim2.new(1, 0, 1, 0)
        }
        local t3 = {}
        local v12 = #t3

        local function v13(p9) -- line: 61
            -- upvalues: src (copy), ClanProfileInviteEntry (copy)
            return src.createElement(ClanProfileInviteEntry, {
                Player = p9
            })
        end

        local v15 = table.create(#v2)

        for v16, v17 in v2 do
            local _ = v16 - 1

            v15[v16] = src.createElement(ClanProfileInviteEntry, {
                Player = v17
            })
        end

        local t4 = {
            AdditionalSpace = 80,
            ScrollingFrameProps = {
                LayoutOrder = 2,
                Size = UDim2.new(1, 0, 1, -6)
            }
        }
        local t5 = {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0, 10)
            })
        }
        local v18 = #t5

        for v19, v20 in v15 do
            t5[v18 + v19] = v20
        end

        t3[v12 + 1] = src.createElement(AutoCanvasScrollingFrame, t4, t5)
        v11 = src.createElement(Empty, t2, t3)
    end

    local t6 = {}

    t6[#t6 + 1] = v11

    return src.createFragment(t6)
end

return {
    ClanProfileInvitePlayersInServer = src2.new(src)(v1)
}
