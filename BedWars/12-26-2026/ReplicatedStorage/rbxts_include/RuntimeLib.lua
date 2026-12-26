-- https://lua.expert

local Promise = require(script.Parent.Promise)
local RunService = game:GetService("RunService")
local t1 = {
    Promise = Promise
}

local function isPlugin(p1) -- line: 13
    -- upvalues: RunService (copy)
    return RunService:IsStudio() and p1:FindFirstAncestorWhichIsA("Plugin") ~= nil
end

function t1.getModule(p2, p3, p4) -- line: 17
    -- upvalues: RunService (copy)
    local v1, v2

    if p4 ~= nil then
        v1 = p3
        v2 = p4
    else
        v1 = "@rbxts"
        v2 = p3
    end

    if RunService:IsRunning() and RunService:IsClient() and (not RunService:IsStudio() or p2:FindFirstAncestorWhichIsA("Plugin") == nil) and not game:IsLoaded() then
        game.Loaded:Wait()
    end

    local v3 = p2
    local v4

    while true do
        local node_modules = v3:FindFirstChild("node_modules")

        if node_modules then
            local v5 = node_modules:FindFirstChild(v1)

            if v5 then
                v4 = v5:FindFirstChild(v2)

                if not not v4 then
                    break
                end
            end
        end

        v3 = v3.Parent

        if v3 == nil then
            error("roblox-ts: " .. "Could not find module: " .. v2, 2)

            return
        end
    end

    return v4
end

local t2 = {}
local t3 = {}

function t1.import(p5, p6, ...) -- line: 51
    -- upvalues: t1 (copy), t2 (copy), t3 (copy)
    local v6 = select("#", ...)
    local v7 = p6

    for i = 1, v6 do
        v7 = v7:WaitForChild((select(i, ...)))
    end

    if v7.ClassName ~= "ModuleScript" then
        error("roblox-ts: " .. "Failed to import! Expected ModuleScript, got " .. v7.ClassName, 2)
    end

    t3[p5] = v7

    local v8 = v7
    local n1 = 0

    while v8 do
        n1 += 1
        v8 = t3[v8]

        if v8 == v7 then
            local v9 = v8.Name

            for _ = 1, n1 do
                v8 = t3[v8]
                v9 ..= "  ⇒ " .. v8.Name
            end

            error("roblox-ts: " .. "Failed to import! Detected a circular dependency chain: " .. v9, 2)
        end
    end

    if not t2[v7] then
        if _G[v7] then
            error("roblox-ts: " .. "Invalid module access! Do you have multiple TS runtimes trying to import this? " .. v7:GetFullName(), 2)
        end

        _G[v7] = t1
        t2[v7] = true
    end

    local v10 = require(v7)

    if t3[p5] == v7 then
        t3[p5] = nil
    end

    return v10
end

function t1.instanceof(p7, p8) -- line: 111
    local v11 = type(p8) == "table"
    local v12 = if v11 then type(p8.instanceof) == "function" else nil

    if v11 and v12 then
        return p8.instanceof(p7)
    end

    if type(p7) ~= "table" then
        return false
    end

    local mt = getmetatable(p7)

    while true do
        if mt == nil then
            return false
        end

        if mt == p8 then
            break
        end

        local mt2 = getmetatable(mt)

        mt = if mt2 then mt2.__index else nil
    end

    return true
end

function t1.async(p9) -- line: 136
    -- upvalues: Promise (copy)
    return function(...) -- line: 137
        -- upvalues: p9 (copy), Promise (copy)
        local v13 = select("#", ...)
        local t4 = { ... }

        return Promise.new(function(p10, p11) -- line: 140
            -- upvalues: v13 (copy), t4 (copy), p9 (copy)
            coroutine.wrap(function() -- line: 141
                -- upvalues: p10 (copy), p11 (copy), v13 (copy), t4 (copy), p9 (copy)
                local _unpack = unpack
                local ok, result = pcall(p9, _unpack(t4, 1, v13))

                if ok then
                    p10(result)
                else
                    p11(result)
                end
            end)()
        end)
    end
end

function t1.await(p12) -- line: 153
    -- upvalues: Promise (copy)
    if not Promise.is(p12) then
        return p12
    end

    local v14, v15 = p12:awaitStatus()

    if v14 == Promise.Status.Resolved then
        return v15
    end

    if v14 == Promise.Status.Rejected then
        error(v15, 2)
    else
        error("The awaited Promise was cancelled", 2)
    end
end

local function bit_sign(p13) -- line: 170
    if bit32.btest(p13, 2147483648) then
        return p13 - 4294967296
    end

    return p13
end

function t1.bit_lrsh(p14, p15) -- line: 179
    local v16 = bit32.arshift(p14, p15)

    if bit32.btest(v16, 2147483648) then
        return v16 - 4294967296
    end

    return v16
end

t1.TRY_RETURN = 1
t1.TRY_BREAK = 2
t1.TRY_CONTINUE = 3

function t1.try(p16, p17, p18) -- line: 187
    local v17, v18

    local function v19(p19) -- line: 191
        -- upvalues: v17 (ref), v18 (ref)
        v17 = p19
        v18 = debug.traceback()
    end

    local v20, v21, v22 = xpcall(p16, v19)

    if not v20 and p17 then
        local v23, v24 = p17(v17, v18)

        if v23 then
            v22 = v24
            v21 = v23
        end
    end

    local v25 = v21
    local v26 = v22

    if p18 then
        v25, v26 = p18()

        if not v25 then
            v26 = v22
            v25 = v21
        end
    end

    return v25, v26
end

function t1.generator(p20) -- line: 211
    local v27 = coroutine.create(p20)

    return {
        next = function(...) -- next | line: 214
            -- upvalues: v27 (copy)
            if coroutine.status(v27) == "dead" then
                return {
                    done = true
                }
            end

            local v28, v29 = coroutine.resume(v27, ...)

            if v28 == false then
                error(v29, 2)
            end

            return {
                value = v29,
                done = coroutine.status(v27) == "dead"
            }
        end
    }
end

return t1
