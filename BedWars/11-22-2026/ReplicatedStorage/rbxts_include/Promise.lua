-- https://lua.expert

local t1 = {
    __mode = "k"
}

local function isCallable(p1) -- line: 10
    if type(p1) == "function" then
        return true
    end

    if type(p1) == "table" then
        local mt = getmetatable(p1)

        if mt and type((rawget(mt, "__call"))) == "function" then
            return true
        end
    end

    return false
end

local function makeEnum(p2, p3) -- line: 28
    local t2 = {}

    for _, v1 in ipairs(p3) do
        t2[v1] = v1
    end

    return (setmetatable(t2, {
        __index = function(_, p5) -- __index | line: 36
            -- upvalues: p2 (copy)
            error(string.format("%s is not in %s!", p5, p2), 2)
        end,
        __newindex = function() -- __newindex | line: 39
            -- upvalues: p2 (copy)
            error(string.format("Creating new members in %s is not allowed!", p2), 2)
        end
    }))
end

local t4 = {
    Kind = makeEnum("Promise.Error.Kind", { "ExecutionError", "AlreadyCancelled", "NotResolvedInTime", "TimedOut" })
}

t4.__index = t4

function t4.new(p6, p7) -- line: 64
    -- upvalues: t4 (copy)
    p6 = p6 or {}

    return (setmetatable({
        error = tostring(p6.error) or "[This error has no error text.]",
        trace = p6.trace,
        context = p6.context,
        kind = p6.kind,
        parent = p7,
        createdTick = os.clock(),
        createdTrace = debug.traceback()
    }, t4))
end

function t4.is(p8) -- line: 77
    if type(p8) == "table" then
        local mt = getmetatable(p8)

        if type(mt) == "table" then
            return rawget(p8, "error") ~= nil and type((rawget(mt, "extend"))) == "function"
        end
    end

    return false
end

function t4.isKind(p9, p10) -- line: 89
    -- upvalues: t4 (copy)
    assert(p10 ~= nil, "Argument #2 to Promise.Error.isKind must not be nil")

    return t4.is(p9) and p9.kind == p10
end

function t4.extend(p11, p12) -- line: 95
    -- upvalues: t4 (copy)
    p12 = p12 or {}
    p12.kind = p12.kind or p11.kind

    return t4.new(p12, p11)
end

