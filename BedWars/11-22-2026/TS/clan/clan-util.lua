-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, ResetTime = out.ColorUtil, out.ResetTime
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local VIPUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "vip", "vip-util").VIPUtil
local ClanMemberRank = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-member").ClanMemberRank
local t1 = {
    DEFAULT_CLAN_TAG_COLOR = ColorUtil.hexColor(15658734),
    CLAN_NAME_CHAR_LIMIT = 20,
    CLAN_INTRO_CHAR_LIMIT = 160,
    ANNOUNCEMENT_INTRO_CHAR_LIMIT = 160,
    CLAN_TAG_MIN_CHAR_LIMIT = 2,
    CLAN_TAG_MAX_CHAR_LIMIT = 5,
    CLAN_CHAT = {
        CLAN_CHAT_DISABLED = false,
        MAX_CHAT_MESSAGES = 20,
        MAX_CHAR_LIMIT = 60,
        CHAT_TTL = PlaceUtil.isStaging() and 1800 or 604800
    }
}
local v1 = if PlaceUtil.isStaging() then 120 else 86400

t1.NEW_CLAN_MARKED_DELETE_GRACE_PERIOD = v1

local v2 = if PlaceUtil.isStaging() then 120 else 604800

t1.CLAN_MARKED_DELETE_GRACE_PERIOD = v2

t1.getClanDeleteGracePeriod = function(p1) -- line: 37
    -- upvalues: Workspace (copy), v1 (copy), v2 (copy)
    if Workspace:GetServerTimeNow() - p1 < 604800 then
        return v1
    end

    return v2
end

t1.FALLBACK_CLAN_ICON = BedwarsImageId.CLAN
t1.CONTRIBUTION_AFTER_CAP_MULT = 0.1
t1.CLAN_DAILY_LIMIT_MULT = 1
t1.MAX_DAILY_CONTRIBUTION = 1000
t1.DAILY_RESET_HOUR = 23

local v3 = ResetTime.new(os.time({
    year = 2022,
    month = 2,
    day = 18,
    hour = 23
}))

t1.resetTime = v3

function t1.getContributionDayId() -- line: 81
    -- upvalues: v3 (copy)
    return (tostring(tonumber(v3:getDailyResetId()) % 7))
end

function t1.getWeekId() -- line: 94
    -- upvalues: v3 (copy)
    local v5 = os.date("!*t", os.time())
    local v6 = tonumber(v3:getWeeklyResetId())

    return tostring(v5.year) .. "_" .. tostring(v6)
end

local calcClanMaxDailyCoins

function t1.calcXPMultiplier(p2, p3) -- line: 109
    -- upvalues: calcClanMaxDailyCoins (ref)
    local v9 = math.clamp(math.ceil(p2 / 1000), 1, p3)

    return (calcClanMaxDailyCoins(v9) - calcClanMaxDailyCoins(v9 - 1)) / 1000
end

function calcClanMaxDailyCoins(p4) -- line: 121
    if p4 <= 0 then
        return 0
    end

    return (math.pow(p4 - 100, 2) * -0.009182736455463728 + 100) * 1000 * 1
end

t1.calcClanMaxDailyCoins = calcClanMaxDailyCoins

function t1.hasClanRank(p5, p6) -- line: 131
    return p6 <= p5.rank
end

function t1.setClanPassPaid(p7, p8) -- line: 135
    p7:SetAttribute("ClanPassPaid", p8)
end

function t1.hasClanPass(p9) -- line: 139
    -- upvalues: VIPUtil (copy)
    local ClanPassPaid = p9:GetAttribute("ClanPassPaid")
    local v11 = VIPUtil.isPlayerVIP(p9)

    return ClanPassPaid or v11
end

function t1.getClanMemberRankColor(p10) -- line: 145
    -- upvalues: ClanMemberRank (copy)
    if p10 == ClanMemberRank.LEADER then
        return Color3.fromRGB(255, 240, 94)
    end

    if p10 == ClanMemberRank.ADMIN then
        return Color3.fromRGB(255, 79, 79)
    end

    if p10 == ClanMemberRank.OFFICER then
        return Color3.fromRGB(54, 138, 255)
    end

    return Color3.fromRGB(255, 255, 255)
end

return {
    ClanUtil = t1
}
