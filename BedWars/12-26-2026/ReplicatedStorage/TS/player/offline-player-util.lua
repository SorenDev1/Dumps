-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, UserService = services.Players, services.RunService, services.UserService
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local t1 = {}

function t1.getOfflinePlayer(p1) -- line: 11
    -- upvalues: RunService (copy), GamePlayerUtil (copy)
    if p1 or not RunService:IsStudio() then
        return {
            name = p1.Name,
            userId = p1.UserId,
            displayName = p1.DisplayName
        }
    end

    return {
        name = "SnickTrix",
        displayName = "SnickTrix",
        userId = GamePlayerUtil.UserId.SnickTrix
    }
end

function t1.getPlayer(p2) -- line: 27
    -- upvalues: Players (copy)
    return Players:GetPlayerByUserId(p2.userId)
end

t1.getOfflinePlayersByUserIds = function(p3) -- line: 32
    -- upvalues: RuntimeLib (copy), UserService (copy)
    return RuntimeLib.Promise.defer(function(p4, _) -- line: 33
        -- upvalues: p3 (copy), UserService (copy)
        local UserInfosByUserIdsAsync = UserService:GetUserInfosByUserIdsAsync(p3)

        local function v1(p6) -- line: 36
            return {
                name = p6.Username,
                userId = p6.Id,
                displayName = p6.DisplayName
            }
        end

        local v3 = table.create(#UserInfosByUserIdsAsync)

        for v4, v5 in UserInfosByUserIdsAsync do
            local _ = v4 - 1

            v3[v4] = {
                name = v5.Username,
                userId = v5.Id,
                displayName = v5.DisplayName
            }
        end

        p4(v3)
    end)
end

t1.getUserAvatarFromUserId = function(p7) -- line: 53
    return "rbxthumb://type=AvatarHeadShot&id=" .. tostring(p7) .. "&w=" .. tostring(48) .. "&h=" .. tostring(48)
end

t1.loadUserAvatarFromName = function(p8) -- line: 57
    -- upvalues: RuntimeLib (copy), Players (copy)
    return RuntimeLib.Promise.defer(function(p9, p10) -- line: 58
        -- upvalues: p8 (copy), Players (copy)
        if p8 == "" or not p8 then
            p9("")
        end

        if #p8 <= 2 then
            p9("")
        end

        local UserIdFromNameAsync = Players:GetUserIdFromNameAsync(p8)

        if UserIdFromNameAsync ~= 0 and UserIdFromNameAsync == UserIdFromNameAsync and UserIdFromNameAsync then
            p9("rbxthumb://type=AvatarHeadShot&id=" .. tostring(UserIdFromNameAsync) .. "&w=" .. tostring(48) .. "&h=" .. tostring(48))
        else
            p10()
        end
    end)
end

t1.Dummy = {
    SnickTrix = {
        name = "SnickTrix",
        userId = 22641473,
        displayName = "SnickTrix"
    },
    spleenhook = {
        name = "spleenhook",
        userId = 225721992,
        displayName = "spleenhook"
    },
    grilme99 = {
        name = "grilme99",
        userId = 75380482,
        displayName = "Brooke"
    },
    Vorlias = {
        name = "Vorlias",
        userId = 4308133,
        displayName = "Vorlias"
    },
    oiogy = {
        name = "oIogy",
        userId = 21406719,
        displayName = "Sprux"
    },
    Bryan3838 = {
        name = "bryan3838",
        userId = 20663325,
        displayName = "bryan3838"
    },
    OneThousand1k = {
        name = "OneThousand1k",
        userId = 1730213868,
        displayName = "Brian1KB"
    },
    Rascal = {
        name = "Rascal",
        userId = 34466481,
        displayName = "Rascal"
    },
    Asen = {
        name = "Asen",
        userId = 205430552,
        displayName = "Asen"
    },
    Candelz = {
        name = "Candelz",
        userId = 437492645,
        displayName = "Candelz"
    },
    SteamPulse = {
        name = "SteamPulse",
        userId = 172603477,
        displayName = "SteamPulse"
    },
    JKJ = {
        name = "jkj",
        userId = 385015560,
        displayName = "jkj"
    },
    Chase = {
        name = "Chase",
        userId = 22808138,
        displayName = "Chase"
    },
    Midciel = {
        name = "Midciel",
        userId = 2237298638,
        displayName = "Midciel"
    },
    leoduquartier = {
        name = "leoduquartier",
        userId = 243707806,
        displayName = "leoduquartier"
    },
    DVwastaken = {
        name = "DVwastaken",
        userId = 964088769,
        displayName = "DVwastaken"
    },
    LongNameMan = {
        name = "OOOOOOOOOOOOOOOOOOOO",
        userId = 195259,
        displayName = "OOOOOOOOOOOOOOOOOOOO"
    },
    Hacker = {
        name = "IlIlIlIlIIlIlIlIlIl",
        userId = 183989117,
        displayName = "IlIlIlIlIIlIlIlIlIl"
    }
}

return {
    OfflinePlayerUtil = t1
}
