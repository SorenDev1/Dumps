-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local HttpService, RunService = services.HttpService, services.RunService
local SearchClansField = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "http-clients", "clan", "requests", "search-clans-request").SearchClansField
local BatchUpdateResponse = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "http-clients", "clan", "responses", "batch-update-response").BatchUpdateResponse
local DeleteClanResponse = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "http-clients", "clan", "responses", "delete-clan-response").DeleteClanResponse
local GetClanAuditLogsResponse = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "http-clients", "clan", "responses", "get-clan-audit-logs-response").GetClanAuditLogsResponse
local GetRandomClansResponse = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "http-clients", "clan", "responses", "get-random-clans-response").GetRandomClansResponse
local GetRecommendedClansResponse = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "http-clients", "clan", "responses", "get-recommended-clans-response").GetRecommendedClansResponse
local SearchClansResponse = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "http-clients", "clan", "responses", "search-clans-response").SearchClansResponse
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "ClanClient"
    end
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 26
    -- upvalues: RunService (copy), PlaceUtil (copy)
    p1.apiToken = p2
    p1.serviceUrl = (PlaceUtil.isStaging() or RunService:IsStudio()) and "https://clans-service-2qiyqmzqea-uc.a.run.app" or "https://clans-service-o6h4tsr73a-uc.a.run.app/"
    p1.batchUpdateUrl = p1.serviceUrl .. "/clans"
    p1.searchClansUrl = p1.serviceUrl .. "/clans/search"
    p1.recommendedClansUrl = p1.serviceUrl .. "/clans/recommended"
    p1.deleteClanUrl = p1.serviceUrl .. "/clans/clan-id"
    p1.getRandomClansUrl = p1.serviceUrl .. "/clans/random"
end

self.batchCreate = RuntimeLib.async(function(p3, p4) -- line: 35
    -- upvalues: HttpService (copy)
    return p3:putRequest(HttpService:JSONEncode({
        clans = p4.creates
    }))
end)
self.batchUpdate = RuntimeLib.async(function(p5, p6) -- line: 40
    -- upvalues: HttpService (copy)
    return p5:putRequest(HttpService:JSONEncode({
        clans = p6.updates
    }))
end)

function self.getRandomClans(p7) -- line: 45
    -- upvalues: HttpService (copy), GetRandomClansResponse (copy)
    return p7:getRequest(p7.getRandomClansUrl, function(p8) -- line: 46
        -- upvalues: HttpService (copy), GetRandomClansResponse (copy)
        local v5 = HttpService:JSONDecode(p8)

        return GetRandomClansResponse.new(v5)
    end)
end