function t4.getErrorChain(p13) -- line: 103
    local t6 = {
        p13
    }

    while t6[#t6].parent do
        table.insert(t6, t6[#t6].parent)
    end

    return t6
end

function t4.__tostring(p14) -- line: 113
    local t7 = { string.format("-- Promise.Error(%s) --", p14.kind or "?") }

    for _, v6 in ipairs(p14:getErrorChain()) do
        table.insert(t7, table.concat({
            v6.trace or v6.error,
            v6.context
        }, "\n"))
    end

    return table.concat(t7, "\n")
end

local function pack(...) -- line: 137
    return select("#", ...), { ... }
end

local function packResult(p15, ...) -- line: 144
    return p15, select("#", ...), { ... }
end

local function makeErrorHandler(p16) -- line: 148
    -- upvalues: t4 (copy)
    assert(p16 ~= nil, "traceback is nil")

    return function(p17) -- line: 151
        -- upvalues: p16 (copy), t4 (copy)
        if type(p17) == "table" then
            return p17
        end

        return t4.new({
            error = p17,
            kind = t4.Kind.ExecutionError,
            trace = debug.traceback(tostring(p17), 2),
            context = "Promise created at:\n\n" .. p16
        })
    end
end

local function runExecutor(p18, p19, ...) -- line: 171
    -- upvalues: t4 (copy), packResult (copy)
    assert(p18 ~= nil, "traceback is nil")

    local function v10(p20) -- line: 151
        -- upvalues: p18 (copy), t4 (copy)
        if type(p20) == "table" then
            return p20
        end

        return t4.new({
            error = p20,
            kind = t4.Kind.ExecutionError,
            trace = debug.traceback(tostring(p20), 2),
            context = "Promise created at:\n\n" .. p18
        })
    end

    return packResult(xpcall(p19, v10, ...))
end

local function createAdvancer(p21, p22, p23, p24) -- line: 179
    -- upvalues: runExecutor (copy)
    return function(...) -- line: 180
        -- upvalues: p21 (copy), p22 (copy), p23 (copy), p24 (copy), runExecutor (copy)
        local v11, v12, v13 = runExecutor(p21, p22, ...)

        if v11 then
            p23(unpack(v13, 1, v12))
        else
            p24(v13[1])
        end
    end
end

local function isEmpty(p25) -- line: 191
    return next(p25) == nil
end

local t9 = {
    Error = t4,
    Status = makeEnum("Promise.Status", { "Started", "Resolved", "Rejected", "Cancelled" }),
    _getTime = os.clock,
    _timeEvent = game:GetService("RunService").Heartbeat,
    _unhandledRejectionCallbacks = {},
    prototype = {}
}

t9.__index = t9.prototype

function t9._new(p26, p27, p28) -- line: 230
    -- upvalues: t1 (copy), runExecutor (copy), t9 (copy)
    if p28 ~= nil and not t9.is(p28) then
        error("Argument #2 to Promise.new must be a promise or nil", 2)
    end

    local t10 = {
        _values = nil,
        _valuesLength = -1,
        _unhandledRejection = true,
        _cancellationHook = nil,
        _source = p26,
        _status = t9.Status.Started,
        _queuedResolve = {},
        _queuedReject = {},
        _queuedFinally = {},
        _parent = p28,
        _consumers = setmetatable({}, t1)
    }

    if p28 and p28._status == t9.Status.Started then
        p28._consumers[t10] = true
    end

    setmetatable(t10, t9)

    local function resolve(...) -- line: 275
        -- upvalues: t10 (copy)
        t10:_resolve(...)
    end

    local function reject(...) -- line: 279
        -- upvalues: t10 (copy)
        t10:_reject(...)
    end

    local function onCancel(p29) -- line: 283
        -- upvalues: t10 (copy), t9 (copy)
        if p29 then
            if t10._status == t9.Status.Cancelled then
                p29()
            else
                t10._cancellationHook = p29
            end
        end

        return t10._status == t9.Status.Cancelled
    end

    coroutine.wrap(function() -- line: 295
        -- upvalues: p27 (copy), t10 (copy), resolve (copy), reject (copy), onCancel (copy), runExecutor (copy)
        local v14, _, v15 = runExecutor(t10._source, p27, resolve, reject, onCancel)

        if not v14 then
            reject(v15[1])
        end
    end)()

    return t10
end

function t9.new(p30) -- line: 338
    -- upvalues: t9 (copy)
    return t9._new(debug.traceback(nil, 2), p30)
end

function t9.__tostring(p31) -- line: 342
    return string.format("Promise(%s)", p31._status)
end

function t9.defer(p32) -- line: 364
    -- upvalues: runExecutor (copy), t9 (copy)
    local v16 = debug.traceback(nil, 2)

    return (t9._new(v16, function(p33, p34, p35) -- line: 367
        -- upvalues: p32 (copy), v16 (copy), runExecutor (copy), t9 (copy)
        local connection

        connection = t9._timeEvent:Connect(function() -- line: 369
            -- upvalues: p33 (copy), p34 (copy), p35 (copy), connection (ref), p32 (copy), v16 (copy), runExecutor (copy)
            connection:Disconnect()

            local v17, _, v18 = runExecutor(v16, p32, p33, p34, p35)

            if not v17 then
                p34(v18[1])
            end
        end)
    end))
end

t9.async = t9.defer

function t9.resolve(...) -- line: 407
    -- upvalues: pack (copy), t9 (copy)
    local v19, v20 = pack(...)

    return t9._new(debug.traceback(nil, 2), function(p36) -- line: 409
        -- upvalues: v19 (copy), v20 (copy)
        p36(unpack(v20, 1, v19))
    end)
end

function t9.reject(...) -- line: 424
    -- upvalues: pack (copy), t9 (copy)
    local v21, v22 = pack(...)

    return t9._new(debug.traceback(nil, 2), function(_, p38) -- line: 426
        -- upvalues: v21 (copy), v22 (copy)
        p38(unpack(v22, 1, v21))
    end)
end

function t9._try(p39, p40, ...) -- line: 435
    -- upvalues: pack (copy), t9 (copy)
    local v23, v24 = pack(...)

    return t9._new(p39, function(p41) -- line: 438
        -- upvalues: p40 (copy), v23 (copy), v24 (copy)
        p41(p40(unpack(v24, 1, v23)))
    end)
end

function t9.try(p42, ...) -- line: 466
    -- upvalues: t9 (copy)
    return t9._try(debug.traceback(nil, 2), p42, ...)
end

function t9._all(p43, p44, p45) -- line: 475
    -- upvalues: t9 (copy)
    if type(p44) ~= "table" then
        error(string.format("Please pass a list of promises to %s", "Promise.all"), 3)
    end

    for v25, v26 in pairs(p44) do
        if not t9.is(v26) then
            error(string.format("Non-promise value passed into %s at index %s", "Promise.all", (tostring(v25))), 3)
        end
    end

    if #p44 == 0 or p45 == 0 then
        return t9.resolve({})
    end

    return t9._new(p43, function(p46, p47, p48) -- line: 493
        -- upvalues: p44 (copy), p45 (copy)
        local t12 = {}
        local t13 = {}
        local n1 = 0
        local n2 = 0
        local v27 = false

        local function cancel() -- line: 504
            -- upvalues: t13 (copy)
            for _, v28 in ipairs(t13) do
                v28:cancel()
            end
        end

        local function resolveOne(p49, ...) -- line: 511
            -- upvalues: p46 (copy), t12 (copy), t13 (copy), n1 (ref), v27 (ref), p44 (copy), p45 (copy)
            if v27 then
                return
            end

            n1 += 1

            if p45 ~= nil then
                local v29 = n1

                t12[v29] = ...
            else
                t12[p49] = ...
            end

            local v30 = n1

            if not ((p45 or #p44) <= v30) then
                return
            end

            v27 = true
            p46(t12)

            for _, v31 in ipairs(t13) do
                v31:cancel()
            end
        end

        p48(cancel)

        for v32, v33 in ipairs(p44) do
            t13[v32] = v33:andThen(function(...) -- line: 536
                -- upvalues: resolveOne (copy), v32 (copy)
                resolveOne(v32, ...)
            end, function(...) -- line: 538
                -- upvalues: p47 (copy), t13 (copy), n2 (ref), v27 (ref), p44 (copy), p45 (copy)
                n2 += 1

                if p45 == nil or #p44 - n2 < p45 then
                    for _, v35 in ipairs(t13) do
                        v35:cancel()
                    end

                    v27 = true
                    p47(...)
                end
            end)
        end

        if v27 then
            for _, v36 in ipairs(t13) do
                v36:cancel()
            end
        end
    end)
end

function t9.all(p50) -- line: 580
    -- upvalues: t9 (copy)
    return t9._all(debug.traceback(nil, 2), p50)
end

function t9.fold(p51, p52, p53) -- line: 609
    -- upvalues: t9 (copy)
    assert(type(p51) == "table", "Bad argument #1 to Promise.fold: must be a table")

    local v38

    if type(p52) == "function" then
        v38 = true
    else
        local v39 = false

        if type(p52) == "table" then
            local mt = getmetatable(p52)

            if mt then
                v39 = type((rawget(mt, "__call"))) == "function"
            end
        end

        v38 = not not v39
    end

    assert(v38, "Bad argument #2 to Promise.fold: must be a function")

    local v40 = t9.resolve(p53)

    return t9.each(p51, function(p54, p55) -- line: 614
        -- upvalues: p52 (copy), v40 (ref)
        v40 = v40:andThen(function(p56) -- line: 615
            -- upvalues: p54 (copy), p55 (copy), p52 (copy)
            return p52(p56, p54, p55)
        end)
    end):andThen(function() -- line: 618
        -- upvalues: v40 (ref)
        return v40
    end)
end

function t9.some(p57, p58) -- line: 642
    -- upvalues: t9 (copy)
    assert(type(p58) == "number", "Bad argument #2 to Promise.some: must be a number")

    return t9._all(debug.traceback(nil, 2), p57, p58)
end

function t9.any(p59) -- line: 666
    -- upvalues: t9 (copy)
    return t9._all(debug.traceback(nil, 2), p59, 1):andThen(function(p60) -- line: 667
        return p60[1]
    end)
end

function t9.allSettled(p61) -- line: 688
    -- upvalues: t9 (copy)
    if type(p61) ~= "table" then
        error(string.format("Please pass a list of promises to %s", "Promise.allSettled"), 2)
    end

    for v43, v44 in pairs(p61) do
        if not t9.is(v44) then
            error(string.format("Non-promise value passed into %s at index %s", "Promise.allSettled", (tostring(v43))), 2)
        end
    end

    if #p61 == 0 then
        return t9.resolve({})
    end

    return t9._new(debug.traceback(nil, 2), function(p62, _, p64) -- line: 706
        -- upvalues: p61 (copy)
        local t14 = {}
        local t15 = {}
        local n3 = 0

        local function resolveOne(p65, ...) -- line: 716
            -- upvalues: p62 (copy), t14 (copy), n3 (ref), p61 (copy)
            n3 += 1
            t14[p65] = ...

            local v45 = n3

            if v45 >= #p61 then
                p62(t14)
            end
        end

        p64(function() -- line: 726
            -- upvalues: t15 (copy)
            for _, v46 in ipairs(t15) do
                v46:cancel()
            end
        end)

        for v47, v48 in ipairs(p61) do
            t15[v47] = v48:finally(function(...) -- line: 735
                -- upvalues: resolveOne (copy), v47 (copy)
                resolveOne(v47, ...)
            end)
        end
    end)
end

function t9.race(p66) -- line: 766
    -- upvalues: t9 (copy)
    assert(type(p66) == "table", string.format("Please pass a list of promises to %s", "Promise.race"))

    for v50, v51 in pairs(p66) do
        assert(t9.is(v51), string.format("Non-promise value passed into %s at index %s", "Promise.race", (tostring(v50))))
    end

    return t9._new(debug.traceback(nil, 2), function(p67, p68, p69) -- line: 773
        -- upvalues: p66 (copy)
        local t16 = {}
        local v54 = false

        local function cancel() -- line: 777
            -- upvalues: t16 (copy)
            for _, v55 in ipairs(t16) do
                v55:cancel()
            end
        end

        local function finalize(p70) -- line: 783
            -- upvalues: t16 (copy), v54 (ref)
            return function(...) -- line: 784
                -- upvalues: p70 (copy), t16 (copy), v54 (ref)
                for _, v56 in ipairs(t16) do
                    v56:cancel()
                end

                v54 = true

                return p70(...)
            end
        end

        if not p69(function(...) -- line: 784
            -- upvalues: p68 (copy), t16 (copy), v54 (ref)
            for _, v57 in ipairs(t16) do
                v57:cancel()
            end

            v54 = true

            return p68(...)
        end) then
            for v58, v59 in ipairs(p66) do
                t16[v58] = v59:andThen(function(...) -- line: 784
                    -- upvalues: p67 (copy), t16 (copy), v54 (ref)
                    for _, v61 in ipairs(t16) do
                        v61:cancel()
                    end

                    v54 = true

                    return p67(...)
                end, function(...) -- line: 784
                    -- upvalues: p68 (copy), t16 (copy), v54 (ref)
                    for _, v62 in ipairs(t16) do
                        v62:cancel()
                    end

                    v54 = true

                    return p68(...)
                end)
            end

            if v54 then
                for _, v63 in ipairs(t16) do
                    v63:cancel()
                end
            end
        end
    end)
end

function t9.each(p71, p72) -- line: 861
    -- upvalues: t4 (copy), t9 (copy)
    assert(type(p71) == "table", string.format("Please pass a list of promises to %s", "Promise.each"))

    local v65

    if type(p72) == "function" then
        v65 = true
    else
        local v66 = false

        if type(p72) == "table" then
            local mt = getmetatable(p72)

            if mt then
                v66 = type((rawget(mt, "__call"))) == "function"
            end
        end

        v65 = not not v66
    end

    assert(v65, string.format("Please pass a handler function to %s!", "Promise.each"))

    return t9._new(debug.traceback(nil, 2), function(p73, p74, p75) -- line: 865
        -- upvalues: p71 (copy), p72 (copy), t4 (copy), t9 (copy)
        local t17 = {}
        local t18 = {}
        local v67 = false

        local function cancel() -- line: 871
            -- upvalues: t18 (copy)
            for _, v68 in ipairs(t18) do
                v68:cancel()
            end
        end

        p75(function() -- line: 877
            -- upvalues: t18 (copy), v67 (ref)
            v67 = true

            for _, v69 in ipairs(t18) do
                v69:cancel()
            end
        end)

        local t19 = {}

        for v70, v71 in ipairs(p71) do
            if t9.is(v71) then
                if v71:getStatus() == t9.Status.Cancelled then
                    for _, v72 in ipairs(t18) do
                        v72:cancel()
                    end

                    return p74(t4.new({
                        error = "Promise is cancelled",
                        kind = t4.Kind.AlreadyCancelled,
                        context = string.format("The Promise that was part of the array at index %d passed into Promise.each was already cancelled when Promise.each began.\n\nThat Promise was created at:\n\n%s", v70, v71._source)
                    }))
                end

                if v71:getStatus() == t9.Status.Rejected then
                    for _, v73 in ipairs(t18) do
                        v73:cancel()
                    end

                    return p74(select(2, v71:await()))
                end

                local v74 = v71:andThen(function(...) -- line: 910
                    return ...
                end)

                table.insert(t18, v74)
                t19[v70] = v74
                continue
            end

            t19[v70] = v71
        end

        for v75, v76 in ipairs(t19) do
            local v77 = v76

            if t9.is(v76) then
                local v78

                v78, v77 = v76:await()

                if not v78 then
                    for _, v79 in ipairs(t18) do
                        v79:cancel()
                    end

                    return p74(v77)
                end
            end

            if v67 then
                return
            end

            local v80 = t9.resolve(p72(v77, v75))

            table.insert(t18, v80)

            local v81, v82 = v80:await()

            if not v81 then
                for _, v83 in ipairs(t18) do
                    v83:cancel()
                end

                return p74(v82)
            end

            t17[v75] = v82
        end

        p73(t17)
    end)
end

function t9.is(p76) -- line: 960
    -- upvalues: t9 (copy)
    if type(p76) ~= "table" then
        return false
    end

    local mt = getmetatable(p76)

    if mt == t9 then
        return true
    end

    if mt ~= nil then
        if type(mt) == "table" and type((rawget(mt, "__index"))) == "table" then
            local andThen = rawget(rawget(mt, "__index"), "andThen")
            local v84

            if type(andThen) == "function" then
                v84 = true
            else
                v84 = false

                if type(andThen) == "table" then
                    local mt = getmetatable(andThen)

                    if mt then
                        v84 = type((rawget(mt, "__call"))) == "function"
                    end
                end
            end

            if v84 then
                return true
            end
        end
    else
        local andThen = p76.andThen

        if type(andThen) == "function" then
            return true
        end

        if type(andThen) == "table" then
            local mt = getmetatable(andThen)

            if mt and type((rawget(mt, "__call"))) == "function" then
                return true
            end
        end
    end

    return false
end

function t9.promisify(p77) -- line: 1009
    -- upvalues: t9 (copy)
    return function(...) -- line: 1010
        -- upvalues: p77 (copy), t9 (copy)
        return t9._try(debug.traceback(nil, 2), p77, ...)
    end
end

local v85 = nil
local connection

function t9.delay(p78) -- line: 1040
    -- upvalues: t9 (copy), v85 (ref), connection (ref)
    local v86 = p78

    assert(type(p78) == "number", "Bad argument #1 to Promise.delay, must be a number.")

    if not (p78 >= 0.016666666666666666) or p78 == 1e999 then
        v86 = 0.016666666666666666
    end

    return t9._new(debug.traceback(nil, 2), function(p79, _, p81) -- line: 1048
        -- upvalues: v86 (ref), t9 (copy), v85 (ref), connection (ref)
        local v88 = t9._getTime()
        local v89 = v88 + v86
        local t20 = {
            resolve = p79,
            startTime = v88,
            endTime = v89
        }

        if connection ~= nil then
            if v85.endTime < v89 then
                local v92 = v85
                local next = v92.next

                while next ~= nil and next.endTime < v89 do
                    v92 = next
                    next = next.next
                end

                v92.next = t20
                t20.previous = v92

                if next ~= nil then
                    t20.next = next
                    next.previous = t20
                end
            else
                t20.next = v85
                v85.previous = t20
                v85 = t20
            end
        else
            v85 = t20
            connection = t9._timeEvent:Connect(function() -- line: 1060
                -- upvalues: t9 (copy), v85 (ref), connection (ref)
                local v90 = t9._getTime()

                while v85 ~= nil and v85.endTime < v90 do
                    local v91 = v85

                    v85 = v91.next

                    if v85 ~= nil then
                        v85.previous = nil
                    else
                        connection:Disconnect()
                        connection = nil
                    end

                    v91.resolve(t9._getTime() - v91.startTime)
                end
            end)
        end

        p81(function() -- line: 1105
            -- upvalues: t20 (copy), v85 (ref), connection (ref)
            local next = t20.next

            if v85 == t20 then
                if next ~= nil then
                    next.previous = nil
                else
                    connection:Disconnect()
                    connection = nil
                end

                v85 = next
            else
                local previous = t20.previous

                previous.next = next

                if next ~= nil then
                    next.previous = previous
                end
            end
        end)
    end)
end

function t9.prototype.timeout(p82, p83, p84) -- line: 1169
    -- upvalues: t4 (copy), t9 (copy)
    local v93 = debug.traceback(nil, 2)

    return t9.race({
        t9.delay(p83):andThen(function() -- line: 1173
            -- upvalues: p83 (copy), p84 (copy), v93 (copy), t4 (copy), t9 (copy)
            return t9.reject(p84 == nil and t4.new({
                error = "Timed out",
                kind = t4.Kind.TimedOut,
                context = string.format("Timeout of %d seconds exceeded.\n:timeout() called at:\n\n%s", p83, v93)
            }) or p84)
        end),
        p82
    })
end

function t9.prototype.getStatus(p85) -- line: 1193
    return p85._status
end

function t9.prototype._andThen(p86, p87, p88, p89) -- line: 1202
    -- upvalues: t4 (copy), runExecutor (copy), t9 (copy)
    p86._unhandledRejection = false

    return t9._new(p87, function(p90, p91) -- line: 1206
        -- upvalues: p86 (copy), p87 (copy), p88 (copy), p89 (copy), t4 (copy), runExecutor (copy), t9 (copy)
        local v94

        if p88 then
            v94 = function(...) -- line: 180
                -- upvalues: p90 (copy), p91 (copy), p87 (copy), p88 (copy), runExecutor (copy)
                local v95, v96, v97 = runExecutor(p87, p88, ...)

                if v95 then
                    p90(unpack(v97, 1, v96))
                else
                    p91(v97[1])
                end
            end
        else
            v94 = p90
        end

        local v98

        if p89 then
            v98 = function(...) -- line: 180
                -- upvalues: p90 (copy), p91 (copy), p87 (copy), p89 (copy), runExecutor (copy)
                local v99, v100, v101 = runExecutor(p87, p89, ...)

                if v99 then
                    p90(unpack(v101, 1, v100))
                else
                    p91(v101[1])
                end
            end
        else
            v98 = p91
        end

        if p86._status == t9.Status.Started then
            table.insert(p86._queuedResolve, v94)
            table.insert(p86._queuedReject, v98)
        elseif p86._status == t9.Status.Resolved then
            v94(unpack(p86._values, 1, p86._valuesLength))
        elseif p86._status == t9.Status.Rejected then
            v98(unpack(p86._values, 1, p86._valuesLength))
        elseif p86._status == t9.Status.Cancelled then
            p91(t4.new({
                error = "Promise is cancelled",
                kind = t4.Kind.AlreadyCancelled,
                context = "Promise created at\n\n" .. p87
            }))
        end
    end, p86)
end

function t9.prototype.andThen(p92, p93, p94) -- line: 1255
    local v102

    if p93 == nil or type(p93) == "function" then
        v102 = true
    else
        local v103 = false

        if type(p93) == "table" then
            local mt = getmetatable(p93)

            if mt then
                v103 = type((rawget(mt, "__call"))) == "function"
            end
        end

        v102 = not not v103
    end

    assert(v102, string.format("Please pass a handler function to %s!", "Promise:andThen"))

    local v104

    if p94 == nil or type(p94) == "function" then
        v104 = true
    else
        local v105 = false

        if type(p94) == "table" then
            local mt = getmetatable(p94)

            if mt then
                v105 = type((rawget(mt, "__call"))) == "function"
            end
        end

        v104 = not not v105
    end

    assert(v104, string.format("Please pass a handler function to %s!", "Promise:andThen"))

    return p92:_andThen(debug.traceback(nil, 2), p93, p94)
end

function t9.prototype.catch(p95, p96) -- line: 1275
    local v106

    if p96 == nil or type(p96) == "function" then
        v106 = true
    else
        local v107 = false

        if type(p96) == "table" then
            local mt = getmetatable(p96)

            if mt then
                v107 = type((rawget(mt, "__call"))) == "function"
            end
        end

        v106 = not not v107
    end

    assert(v106, string.format("Please pass a handler function to %s!", "Promise:catch"))

    return p95:_andThen(debug.traceback(nil, 2), nil, p96)
end

function t9.prototype.tap(p97, p98) -- line: 1296
    -- upvalues: pack (copy), t9 (copy)
    local v108

    if type(p98) == "function" then
        v108 = true
    else
        local v109 = false

        if type(p98) == "table" then
            local mt = getmetatable(p98)

            if mt then
                v109 = type((rawget(mt, "__call"))) == "function"
            end
        end

        v108 = not not v109
    end

    assert(v108, string.format("Please pass a handler function to %s!", "Promise:tap"))

    return p97:_andThen(debug.traceback(nil, 2), function(...) -- line: 1298
        -- upvalues: p98 (copy), pack (copy), t9 (copy)
        local v110 = p98(...)

        if not t9.is(v110) then
            return ...
        end

        local v111, v112 = pack(...)

        return v110:andThen(function() -- line: 1303
            -- upvalues: v111 (copy), v112 (copy)
            return unpack(v112, 1, v111)
        end)
    end)
end

function t9.prototype.andThenCall(p99, p100, ...) -- line: 1331
    -- upvalues: pack (copy)
    local v113

    if type(p100) == "function" then
        v113 = true
    else
        local v114 = false

        if type(p100) == "table" then
            local mt = getmetatable(p100)

            if mt then
                v114 = type((rawget(mt, "__call"))) == "function"
            end
        end

        v113 = not not v114
    end

    assert(v113, string.format("Please pass a handler function to %s!", "Promise:andThenCall"))

    local v115, v116 = pack(...)

    return p99:_andThen(debug.traceback(nil, 2), function() -- line: 1334
        -- upvalues: p100 (copy), v115 (copy), v116 (copy)
        return p100(unpack(v116, 1, v115))
    end)
end

function t9.prototype.andThenReturn(p101, ...) -- line: 1361
    -- upvalues: pack (copy)
    local v117, v118 = pack(...)

    return p101:_andThen(debug.traceback(nil, 2), function() -- line: 1363
        -- upvalues: v117 (copy), v118 (copy)
        return unpack(v118, 1, v117)
    end)
end

function t9.prototype.cancel(p102) -- line: 1379
    -- upvalues: t9 (copy)
    if p102._status ~= t9.Status.Started then
        return
    end

    p102._status = t9.Status.Cancelled

    if p102._cancellationHook then
        p102._cancellationHook()
    end

    if p102._parent then
        p102._parent:_consumerCancelled(p102)
    end

    for v119 in pairs(p102._consumers) do
        v119:cancel()
    end

    p102:_finalize()
end

function t9.prototype._consumerCancelled(p103, p104) -- line: 1405
    -- upvalues: t9 (copy)
    if p103._status == t9.Status.Started then
        p103._consumers[p104] = nil

        if next(p103._consumers) == nil then
            p103:cancel()
        end
    end
end

function t9.prototype._finally(p105, p106, p107, p108) -- line: 1421
    -- upvalues: runExecutor (copy), t9 (copy)
    if not p108 then
        p105._unhandledRejection = false
    end

    return t9._new(p106, function(p109, p110) -- line: 1427
        -- upvalues: p105 (copy), p106 (copy), p107 (copy), p108 (copy), runExecutor (copy), t9 (copy)
        local v120

        if p107 then
            v120 = function(...) -- line: 180
                -- upvalues: p109 (copy), p110 (copy), p106 (copy), p107 (copy), runExecutor (copy)
                local v121, v122, v123 = runExecutor(p106, p107, ...)

                if v121 then
                    p109(unpack(v123, 1, v122))
                else
                    p110(v123[1])
                end
            end
        else
            v120 = p109
        end

        if p108 then
            local v124 = v120

            v120 = function(...) -- line: 1435
                -- upvalues: p109 (copy), v124 (copy), p105 (copy), t9 (copy)
                if p105._status == t9.Status.Rejected then
                    return p109(p105)
                end

                return v124(...)
            end
        end

        if p105._status == t9.Status.Started then
            table.insert(p105._queuedFinally, v120)
        else
            v120(p105._status)
        end
    end, p105)
end

function t9.prototype.finally(p111, p112) -- line: 1485
    local v125

    if p112 == nil or type(p112) == "function" then
        v125 = true
    else
        local v126 = false

        if type(p112) == "table" then
            local mt = getmetatable(p112)

            if mt then
                v126 = type((rawget(mt, "__call"))) == "function"
            end
        end

        v125 = not not v126
    end

    assert(v125, string.format("Please pass a handler function to %s!", "Promise:finally"))

    return p111:_finally(debug.traceback(nil, 2), p112)
end

function t9.prototype.finallyCall(p113, p114, ...) -- line: 1499
    -- upvalues: pack (copy)
    local v127

    if type(p114) == "function" then
        v127 = true
    else
        local v128 = false

        if type(p114) == "table" then
            local mt = getmetatable(p114)

            if mt then
                v128 = type((rawget(mt, "__call"))) == "function"
            end
        end

        v127 = not not v128
    end

    assert(v127, string.format("Please pass a handler function to %s!", "Promise:finallyCall"))

    local v129, v130 = pack(...)

    return p113:_finally(debug.traceback(nil, 2), function() -- line: 1502
        -- upvalues: p114 (copy), v129 (copy), v130 (copy)
        return p114(unpack(v130, 1, v129))
    end)
end

function t9.prototype.finallyReturn(p115, ...) -- line: 1525
    -- upvalues: pack (copy)
    local v131, v132 = pack(...)

    return p115:_finally(debug.traceback(nil, 2), function() -- line: 1527
        -- upvalues: v131 (copy), v132 (copy)
        return unpack(v132, 1, v131)
    end)
end

function t9.prototype.done(p116, p117) -- line: 1548
    local v133

    if p117 == nil or type(p117) == "function" then
        v133 = true
    else
        local v134 = false

        if type(p117) == "table" then
            local mt = getmetatable(p117)

            if mt then
                v134 = type((rawget(mt, "__call"))) == "function"
            end
        end

        v133 = not not v134
    end

    assert(v133, string.format("Please pass a handler function to %s!", "Promise:done"))

    return p116:_finally(debug.traceback(nil, 2), p117, true)
end

function t9.prototype.doneCall(p118, p119, ...) -- line: 1562
    -- upvalues: pack (copy)
    local v135

    if type(p119) == "function" then
        v135 = true
    else
        local v136 = false

        if type(p119) == "table" then
            local mt = getmetatable(p119)

            if mt then
                v136 = type((rawget(mt, "__call"))) == "function"
            end
        end

        v135 = not not v136
    end

    assert(v135, string.format("Please pass a handler function to %s!", "Promise:doneCall"))

    local v137, v138 = pack(...)

    return p118:_finally(debug.traceback(nil, 2), function() -- line: 1565
        -- upvalues: p119 (copy), v137 (copy), v138 (copy)
        return p119(unpack(v138, 1, v137))
    end, true)
end

function t9.prototype.doneReturn(p120, ...) -- line: 1588
    -- upvalues: pack (copy)
    local v139, v140 = pack(...)

    return p120:_finally(debug.traceback(nil, 2), function() -- line: 1590
        -- upvalues: v139 (copy), v140 (copy)
        return unpack(v140, 1, v139)
    end, true)
end

function t9.prototype.awaitStatus(p121) -- line: 1602
    -- upvalues: t9 (copy)
    p121._unhandledRejection = false

    if p121._status == t9.Status.Started then
        local BindableEvent = Instance.new("BindableEvent")

        p121:finally(function() -- line: 1608
            -- upvalues: BindableEvent (copy)
            BindableEvent:Fire()
        end)
        BindableEvent.Event:Wait()
        BindableEvent:Destroy()
    end

    if p121._status == t9.Status.Resolved then
        return p121._status, unpack(p121._values, 1, p121._valuesLength)
    end

    if p121._status ~= t9.Status.Rejected then
        return p121._status
    end

    return p121._status, unpack(p121._values, 1, p121._valuesLength)
end

local function awaitHelper(p122, ...) -- line: 1625
    -- upvalues: t9 (copy)
    return p122 == t9.Status.Resolved, ...
end

function t9.prototype.await(p123) -- line: 1650
    -- upvalues: awaitHelper (copy)
    return awaitHelper(p123:awaitStatus())
end

local function expectHelper(p124, ...) -- line: 1654
    -- upvalues: t9 (copy)
    if p124 ~= t9.Status.Resolved then
        error(if ... == nil then "Expected Promise rejected with no value." else ..., 3)
    end

    return ...
end

function t9.prototype.expect(p125) -- line: 1687
    -- upvalues: expectHelper (copy)
    return expectHelper(p125:awaitStatus())
end

t9.prototype.awaitValue = t9.prototype.expect

function t9.prototype._unwrap(p126) -- line: 1701
    -- upvalues: t9 (copy)
    if p126._status == t9.Status.Started then
        error("Promise has not resolved or rejected.", 2)
    end

    return p126._status == t9.Status.Resolved, unpack(p126._values, 1, p126._valuesLength)
end

function t9.prototype._resolve(p127, ...) -- line: 1711
    -- upvalues: t4 (copy), pack (copy), t9 (copy)
    if p127._status == t9.Status.Started then
        if t9.is((...)) then
            if select("#", ...) > 1 then
                local v142 = string.format("When returning a Promise from andThen, extra arguments are discarded! See:\n\n%s", p127._source)

                warn(v142)
            end

            local v143 = ...
            local v145 = v143:andThen(function(...) -- line: 1732
                -- upvalues: p127 (copy)
                p127:_resolve(...)
            end, function(...) -- line: 1734
                -- upvalues: p127 (copy), v143 (copy), t4 (copy)
                local v146 = v143._values[1]

                if v143._error then
                    v146 = t4.new({
                        context = "[No stack trace available as this Promise originated from an older version of the Promise library (< v2)]",
                        error = v143._error,
                        kind = t4.Kind.ExecutionError
                    })
                end

                if t4.isKind(v146, t4.Kind.ExecutionError) then
                    return p127:_reject(v146:extend({
                        error = "This Promise was chained to a Promise that errored.",
                        trace = "",
                        context = string.format("The Promise at:\n\n%s\n...Rejected because it was chained to the following Promise, which encountered an error:\n", p127._source)
                    }))
                end

                p127:_reject(...)
            end)

            if v145._status == t9.Status.Cancelled then
                p127:cancel()
            elseif v145._status == t9.Status.Started then
                p127._parent = v145
                v145._consumers[p127] = true
            end
        else
            p127._status = t9.Status.Resolved

            local v147, v148 = pack(...)

            p127._valuesLength = v147
            p127._values = v148

            for _, v149 in ipairs(p127._queuedResolve) do
                coroutine.wrap(v149)(...)
            end

            p127:_finalize()
        end
    elseif t9.is((...)) then
        (...):_consumerCancelled(p127)
    end
end

function t9.prototype._reject(p128, ...) -- line: 1782
    -- upvalues: pack (copy), t9 (copy)
    if p128._status ~= t9.Status.Started then
        return
    end

    p128._status = t9.Status.Rejected

    local v150, v151 = pack(...)

    p128._valuesLength = v150
    p128._values = v151

    local _queuedReject = p128._queuedReject

    if next(_queuedReject) ~= nil then
        for _, v156 in ipairs(p128._queuedReject) do
            coroutine.wrap(v156)(...)
        end
    else
        local v153 = tostring((...))

        coroutine.wrap(function() -- line: 1804
            -- upvalues: p128 (copy), v153 (copy), t9 (copy)
            t9._timeEvent:Wait()

            if p128._unhandledRejection then
                local v154 = string.format("Unhandled Promise rejection:\n\n%s\n\n%s", v153, p128._source)

                for _, v155 in ipairs(t9._unhandledRejectionCallbacks) do
                    task.spawn(v155, p128, unpack(p128._values, 1, p128._valuesLength))
                end

                if not t9.TEST then
                    warn(v154)
                end
            end
        end)()
    end

    p128:_finalize()
end

function t9.prototype._finalize(p129) -- line: 1836
    -- upvalues: t9 (copy)
    for _, v157 in ipairs(p129._queuedFinally) do
        coroutine.wrap(v157)(p129._status)
    end

    p129._queuedFinally = nil
    p129._queuedReject = nil
    p129._queuedResolve = nil

    if not t9.TEST then
        p129._parent = nil
        p129._consumers = nil
    end
end

function t9.prototype.now(p130, p131) -- line: 1871
    -- upvalues: t4 (copy), t9 (copy)
    local v158 = debug.traceback(nil, 2)

    if p130._status == t9.Status.Resolved then
        return p130:_andThen(v158, function(...) -- line: 1874
            return ...
        end)
    end

    return t9.reject(p131 == nil and t4.new({
        error = "This Promise was not resolved in time for :now()",
        kind = t4.Kind.NotResolvedInTime,
        context = ":now() was called at:\n\n" .. v158
    }) or p131)
end

function t9.retry(p132, p133, ...) -- line: 1915
    -- upvalues: t9 (copy)
    local v159

    if type(p132) == "function" then
        v159 = true
    else
        local v160 = false

        if type(p132) == "table" then
            local mt = getmetatable(p132)

            if mt then
                v160 = type((rawget(mt, "__call"))) == "function"
            end
        end

        v159 = not not v160
    end

    assert(v159, "Parameter #1 to Promise.retry must be a function")
    assert(type(p133) == "number", "Parameter #2 to Promise.retry must be a number")

    local t21 = { ... }
    local v162 = select("#", ...)

    return t9.resolve(p132(...)):catch(function(...) -- line: 1921
        -- upvalues: p132 (copy), p133 (copy), t21 (copy), v162 (copy), t9 (copy)
        if p133 > 0 then
            return t9.retry(p132, p133 - 1, unpack(t21, 1, v162))
        end

        return t9.reject(...)
    end)
end

function t9.retryWithDelay(p134, p135, p136, ...) -- line: 1942
    -- upvalues: t9 (copy)
    local v164

    if type(p134) == "function" then
        v164 = true
    else
        local v165 = false

        if type(p134) == "table" then
            local mt = getmetatable(p134)

            if mt then
                v165 = type((rawget(mt, "__call"))) == "function"
            end
        end

        v164 = not not v165
    end

    assert(v164, "Parameter #1 to Promise.retry must be a function")
    assert(type(p135) == "number", "Parameter #2 (times) to Promise.retry must be a number")
    assert(type(p136) == "number", "Parameter #3 (seconds) to Promise.retry must be a number")

    local t22 = { ... }
    local v168 = select("#", ...)

    return t9.resolve(p134(...)):catch(function(...) -- line: 1949
        -- upvalues: p134 (copy), p135 (copy), p136 (copy), t22 (copy), v168 (copy), t9 (copy)
        if p135 > 0 then
            t9.delay(p136):await()

            return t9.retryWithDelay(p134, p135 - 1, p136, unpack(t22, 1, v168))
        end

        return t9.reject(...)
    end)
end

function t9.fromEvent(p137, p138) -- line: 1984
    -- upvalues: t9 (copy)
    local v170 = p138 or function() -- line: 1985
        return true
    end

    return t9._new(debug.traceback(nil, 2), function(p139, _, p141) -- line: 1989
        -- upvalues: v170 (copy), p137 (copy)
        local connection
        local v171 = false

        local function disconnect() -- line: 1993
            -- upvalues: connection (ref)
            connection:Disconnect()
            connection = nil
        end

        connection = p137:Connect(function(...) -- line: 2002
            -- upvalues: p139 (copy), connection (ref), v171 (ref), v170 (copy)
            local v172 = v170(...)

            if v172 == true then
                p139(...)

                if connection then
                    connection:Disconnect()
                    connection = nil
                else
                    v171 = true
                end
            elseif type(v172) ~= "boolean" then
                error("Promise.fromEvent predicate should always return a boolean")
            end
        end)

        if v171 and connection then
            return disconnect()
        end

        p141(disconnect)
    end)
end

function t9.onUnhandledRejection(p142) -- line: 2036
    -- upvalues: t9 (copy)
    table.insert(t9._unhandledRejectionCallbacks, p142)

    return function() -- line: 2039
        -- upvalues: p142 (copy), t9 (copy)
        local v173 = table.find(t9._unhandledRejectionCallbacks, p142)

        if v173 then
            table.remove(t9._unhandledRejectionCallbacks, v173)
        end
    end
end

return t9
