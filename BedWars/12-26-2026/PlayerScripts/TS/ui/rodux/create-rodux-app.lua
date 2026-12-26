-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local StoreProvider = src2.StoreProvider
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientStore = RuntimeLib.import(script, script.Parent.Parent, "store").ClientStore

local function getPlayerGui() -- line: 9
    -- upvalues: Players (copy)
    local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

    while not PlayerGui do
        Players.LocalPlayer.ChildAdded:Wait()
        PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
    end

    return PlayerGui
end

return {
    BuildRoduxApp = function(p1, p2, p3, p4) -- BuildRoduxApp | line: 17
        -- upvalues: src (copy), src2 (copy), StoreProvider (copy), ClientStore (copy)
        local v1 = p2
        local v2 = p3

        if p2 == nil then
            v1 = {}
        end

        if p3 == nil then
            v2 = {}
        end

        local v3 = src2.connect(function(p5) -- line: 24
            -- upvalues: v1 (ref), p4 (copy)
            local v4 = p4

            if p4 ~= nil then
                v4 = p4.disableStore
            end

            local t1 = {
                store = if v4 == false then nil else p5
            }

            for v5, v6 in v1 do
                t1[v5] = v6
            end

            return t1
        end, function() -- line: 37
            -- upvalues: v2 (ref)
            local t2 = {}

            for v7, v8 in v2 do
                t2[v7] = v8
            end

            return t2
        end)(p1)

        return src.createElement(StoreProvider, {
            store = ClientStore
        }, { src.createElement(v3) })
    end,
    CreateRoduxApp = function(p6, p7, p8, p9, p10) -- CreateRoduxApp | line: 50
        -- upvalues: src (copy), src2 (copy), StoreProvider (copy), ClientStore (copy), getPlayerGui (copy)
        local v9 = p8
        local v10 = p9

        if p8 == nil then
            v9 = {}
        end

        if p9 == nil then
            v10 = {}
        end

        local v11 = if p10 == nil then p10 else p10.Parent

        if v11 == nil then
            v11 = getPlayerGui()
        end

        local v12 = src2.connect(function(p11) -- line: 66
            -- upvalues: v9 (ref), p10 (copy)
            local v13 = p10

            if p10 ~= nil then
                v13 = p10.disableStore
            end

            local t3 = {
                store = if v13 == false then nil else p11
            }

            for v14, v15 in v9 do
                t3[v14] = v15
            end

            return t3
        end, function() -- line: 79
            -- upvalues: v10 (ref)
            local t4 = {}

            for v16, v17 in v10 do
                t4[v16] = v17
            end

            return t4
        end)(p7)

        return src.mount(src.createElement(StoreProvider, {
            store = ClientStore
        }, { src.createElement(v12) }), v11, p6)
    end
}
