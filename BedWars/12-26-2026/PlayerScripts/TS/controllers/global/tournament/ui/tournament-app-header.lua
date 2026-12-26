-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, Empty, AudioManager = out.DeviceUtil, out.Empty, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local TournamentAppTab = RuntimeLib.import(script, script.Parent, "tournament-app-types").TournamentAppTab

local function v1(p1, _) -- line: 14
    -- upvalues: Flamework (copy), DeviceUtil (copy), Empty (copy), AudioManager (copy), src (copy), Players (copy), ClientStore (copy), GameSound (copy), TournamentAppTab (copy)
    local t1 = {
        BorderSizePixel = 0,
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0.1),
        BackgroundColor3 = Color3.fromHex("403E74")
    }
    local t2 = {}
    local v2 = #t2
    local t3 = {
        Size = UDim2.fromScale(0.95, 1),
        Position = UDim2.fromScale(0.025, 0)
    }
    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0.03, 0)
        }),
        ["Header Title"] = src.createElement("TextLabel", {
            Text = "<b>TOURNAMENTS</b>",
            BackgroundTransparency = 1,
            TextScaled = true,
            RichText = true,
            LayoutOrder = 0,
            Size = UDim2.fromScale(0.25, 1),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextXAlignment = Enum.TextXAlignment.Left
        }),
        TournamentInfoPage = src.createElement("TextButton", {
            Text = "<b>INFO</b>",
            TextColor3 = Color3.fromRGB(255, 255, 255),
            Size = UDim2.fromScale(0.1, 0.5),
            BackgroundColor3 = if TournamentAppTab.INFO == p1.SelectedTab then Color3.fromHex("7975CF") else Color3.fromHex("000000"),
            BackgroundTransparency = TournamentAppTab.INFO == p1.SelectedTab and 0 or 0.6,
            BorderSizePixel = 0,
            LayoutOrder = 1,
            RichText = true,
            [src.Event.Activated] = function() -- line: 56
                -- upvalues: p1 (copy), TournamentAppTab (copy)
                p1.SelectTabButton(TournamentAppTab.INFO)
            end
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.5, 0)
            })
        }),
        TournamentTeamButton = src.createElement("TextButton", {
            Text = "<b>TEAM</b>",
            TextColor3 = Color3.fromRGB(255, 255, 255),
            Size = UDim2.fromScale(0.1, 0.5),
            BackgroundColor3 = if TournamentAppTab.TEAM == p1.SelectedTab then Color3.fromHex("7975CF") else Color3.fromHex("000000"),
            BackgroundTransparency = TournamentAppTab.TEAM == p1.SelectedTab and 0 or 0.6,
            BorderSizePixel = 0,
            LayoutOrder = 2,
            RichText = true,
            [src.Event.Activated] = function() -- line: 73
                -- upvalues: p1 (copy), TournamentAppTab (copy)
                p1.SelectTabButton(TournamentAppTab.TEAM)
            end
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.5, 0)
            })
        }),
        TournamentBracketButton = src.createElement("TextButton", {
            Text = "<b>MATCHES</b>",
            TextColor3 = Color3.fromRGB(255, 255, 255),
            Size = UDim2.fromScale(0.1, 0.5),
            BackgroundColor3 = if TournamentAppTab.BRACKET == p1.SelectedTab then Color3.fromHex("7975CF") else Color3.fromHex("000000"),
            BackgroundTransparency = TournamentAppTab.BRACKET == p1.SelectedTab and 0 or 0.6,
            BorderSizePixel = 0,
            LayoutOrder = 3,
            RichText = true,
            [src.Event.Activated] = function() -- line: 90
                -- upvalues: p1 (copy), TournamentAppTab (copy)
                p1.SelectTabButton(TournamentAppTab.BRACKET)
            end
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.5, 0)
            })
        }),
        TournamentInvitesButton = src.createElement("TextButton", {
            Text = "<b>INVITES</b>",
            TextColor3 = Color3.fromRGB(255, 255, 255),
            Size = UDim2.fromScale(0.1, 0.5),
            BackgroundColor3 = if TournamentAppTab.INVITES == p1.SelectedTab then Color3.fromHex("7975CF") else Color3.fromHex("000000"),
            BackgroundTransparency = TournamentAppTab.INVITES == p1.SelectedTab and 0 or 0.6,
            BorderSizePixel = 0,
            LayoutOrder = 4,
            RichText = true,
            [src.Event.Activated] = function() -- line: 107
                -- upvalues: p1 (copy), TournamentAppTab (copy)
                p1.SelectTabButton(TournamentAppTab.INVITES)
            end
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.5, 0)
            })
        })
    }
    local v3 = #t4
    local v4 = if DeviceUtil.isHoarceKat() then true else ClientStore:getState().Tournament.myTeamLeader == Players.LocalPlayer.UserId and src.createFragment({
        TournamentOutboundInvitesButton = src.createElement("TextButton", {
            Text = "<b>SEND</b>",
            TextColor3 = Color3.fromRGB(255, 255, 255),
            Size = UDim2.fromScale(0.1, 0.5),
            BackgroundColor3 = if TournamentAppTab.OUTBOUND_INVITES == p1.SelectedTab then Color3.fromHex("7975CF") else Color3.fromHex("000000"),
            BackgroundTransparency = TournamentAppTab.OUTBOUND_INVITES == p1.SelectedTab and 0 or 0.6,
            BorderSizePixel = 0,
            LayoutOrder = 5,
            RichText = true,
            [src.Event.Activated] = function() -- line: 127
                -- upvalues: p1 (copy), TournamentAppTab (copy)
                p1.SelectTabButton(TournamentAppTab.OUTBOUND_INVITES)
            end
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.5, 0)
            })
        })
    })

    if type(v4) == "table" then
        t4[v3 + 1] = v4
    end

    t4[#t4 + 1] = src.createElement(Empty, {
        LayoutOrder = 5,
        Size = UDim2.fromScale(0.11, 1)
    })
    t4.CloseButton = src.createElement("TextButton", {
        Text = "<b>X</b>",
        Font = "Arial",
        RichText = true,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        Size = UDim2.fromScale(0.1, 0.5),
        BackgroundTransparency = 1,
        TextScaled = true,
        BorderSizePixel = 0,
        LayoutOrder = 6,
        [src.Event.Activated] = function() -- line: 154
            -- upvalues: p1 (copy), Flamework (copy), AudioManager (copy), GameSound (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p1.AppId)
            AudioManager:playAudio(GameSound.UI_CLOSE_2)
        end
    })
    t2[v2 + 1] = src.createElement(Empty, t3, t4)

    return src.createFragment({
        ["Tournament App Header"] = src.createElement("Frame", t1, t2)
    })
end

return {
    TournamentAppHeader = src2.new(src)(v1)
}
