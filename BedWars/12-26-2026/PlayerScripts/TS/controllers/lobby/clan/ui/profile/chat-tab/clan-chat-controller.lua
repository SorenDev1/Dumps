-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Reflect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Reflect
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, ExpireList = out.ColorUtil, out.ExpireList
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Controller = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Controller
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local signal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "signal")
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "string-utils")
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "ClanChatController"
    end
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: ExpireList (copy), signal (copy), default (copy)
    p1.clansRemotes = default.Client:GetNamespace("Clans")
    p1.sendMessageRateLimiter = ExpireList.new(0.5)
    p1.clanChatFetched = signal.new()
    p1.clanChatNewMessage = signal.new()
    p1.clanChatMessagesCache = nil
end

function self.onInit(_) -- line: 34
end

function self.onStart(p3) -- line: 36
    -- upvalues: ColorUtil (copy), KnitClient (copy), ClientSyncEvents (copy), Theme (copy)
    local Clan = KnitClient.Controllers.ChatController:getTextChannel("Clan")

    if Clan then
        Clan.OnIncomingMessage = function(p4) -- line: 39
            -- upvalues: p3 (copy)
            local TextChatMessageProperties = Instance.new("TextChatMessageProperties")

            if p4.TextSource then
                p3:sendMessage(p4.Text)
                p4.Text = ""
            end

            return TextChatMessageProperties
        end
    end

    p3.clansRemotes:WaitFor("ClanChatUpdate"):andThen(function(p5) -- line: 50
        -- upvalues: p3 (copy)
        p5:Connect(function(p6) -- line: 51
            -- upvalues: p3 (copy)
            if #p6.messages == 0 then
                return nil
            end

            p3.clanChatMessagesCache = p6.messages
            p3.clanChatFetched:Fire(p6.messages)
        end)
    end)
    p3.clansRemotes:WaitFor("ClanChatNewMessage"):andThen(function(p7) -- line: 61
        -- upvalues: p3 (copy), ColorUtil (copy), KnitClient (copy), Theme (copy)
        p7:Connect(function(p8) -- line: 62
            -- upvalues: p3 (copy), ColorUtil (copy), KnitClient (copy), Theme (copy)
            local v4 = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcPink) .. "\">[CLAN] " .. p8.clanChatMessage.displayName .. ": " .. p8.clanChatMessage.message .. "</font>"

            KnitClient.Controllers.ChatController:displayMessage(v4)
            KnitClient.Controllers.ChatController:displayMessage(v4, "Clan")

            if p3.clanChatMessagesCache then
                table.insert(p3.clanChatMessagesCache, p8.clanChatMessage)
            end

            p3.clanChatNewMessage:Fire(p8.clanChatMessage)
        end)
    end)
    ClientSyncEvents.ClanUpdate:connect(function(p9) -- line: 76
        -- upvalues: p3 (copy)
        if p3.clanChatMessagesCache and p9.data.clanId == nil then
            p3.clanChatMessagesCache = nil
        end
    end)
end

function self.getClanChatMessages(p10) -- line: 83
    if p10.clanChatMessagesCache then
        return p10.clanChatMessagesCache
    end

    local v5 = p10.clansRemotes:Get("FetchClanChat"):CallServer()

    p10.clanChatMessagesCache = v5

    return v5
end

function self.sendMessage(p11, p12) -- line: 92
    -- upvalues: Players (copy), v1 (copy)
    if #v1.trim(p12) == 0 then
        return {
            success = false,
            errorMessage = "Your message only contains whitespace"
        }
    end

    if p11.sendMessageRateLimiter:has(Players.LocalPlayer.UserId) then
        return {
            success = false,
            errorMessage = "You're sending messages too fast! Please slow down."
        }
    end

    p11.sendMessageRateLimiter:add(Players.LocalPlayer.UserId)

    return p11.clansRemotes:Get("SendClanChatMessage"):CallServer(p12) or {
        success = false,
        errorMessage = "Your message could not be sent. Please try again."
    }
end

function self.clanChatFetchedEvent(p13) -- line: 112
    return p13.clanChatFetched
end

function self.clanChatNewMessageEvent(p14) -- line: 115
    return p14.clanChatNewMessage
end

Reflect.defineMetadata(self, "identifier", "client/controllers/lobby/clan/ui/profile/chat-tab/clan-chat-controller@ClanChatController")
Reflect.defineMetadata(self, "flamework:implements", { "$:flamework@OnStart", "$:flamework@OnInit" })
Reflect.decorate(self, "$:flamework@Controller", Controller, { {} })

return {
    default = self
}
