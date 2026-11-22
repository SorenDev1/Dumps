-- https://lua.expert

local MathUtil = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "util", "math-util").MathUtil
local t1 = {
    "collapsed",
    "problems",
    "console"
}

local function makeDefaultScriptEditorPreferences() -- line: 17
    return {
        fontSize = 16,
        openEditorsRatio = 0.3333333333333333,
        bottomPanelHeight = 190,
        bottomPanelState = "collapsed"
    }
end

local function sanitizeNumber(p1, p2, p3, p4) -- line: 25
    -- upvalues: MathUtil (copy)
    if MathUtil.isFiniteNumber(p1) then
        return (math.clamp(p1, p3, p4))
    end

    return p2
end

local function sanitizeInteger(p5, p6, p7, p8) -- line: 31
    -- upvalues: MathUtil (copy)
    if MathUtil.isFiniteNumber(p5) then
        return (math.clamp(math.round(p5), p7, p8))
    end

    return p6
end

local function sanitizeOptionalInteger(p9, p10, p11) -- line: 37
    -- upvalues: MathUtil (copy)
    return if p9 ~= nil and MathUtil.isFiniteNumber(p9) then math.clamp(math.round(p9), p10, p11) else nil
end

local function sanitizeScriptEditorPreferences(p12) -- line: 43
    -- upvalues: MathUtil (copy)
    local t2 = {
        fontSize = 16,
        openEditorsRatio = 0.3333333333333333,
        bottomPanelHeight = 190,
        bottomPanelState = "collapsed"
    }

    if type(p12) ~= "table" then
        return t2
    end

    local explorerWidth = p12.explorerWidth
    local v3 = if explorerWidth ~= nil and MathUtil.isFiniteNumber(explorerWidth) then math.clamp(math.round(explorerWidth), 180, 360) else nil
    local fontSize = p12.fontSize
    local fontSize2 = t2.fontSize

    if MathUtil.isFiniteNumber(fontSize) then
        fontSize2 = math.clamp(math.round(fontSize), 12, 28)
    end

    local t3 = {
        fontSize = fontSize2
    }
    local t4 = if v3 == nil then {} else {
        explorerWidth = v3
    }

    for v6, v7 in t4 do
        t3[v6] = v7
    end

    local openEditorsRatio = p12.openEditorsRatio
    local openEditorsRatio2 = t2.openEditorsRatio

    t3.openEditorsRatio = if MathUtil.isFiniteNumber(openEditorsRatio) then math.clamp(openEditorsRatio, 0.05, 0.95) else openEditorsRatio2

    local bottomPanelHeight = p12.bottomPanelHeight
    local bottomPanelHeight2 = t2.bottomPanelHeight

    if bottomPanelHeight2 == nil then
        bottomPanelHeight2 = 190
    end

    t3.bottomPanelHeight = if MathUtil.isFiniteNumber(bottomPanelHeight) then math.clamp(math.round(bottomPanelHeight), 120, 2160) else bottomPanelHeight2
    t3.bottomPanelState = if p12.bottomPanelState == "problems" or p12.bottomPanelState == "console" then p12.bottomPanelState else "collapsed"

    return t3
end

return {
    SCRIPT_EDITOR_DEFAULT_FONT_SIZE = 16,
    SCRIPT_EDITOR_MIN_FONT_SIZE = 12,
    SCRIPT_EDITOR_MAX_FONT_SIZE = 28,
    SCRIPT_EDITOR_MIN_EXPLORER_WIDTH = 180,
    SCRIPT_EDITOR_MAX_EXPLORER_WIDTH = 360,
    SCRIPT_EDITOR_DEFAULT_OPEN_EDITORS_RATIO = 0.3333333333333333,
    SCRIPT_EDITOR_MIN_OPEN_EDITORS_RATIO = 0.05,
    SCRIPT_EDITOR_MAX_OPEN_EDITORS_RATIO = 0.95,
    SCRIPT_EDITOR_DEFAULT_BOTTOM_PANEL_HEIGHT = 190,
    SCRIPT_EDITOR_MIN_BOTTOM_PANEL_HEIGHT = 120,
    SCRIPT_EDITOR_MAX_BOTTOM_PANEL_HEIGHT = 2160,
    makeDefaultScriptEditorPreferences = makeDefaultScriptEditorPreferences,
    sanitizeScriptEditorPreferences = sanitizeScriptEditorPreferences,
    mergeScriptEditorPreferences = function(p13, p14) -- mergeScriptEditorPreferences | line: 70
        -- upvalues: sanitizeScriptEditorPreferences (copy)
        local t5 = {}

        for v9, v10 in p13 do
            t5[v9] = v10
        end

        for v11, v12 in p14 do
            t5[v11] = v12
        end

        return (sanitizeScriptEditorPreferences(t5))
    end,
    SCRIPT_EDITOR_BOTTOM_PANEL_STATES = t1
}
