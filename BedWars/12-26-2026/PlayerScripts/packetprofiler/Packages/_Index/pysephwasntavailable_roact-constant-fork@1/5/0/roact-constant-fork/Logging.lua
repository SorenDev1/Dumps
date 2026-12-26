-- https://lua.expert

local v1 = true
local t1 = {}
local t2 = {}

local function indent(p1, p2) -- line: 24
    local v2 = ("\t"):rep(p2)

    return v2 .. p1:gsub("\n", "\n" .. v2)
end

local function indentLines(p3, p4) -- line: 34
    local t3 = {}

    for _, v3 in ipairs(p3) do
        local v4 = ("\t"):rep(p4)

        table.insert(t3, v4 .. v3:gsub("\n", "\n" .. v4))
    end

    return table.concat(t3, "\n")
end

local t4 = {
    __tostring = function(p5) -- __tostring | line: 50
        -- upvalues: indentLines (copy)
        local t5 = {
            "LogInfo {"
        }
        local v6 = #p5.errors
        local v7 = #p5.warnings
        local v8 = #p5.infos

        if v6 + v7 + v8 == 0 then
            table.insert(t5, "\t(no messages)")
        end

        if v6 > 0 then
            table.insert(t5, ("\tErrors (%d) {"):format(v6))
            table.insert(t5, indentLines(p5.errors, 2))
            table.insert(t5, "\t}")
        end

        if v7 > 0 then
            table.insert(t5, ("\tWarnings (%d) {"):format(v7))
            table.insert(t5, indentLines(p5.warnings, 2))
            table.insert(t5, "\t}")
        end

        if v8 > 0 then
            table.insert(t5, ("\tInfos (%d) {"):format(v8))
            table.insert(t5, indentLines(p5.infos, 2))
            table.insert(t5, "\t}")
        end

        table.insert(t5, "}")

        return table.concat(t5, "\n")
    end
}

local function createLogInfo() -- line: 84
    -- upvalues: t4 (copy)
    local t6 = {
        errors = {},
        warnings = {},
        infos = {}
    }

    setmetatable(t6, t4)

    return t6
end

local t7 = {}

function t7.capture(p6) -- line: 105
    -- upvalues: v1 (ref), t1 (copy), createLogInfo (copy)
    local v9 = createLogInfo()
    local v10 = v1

    v1 = false
    t1[v9] = true

    local ok, result = pcall(p6)

    t1[v9] = nil
    v1 = v10
    assert(ok, result)

    return v9
end

function t7.warn(p7, ...) -- line: 125
    -- upvalues: v1 (ref), t1 (copy)
    local v11 = p7:format(...)

    for v12 in pairs(t1) do
        table.insert(v12.warnings, v11)
    end

    local v13 = debug.traceback("", 2):sub(2)
    local v14 = ("\t"):rep(1)
    local v15 = ("%s\n%s"):format(v11, v14 .. v13:gsub("\n", "\n" .. v14))

    if v1 then
        warn(v15)
    end
end

function t7.warnOnce(p8, ...) -- line: 148
    -- upvalues: t2 (copy), t7 (copy)
    local v16 = debug.traceback()

    if not t2[v16] then
        t2[v16] = true
        t7.warn(p8, ...)
    end
end

return t7