self.searchClans = RuntimeLib.async(function(p9, p10) -- line: 51
    -- upvalues: HttpService (copy), SearchClansResponse (copy)
    return p9:getRequest(p9:getSearchUrl(p10), function(p11) -- line: 52
        -- upvalues: HttpService (copy), SearchClansResponse (copy)
        local v7 = HttpService:JSONDecode(p11)

        return SearchClansResponse.new(v7.documents)
    end)
end)
self.getRecommendedClans = RuntimeLib.async(function(p12, p13) -- line: 57
    -- upvalues: RuntimeLib (copy), HttpService (copy), GetRecommendedClansResponse (copy)
    local recommendedClansUrl = p12.recommendedClansUrl

    if #p13.friends == 0 then
        return RuntimeLib.Promise.new(function(p14) -- line: 75
            -- upvalues: GetRecommendedClansResponse (copy)
            return p14(GetRecommendedClansResponse.new({}))
        end)
    end

    local friends = p13.friends

    local function v9(p15, p16) -- line: 61
        return p15 .. (if #p15 == 0 then "" else "&") .. "friends[]=" .. tostring(p16)
    end

    local v11 = ""

    for i = 1, #friends do
        local v12 = friends[i]
        local _ = i - 1

        v11 ..= (if #v11 == 0 then "" else "&") .. "friends[]=" .. tostring(v12)
    end

    return p12:getRequest(recommendedClansUrl .. "?" .. v11, function(p17) -- line: 79
        -- upvalues: HttpService (copy), GetRecommendedClansResponse (copy)
        return GetRecommendedClansResponse.new(HttpService:JSONDecode(p17))
    end)
end)
self.getClanAuditLogs = RuntimeLib.async(function(p18, p19) -- line: 83
    -- upvalues: HttpService (copy), GetClanAuditLogsResponse (copy)
    return p18:getRequest(p18:getAuditLogsUrl(p19), function(p20) -- line: 84
        -- upvalues: HttpService (copy), GetClanAuditLogsResponse (copy)
        local v14 = HttpService:JSONDecode(p20)

        return GetClanAuditLogsResponse.new(v14.results, v14.cursor)
    end)
end)
self.deleteClan = RuntimeLib.async(function(p21, p22) -- line: 89
    -- upvalues: HttpService (copy), DeleteClanResponse (copy)
    return p21:deleteRequest(p21.deleteClanUrl .. "/" .. HttpService:UrlEncode(p22), function(p23) -- line: 90
        -- upvalues: HttpService (copy), DeleteClanResponse (copy)
        return DeleteClanResponse.new(HttpService:JSONDecode(p23))
    end)
end)

function self.getRequest(p24, p25, p26) -- line: 94
    -- upvalues: RuntimeLib (copy), HttpService (copy)
    return RuntimeLib.Promise.new(function(p27, p28) -- line: 95
        -- upvalues: p24 (copy), p25 (copy), p26 (copy), HttpService (copy)
        local v16 = HttpService:RequestAsync({
            Method = "GET",
            Url = p25,
            Headers = {
                Authorization = p24.apiToken
            }
        })

        if not (v16.StatusCode < 300 and v16.StatusCode >= 200) then
            p28(HttpService:JSONDecode(v16.Body))
        else
            p27(p26(v16.Body))
        end
    end)
end

function self.putRequest(p29, p30) -- line: 110
    -- upvalues: RuntimeLib (copy), HttpService (copy), BatchUpdateResponse (copy)
    return RuntimeLib.Promise.new(function(p31, p32) -- line: 111
        -- upvalues: p29 (copy), p30 (copy), HttpService (copy), BatchUpdateResponse (copy)
        local v18 = HttpService:JSONDecode(HttpService:RequestAsync({
            Method = "PUT",
            Url = p29.batchUpdateUrl,
            Body = p30,
            Headers = {
                ["Content-Type"] = "application/json",
                Authorization = p29.apiToken
            }
        }).Body)
        local v19 = BatchUpdateResponse.new(v18)

        if #v19.errors == 0 then
            p31(v19)
        else
            p32(v19)
        end
    end)
end

function self.deleteRequest(p33, p34, p35) -- line: 130
    -- upvalues: RuntimeLib (copy), HttpService (copy)
    return RuntimeLib.Promise.new(function(p36, p37) -- line: 131
        -- upvalues: p33 (copy), p34 (copy), p35 (copy), HttpService (copy)
        local v20 = HttpService:RequestAsync({
            Method = "DELETE",
            Url = p34,
            Headers = {
                Authorization = p33.apiToken
            }
        })

        if not (v20.StatusCode < 300 and v20.StatusCode >= 200) then
            p37(HttpService:JSONDecode(v20.Body))
        else
            p36(p35(v20.Body))
        end
    end)
end

function self.getSearchUrl(p38, p39) -- line: 146
    -- upvalues: SearchClansField (copy)
    local searchClansUrl = p38.searchClansUrl
    local v21 = p39.searchField or SearchClansField.Name
    local keyword, page = p39.keyword, p39.page

    if page == nil then
        page = 0
    end

    local minMembers = p39.minMembers

    if minMembers == nil then
        minMembers = 0
    end

    local maxMembers = p39.maxMembers

    if maxMembers == nil then
        maxMembers = 100
    end

    return searchClansUrl .. "?searchField=" .. v21 .. "&query=" .. keyword .. "&page=" .. tostring(page) .. "&minMembers=" .. tostring(minMembers) .. "&maxMembers=" .. tostring(maxMembers)
end

function self.getAuditLogsUrl(p40, p41) -- line: 165
    -- upvalues: HttpService (copy)
    local v22 = p40.serviceUrl .. "/clans/clan-id/" .. HttpService:UrlEncode(p41.clanId) .. "/audit-logs"
    local cursor = p41.cursor

    if cursor ~= "" and cursor then
        v22 ..= "?cursor=" .. p41.cursor
    end

    return v22
end

return {
    ClanClient = self
}
