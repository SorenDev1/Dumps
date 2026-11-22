-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local deepCopy = v1.deepCopy
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "map", "map-browser", "map-browser-types")
local MapBrowserQueryFields, MapBrowserSortFields, SortPreference = v2.MapBrowserQueryFields, v2.MapBrowserSortFields, v2.SortPreference
local ServerBrowserConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "map", "server-browser", "server-browser-constants").ServerBrowserConstants
local _ = {
    {
        text = "ALL",
        value = "all"
    },
    {
        text = "MAP TITLE",
        value = MapBrowserQueryFields["0" + 1]
    },
    {
        text = "MAP DESCRIPTION",
        value = MapBrowserQueryFields["1" + 1]
    },
    {
        text = "CREATOR",
        value = MapBrowserQueryFields["2" + 1]
    },
    {
        text = "MAP CODE",
        value = MapBrowserQueryFields["3" + 1]
    }
}
local t1 = {
    "dislikes"
}
local v3 = deepCopy(MapBrowserSortFields)

local function v4(p1) -- line: 33
    -- upvalues: t1 (copy)
    return table.find(t1, p1) == nil
end

local t2 = {}
local n1 = 0

for v5, v6 in v3 do
    local _ = v5 - 1

    if table.find(t1, v6) == nil == true then
        n1 += 1
        t2[n1] = v6
    end
end

local function v7(p2) -- line: 48
    return {
        text = "SORT: " .. string.upper(p2),
        value = p2
    }
end

local v8 = table.create(#t2)

for v9, v10 in t2 do
    local _ = v9 - 1

    v8[v9] = {
        text = "SORT: " .. string.upper(v10),
        value = v10
    }
end

local v11 = v1.entries(SortPreference)

local function v12(p3) -- line: 62
    local v13 = p3[1]
    local v14 = p3[2]

    return {
        text = "SORT: " .. string.upper(v13),
        value = tostring(v14)
    }
end

local v15 = table.create(#v11)

for v16, v17 in v11 do
    local _ = v16 - 1
    local v18 = v17[1]
    local v19 = v17[2]

    v15[v16] = {
        text = "SORT: " .. string.upper(v18),
        value = tostring(v19)
    }
end

local function v20(p4, p5) -- line: 77
    -- upvalues: DeviceUtil (copy), KnitClient (copy), src (copy), SortPreference (copy), ServerBrowserConstants (copy)
    local useState, useBinding, useEffect = p5.useState, p5.useBinding, p5.useEffect

    useState(SortPreference.DESCENDING)

    local v21, v22 = useState("")
    local v23, v24 = useBinding(0)

    local function v25(p6, _, p8) -- line: 84
        -- upvalues: p4 (copy), v22 (copy), KnitClient (copy)
        v22(p6)
        p4.SetLoading(true)

        local v26 = if p8 == nil then p8 else p8.skip

        if v26 == nil then
            v26 = 0
        end

        local t3 = {
            skip = v26
        }
        local LiveGamesBrowserController = KnitClient.Controllers.LiveGamesBrowserController
        local t4 = {}

        for v27, v28 in t3 do
            t4[v27] = v28
        end

        LiveGamesBrowserController:searchServers(t4):andThen(function(p9) -- line: 105
            -- upvalues: t3 (copy), p4 (copy)
            p4.onSearchComplete(t3, p9)
            p4.SetLoading(false)
        end)
    end

    useEffect(function() -- line: 111
        -- upvalues: p4 (copy), v21 (copy), v23 (copy), v24 (copy), v25 (copy), DeviceUtil (copy), ServerBrowserConstants (copy)
        if v23:getValue() == p4.Page then
            return nil
        end

        if not DeviceUtil.isHoarceKat() then
            v25(v21, false, {
                skip = (p4.Page - 1) * ServerBrowserConstants.GAMES_PER_PAGE
            })
        end

        v24(p4.Page)
    end, { p4.Page })

    return src.createFragment()
end

return {
    ServerBrowserSearch = src2.new(src)(v20)
}
