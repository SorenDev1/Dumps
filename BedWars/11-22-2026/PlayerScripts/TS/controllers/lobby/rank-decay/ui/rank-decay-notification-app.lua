-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local RankDecayNotification = RuntimeLib.import(script, script.Parent, "rank-decay-notification").RankDecayNotification

local function v1(p1, p2) -- line: 9
    -- upvalues: Flamework (copy), src (copy), BedwarsAppIds (copy), RankDecayNotification (copy)
    local useCallback, useEffect = p2.useCallback, p2.useEffect
    local v2 = p2.useValue(false)
    local v3 = useCallback(function() -- line: 14
        -- upvalues: p1 (copy), v2 (copy), Flamework (copy), BedwarsAppIds (copy)
        if v2.value then
            return nil
        end

        v2.value = true

        local onClose = p1.onClose

        if onClose ~= nil then
            onClose()
        end

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.RANK_DECAY_NOTIFICATION_APP)
    end, { p1.onClose })

    useEffect(function() -- line: 25
        -- upvalues: p1 (copy), v3 (copy)
        local durationSeconds = p1.durationSeconds

        if durationSeconds == nil then
            return nil
        end

        local v4 = task.delay(durationSeconds, function() -- line: 30
            -- upvalues: v3 (copy)
            v3()
        end)

        return function() -- line: 33
            -- upvalues: v4 (copy)
            task.cancel(v4)
        end
    end, {
        p1.durationSeconds,
        v3
    })

    return src.createElement(RankDecayNotification, {
        title = p1.title,
        body = p1.body,
        accentColor = p1.accentColor,
        rankDivision = p1.rankDivision,
        onClose = v3
    })
end

local v5 = src2.new(src)(v1)

return {
    RankDecayNotificationApp = src3.connect(function(p3, p4) -- line: 46
        local t1 = {}

        for v6, v7 in p4 do
            t1[v6] = v7
        end

        t1.store = p3

        return t1
    end)(v5)
}
