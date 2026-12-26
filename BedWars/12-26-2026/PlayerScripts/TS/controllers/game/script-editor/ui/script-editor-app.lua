-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DarkBackground, Empty, SlideIn = out.ColorUtil, out.DarkBackground, out.Empty, out.SlideIn
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContextActionService, Players, RunService, UserInputService = services.ContextActionService, services.Players, services.RunService, services.UserInputService
local Workspace = services.Workspace
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "script-editor-preferences")
local SCRIPT_EDITOR_DEFAULT_BOTTOM_PANEL_HEIGHT, SCRIPT_EDITOR_DEFAULT_FONT_SIZE, SCRIPT_EDITOR_MAX_EXPLORER_WIDTH, SCRIPT_EDITOR_MIN_BOTTOM_PANEL_HEIGHT = v1.SCRIPT_EDITOR_DEFAULT_BOTTOM_PANEL_HEIGHT, v1.SCRIPT_EDITOR_DEFAULT_FONT_SIZE, v1.SCRIPT_EDITOR_MAX_EXPLORER_WIDTH, v1.SCRIPT_EDITOR_MIN_BOTTOM_PANEL_HEIGHT
local SCRIPT_EDITOR_MIN_EXPLORER_WIDTH = v1.SCRIPT_EDITOR_MIN_EXPLORER_WIDTH
local ScriptDiagnosticSeverity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "types", "script-diagnostic").ScriptDiagnosticSeverity
local lib = RuntimeLib.import(script, script.Parent.Parent, "lib")
local buildSyntaxHighlightCacheFrameBudgeted, getRequiredScriptName, getScriptLanguageVersion, getScriptRequiredScriptNames = lib.buildSyntaxHighlightCacheFrameBudgeted, lib.getRequiredScriptName, lib.getScriptLanguageVersion, lib.getScriptRequiredScriptNames
local lintScriptFrameBudgeted, ScriptDocument = lib.lintScriptFrameBudgeted, lib.ScriptDocument
local InfoView = RuntimeLib.import(script, script.Parent, "info", "info-view").InfoView
local getScriptDisplayName = RuntimeLib.import(script, script.Parent, "script-client-types").getScriptDisplayName
local v2 = RuntimeLib.import(script, script.Parent, "script-editor-component")
local getScriptEditorLineHeight, SCRIPT_EDITOR_BREADCRUMB_HEIGHT, ScriptEditorComponent, SCRIPT_EDITOR_STATUS_BAR_HEIGHT = v2.getScriptEditorLineHeight, v2.SCRIPT_EDITOR_BREADCRUMB_HEIGHT, v2.ScriptEditorComponent, v2.SCRIPT_EDITOR_STATUS_BAR_HEIGHT
local v3 = RuntimeLib.import(script, script.Parent, "script-editor-bottom-panel")
local SCRIPT_EDITOR_BOTTOM_PANEL_HEADER_HEIGHT, ScriptEditorBottomPanel = v3.SCRIPT_EDITOR_BOTTOM_PANEL_HEADER_HEIGHT, v3.ScriptEditorBottomPanel
local ScriptEditorResizeIndicator = RuntimeLib.import(script, script.Parent, "script-editor-resize-indicator").ScriptEditorResizeIndicator
local ScriptEditorTopBar = RuntimeLib.import(script, script.Parent, "script-editor-top-bar").ScriptEditorTopBar
local resolveScriptEditorTabShortcut = RuntimeLib.import(script, script.Parent, "script-editor-tab-shortcuts").resolveScriptEditorTabShortcut
local v4 = RuntimeLib.import(script, script.Parent, "script-editor-ui-scale")
local sanitizeScriptEditorUiScale, scaleScriptEditorUi = v4.sanitizeScriptEditorUiScale, v4.scaleScriptEditorUi
local ScriptList = RuntimeLib.import(script, script.Parent, "script-list").ScriptList
local SyncView = RuntimeLib.import(script, script.Parent, "sync-view").SyncView

local function v5(p1, p2, p3) -- line: 53
    -- upvalues: getRequiredScriptName (copy)
    local t1 = {}

    for v6, v7 in p2 do
        t1[v6] = v7
    end

    local t2 = {}

    for v8, v9 in p1 do
        t2[v8] = getRequiredScriptName(v9.scriptName)
    end

    return {
        languageVersion = p3,
        sources = t1,
        names = t2
    }
end

local function v10(p4) -- line: 70
    -- upvalues: getScriptRequiredScriptNames (copy)
    local t3 = {}

    for v11, v12 in p4.names do
        t3[v12] = v11
    end

    local t4 = {}

    for v13, v14 in p4.sources do
        for v15 in getScriptRequiredScriptNames(v14) do
            local v16 = t3[v15]

            if v16 ~= nil then
                local v17 = t4[v16] or {}

                v17[v13] = true
                t4[v16] = v17
            end
        end
    end

    return t4
end

local function v18(p5, p6) -- line: 89
    -- upvalues: v10 (copy)
    local t5 = {}

    if p5 == nil or p5.languageVersion ~= p6.languageVersion then
        for v19 in p6.sources do
            t5[v19] = true
        end
    else
        for v20, v21 in p6.sources do
            if p5.sources[v20] ~= v21 or p5.names[v20] ~= p6.names[v20] then
                t5[v20] = true
            end
        end

        for v22 in p5.sources do
            if p6.sources[v22] == nil then
                t5[v22] = true
            end
        end
    end

    local t6 = {}
    local t7 = {}

    for v23 in t5 do
        t6[v23] = true
        table.insert(t7, v23)
    end

    if #t7 ~= 0 then
        local v24 = v10(p6)
        local v25 = if p5 == nil then nil else v10(p5)

        while #t7 ~= 0 do
            local v26 = #t7
            local v27 = t7[v26]

            t7[v26] = nil

            for _, v28 in { v24, v25 } do
                if v28 ~= nil then
                    local v29 = v28[v27]

                    if v29 ~= nil then
                        for v30 in v29 do
                            if t6[v30] == nil then
                                t6[v30] = true
                                table.insert(t7, v30)
                            end
                        end
                    end
                end
            end
        end
    end

    return t6
end

local t8 = {}

local function v31(p7) -- line: 161
    -- upvalues: SCRIPT_EDITOR_DEFAULT_FONT_SIZE (copy), sanitizeScriptEditorUiScale (copy)
    return sanitizeScriptEditorUiScale(p7 / SCRIPT_EDITOR_DEFAULT_FONT_SIZE)
end

local function v32(p8) -- line: 164
    -- upvalues: v31 (copy)
    return (math.max(1, v31(p8)))
end

local function v33(p9, p10) -- line: 167
    -- upvalues: SCRIPT_EDITOR_MAX_EXPLORER_WIDTH (copy), SCRIPT_EDITOR_MIN_EXPLORER_WIDTH (copy)
    return (math.max(SCRIPT_EDITOR_MIN_EXPLORER_WIDTH, (math.min(SCRIPT_EDITOR_MAX_EXPLORER_WIDTH, p9 / p10 - 360))))
end

local function v36(p11, p12, p13) -- line: 171
    local n1 = 0

    for _ in p11 do
        n1 += 1
    end

    local n2 = 0

    for _ in p12 do
        n2 += 1
    end

    if n1 ~= n2 then
        return p12
    end

    for v37, v38 in p12 do
        local v39 = p11[v37]

        if v39 == nil or not p13(v39, v38) then
            return p12
        end
    end

    return p11
end

local function v40() -- line: 195
    -- upvalues: UserInputService (copy)
    return UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)
end

local function v41(p14, p15) -- line: 198
    -- upvalues: Workspace (copy), SCRIPT_EDITOR_MAX_EXPLORER_WIDTH (copy), SCRIPT_EDITOR_MIN_EXPLORER_WIDTH (copy)
    if p14 == nil then
        return 240
    end

    local CurrentCamera = Workspace.CurrentCamera

    if CurrentCamera ~= nil then
        CurrentCamera = CurrentCamera.ViewportSize.X
    end

    if CurrentCamera == nil then
        return (math.clamp(p14, SCRIPT_EDITOR_MIN_EXPLORER_WIDTH, SCRIPT_EDITOR_MAX_EXPLORER_WIDTH))
    end

    return (math.clamp(p14, SCRIPT_EDITOR_MIN_EXPLORER_WIDTH, (math.max(SCRIPT_EDITOR_MIN_EXPLORER_WIDTH, (math.min(SCRIPT_EDITOR_MAX_EXPLORER_WIDTH, CurrentCamera / p15 - 360))))))
end

local function v45(p16, p17) -- line: 213
    -- upvalues: MapUtil (copy), ColorUtil (copy), DarkBackground (copy), Empty (copy), SlideIn (copy), KnitClient (copy), Maid (copy), src (copy), ContextActionService (copy), Players (copy), RunService (copy), UserInputService (copy), Workspace (copy), ClientStore (copy), SCRIPT_EDITOR_DEFAULT_BOTTOM_PANEL_HEIGHT (copy), SCRIPT_EDITOR_DEFAULT_FONT_SIZE (copy), SCRIPT_EDITOR_MAX_EXPLORER_WIDTH (copy), SCRIPT_EDITOR_MIN_BOTTOM_PANEL_HEIGHT (copy), SCRIPT_EDITOR_MIN_EXPLORER_WIDTH (copy), ScriptDiagnosticSeverity (copy), buildSyntaxHighlightCacheFrameBudgeted (copy), getRequiredScriptName (copy), getScriptLanguageVersion (copy), lintScriptFrameBudgeted (copy), ScriptDocument (copy), InfoView (copy), getScriptDisplayName (copy), getScriptEditorLineHeight (copy), SCRIPT_EDITOR_BREADCRUMB_HEIGHT (copy), ScriptEditorComponent (copy), SCRIPT_EDITOR_STATUS_BAR_HEIGHT (copy), SCRIPT_EDITOR_BOTTOM_PANEL_HEADER_HEIGHT (copy), ScriptEditorBottomPanel (copy), ScriptEditorResizeIndicator (copy), ScriptEditorTopBar (copy), resolveScriptEditorTabShortcut (copy), sanitizeScriptEditorUiScale (copy), scaleScriptEditorUi (copy), ScriptList (copy), SyncView (copy), v5 (copy), v18 (copy), t8 (copy), v31 (copy), v36 (copy)
    local useEffect, useMemo, useState, useValue = p17.useEffect, p17.useMemo, p17.useState, p17.useValue
    local v46 = getScriptLanguageVersion()
    local v47 = useMemo(function() -- line: 219
        -- upvalues: p16 (copy), KnitClient (copy)
        local runtime = p16.runtime

        if runtime ~= nil then
            runtime = runtime.getScriptEditorPreferences()
        end

        if runtime == nil then
            runtime = KnitClient.Controllers.ScriptEditorController:getScriptEditorPreferences()
        end

        return runtime
    end, { p16.runtime })
    local v48 = v47.explorerWidth
    local v49 = math.max(1, v31(v47.fontSize))
    local v50, v51, v52, bottomPanelHeight

    if v48 ~= nil then
        v51 = Workspace.CurrentCamera

        if v51 ~= nil then
            v51 = v51.ViewportSize.X
        end

        if v51 ~= nil then
            bottomPanelHeight = v51 / v49 - 360
            v52 = math.max(SCRIPT_EDITOR_MIN_EXPLORER_WIDTH, (math.min(SCRIPT_EDITOR_MAX_EXPLORER_WIDTH, bottomPanelHeight)))
            v50 = math.clamp(v48, SCRIPT_EDITOR_MIN_EXPLORER_WIDTH, v52)
        else
            v50 = math.clamp(v48, SCRIPT_EDITOR_MIN_EXPLORER_WIDTH, SCRIPT_EDITOR_MAX_EXPLORER_WIDTH)
        end
    else
        v50 = 240
    end

    local v54, v55 = useState(v50)
    local v56

    v48, v56 = useState(false)

    local v57

    v51, v57 = useState(false)

    local v58

    v52, v58 = useState(v47.fontSize)

    local v59, v60 = useState(v47.bottomPanelState)

    bottomPanelHeight = v47.bottomPanelHeight

    if bottomPanelHeight == nil then
        bottomPanelHeight = SCRIPT_EDITOR_DEFAULT_BOTTOM_PANEL_HEIGHT
    end

    local v61, v62 = useState(bottomPanelHeight)
    local v63, v64 = useState(false)
    local v65, v66 = useState(false)
    local v67, v68 = useState(0)
    local v69, v70 = useState({})
    local v71, v72 = useState(nil)
    local v73 = useValue(v69)
    local v74 = useValue(0)
    local v75 = useValue(nil)
    local v76 = useValue(src.createRef())
    local v77 = useValue(src.createRef())
    local v78 = useValue(src.createRef())
    local v79 = useValue(v54)
    local v80 = useValue(v47.explorerWidth)
    local v81 = useValue(false)
    local v82 = useValue(Maid.new())
    local v83 = useValue(Maid.new())
    local v84 = useValue(v61)
    local v85 = useValue(false)
    local v86 = useValue(0)
    local v87 = useValue(nil)
    local v88 = useValue(function() -- line: 260
        return false
    end)
    local v89 = useValue({})
    local v90 = useValue(p16.scriptCollaborationParticipants)
    local v91 = useValue(p16.scriptCollaborationPresences)

    v90.value = v36(v90.value, p16.scriptCollaborationParticipants, function(p18, p19) -- line: 266
        return p18 == p19
    end)
    v91.value = v36(v91.value, p16.scriptCollaborationPresences, function(p20, p21) -- line: 270
        return p20.scriptId == p21.scriptId
    end)
    v79.value = v54
    v84.value = v61
    v73.value = v69

    local v92 = sanitizeScriptEditorUiScale(v52 / SCRIPT_EDITOR_DEFAULT_FONT_SIZE)
    local v93 = math.max(1, v31(v52))
    local v94 = scaleScriptEditorUi(35, v92)
    local v95 = scaleScriptEditorUi(v54, v92)

    v54 = p16.scriptCollaborationStatus == "live" and p16.scriptCollaborationConnectionId ~= nil

    local v96 = p16.scriptId ~= nil and not p16.infoOpen and not p16.syncOpen
    local v97 = useMemo(function() -- line: 282
        -- upvalues: p16 (copy), KnitClient (copy), ClientStore (copy)
        if p16.runtime then
            return p16.runtime
        end

        return {
            getDocumentRevision = function(p22) -- getDocumentRevision | line: 287
                -- upvalues: KnitClient (copy)
                return KnitClient.Controllers.ScriptEditorController:getDocumentRevision(p22)
            end,
            nextDocumentRevision = function(p23) -- nextDocumentRevision | line: 290
                -- upvalues: KnitClient (copy)
                return KnitClient.Controllers.ScriptEditorController:nextDocumentRevision(p23)
            end,
            updateScriptContents = function(p24, p25) -- updateScriptContents | line: 293
                -- upvalues: ClientStore (copy)
                return ClientStore:dispatch({
                    type = "GameUpdateScript",
                    updateFromServer = false,
                    scriptUpdates = {
                        {
                            scriptId = p24,
                            scriptContents = p25
                        }
                    }
                })
            end,
            setEditInProgress = function(p26, p27) -- setEditInProgress | line: 303
                -- upvalues: ClientStore (copy)
                return ClientStore:dispatch({
                    type = "GameSetScriptEditInProgress",
                    scriptId = p26,
                    editInProgress = p27
                })
            end,
            requestValidation = function(p28, p29, p30) -- requestValidation | line: 310
                -- upvalues: KnitClient (copy)
                return KnitClient.Controllers.ScriptEditorController:requestScriptValidation(p28, p29, p30)
            end,
            editScriptContents = function(p31, p32, p33) -- editScriptContents | line: 313
                -- upvalues: KnitClient (copy)
                return KnitClient.Controllers.ScriptEditorController:editScriptContents(p31, p32, p33)
            end,
            setScriptsRunning = function(p34) -- setScriptsRunning | line: 316
                -- upvalues: KnitClient (copy)
                return KnitClient.Controllers.ScriptEditorController:setScriptsRunning(p34)
            end,
            setConsoleOpen = function(p35) -- setConsoleOpen | line: 319
                -- upvalues: ClientStore (copy)
                return ClientStore:dispatch({
                    type = "GameSetConsoleOpen",
                    open = p35
                })
            end,
            clearConsole = function() -- clearConsole | line: 325
                -- upvalues: KnitClient (copy)
                return KnitClient.Controllers.ScriptEditorController:clearConsole()
            end,
            executeConsoleCommand = function(p36) -- executeConsoleCommand | line: 328
                -- upvalues: KnitClient (copy)
                return KnitClient.Controllers.ScriptEditorController:executeConsoleCommand(p36)
            end,
            consumeRunDiagnostic = function(p37) -- consumeRunDiagnostic | line: 331
                -- upvalues: KnitClient (copy)
                return KnitClient.Controllers.ScriptEditorController:consumeRunDiagnostic(p37)
            end,
            getScriptEditorPreferences = function() -- getScriptEditorPreferences | line: 334
                -- upvalues: KnitClient (copy)
                return KnitClient.Controllers.ScriptEditorController:getScriptEditorPreferences()
            end,
            updateScriptEditorPreferences = function(p38) -- updateScriptEditorPreferences | line: 337
                -- upvalues: KnitClient (copy)
                return KnitClient.Controllers.ScriptEditorController:updateScriptEditorPreferences(p38)
            end,
            flushScriptEditorPreferences = function() -- flushScriptEditorPreferences | line: 340
                -- upvalues: KnitClient (copy)
                return KnitClient.Controllers.ScriptEditorController:flushScriptEditorPreferences()
            end,
            closeEditor = function() -- closeEditor | line: 343
                -- upvalues: KnitClient (copy)
                return KnitClient.Controllers.ScriptEditorController:closeScriptEditor()
            end,
            collaboration = {
                localTextChanged = function(p39, p40, p41, p42) -- localTextChanged | line: 347
                    -- upvalues: KnitClient (copy)
                    return KnitClient.Controllers.ScriptCollaborationController:localTextChanged(p39, p40, p41, p42)
                end,
                getPendingTextTransition = function(p43, p44, p45) -- getPendingTextTransition | line: 350
                    -- upvalues: KnitClient (copy)
                    return KnitClient.Controllers.ScriptCollaborationController:getPendingTextTransition(p43, p44, p45)
                end,
                acknowledgeRenderedText = function(p46, p47) -- acknowledgeRenderedText | line: 353
                    -- upvalues: KnitClient (copy)
                    return KnitClient.Controllers.ScriptCollaborationController:acknowledgeRenderedText(p46, p47)
                end,
                discardRecoveryConflict = function(p48) -- discardRecoveryConflict | line: 356
                    -- upvalues: KnitClient (copy)
                    return KnitClient.Controllers.ScriptCollaborationController:discardRecoveryConflict(p48)
                end,
                updatePresence = function(p49, p50, p51, p52, p53) -- updatePresence | line: 359
                    -- upvalues: KnitClient (copy)
                    return KnitClient.Controllers.ScriptCollaborationController:updatePresence(p49, p50, p51, p52, p53)
                end,
                follow = function(p54) -- follow | line: 362
                    -- upvalues: KnitClient (copy)
                    return KnitClient.Controllers.ScriptCollaborationController:follow(p54)
                end,
                stopFollowing = function() -- stopFollowing | line: 365
                    -- upvalues: KnitClient (copy)
                    return KnitClient.Controllers.ScriptCollaborationController:stopFollowing()
                end
            },
            openScript = function(p55) -- openScript | line: 369
                -- upvalues: ClientStore (copy)
                return ClientStore:dispatch({
                    type = "GameSetOpenScript",
                    scriptId = p55
                })
            end,
            setScriptLoaded = function(p56, p57) -- setScriptLoaded | line: 375
                -- upvalues: ClientStore (copy)
                return ClientStore:dispatch({
                    type = "GameSetScriptLoaded",
                    scriptId = p56,
                    loaded = p57
                })
            end,
            createScript = function(p58) -- createScript | line: 382
                -- upvalues: KnitClient (copy)
                return KnitClient.Controllers.ScriptEditorController:createScript(p58)
            end,
            renameScript = function(p59, p60) -- renameScript | line: 385
                -- upvalues: KnitClient (copy)
                return KnitClient.Controllers.ScriptEditorController:renameScript(p59, p60)
            end,
            deleteScript = function(p61) -- deleteScript | line: 388
                -- upvalues: KnitClient (copy)
                return KnitClient.Controllers.ScriptEditorController:deleteScript(p61)
            end,
            openInfo = function() -- openInfo | line: 391
                -- upvalues: ClientStore (copy)
                return ClientStore:dispatch({
                    type = "GameSetScriptInfoOpen",
                    open = true
                })
            end,
            openSync = function() -- openSync | line: 397
                -- upvalues: ClientStore (copy)
                return ClientStore:dispatch({
                    type = "GameSetScriptSyncOpen",
                    open = true
                })
            end,
            getScriptNameColor = function(p62) -- getScriptNameColor | line: 403
                -- upvalues: KnitClient (copy)
                return KnitClient.Controllers.ScriptEditorController:getScriptNameColor(p62)
            end,
            editorUnmounted = function() -- editorUnmounted | line: 406
                -- upvalues: KnitClient (copy)
                return KnitClient.Controllers.ScriptEditorController:handleEditorUnmounted()
            end
        }
    end, {
        p16.runtime,
        p16.AppId
    })

    useEffect(function() -- line: 411
        -- upvalues: v80 (copy), v81 (copy), v83 (copy), v84 (copy), v85 (copy), v97 (copy)
        return function() -- line: 412
            -- upvalues: v80 (copy), v81 (copy), v83 (copy), v84 (copy), v85 (copy), v97 (copy)
            v97.setConsoleOpen(false)

            if v81.value and v80.value ~= nil then
                v97.updateScriptEditorPreferences({
                    explorerWidth = v80.value
                })
            end

            if v85.value then
                v97.updateScriptEditorPreferences({
                    bottomPanelHeight = v84.value
                })
            end

            v83.value:DoCleaning()
            v97.flushScriptEditorPreferences()

            local editorUnmounted = v97.editorUnmounted

            if editorUnmounted ~= nil then
                editorUnmounted()
            end
        end
    end, { v97 })
    useEffect(function() -- line: 432
        -- upvalues: p16 (copy), v59 (copy), v97 (copy)
        local v98 = not p16.infoOpen and not p16.syncOpen and v59 == "console"

        if p16.consoleOpen ~= v98 then
            v97.setConsoleOpen(v98)
        end
    end, {
        v97,
        v59,
        p16.consoleOpen,
        p16.infoOpen,
        p16.syncOpen
    })
    useEffect(function() -- line: 438
        -- upvalues: p16 (copy), v59 (copy), v64 (copy), v66 (copy), v83 (copy), v84 (copy), v85 (copy), v97 (copy)
        if not p16.infoOpen and not p16.syncOpen and v59 ~= "collapsed" then
            return nil
        end

        v64(false)

        if not v85.value then
            return nil
        end

        v83.value:DoCleaning()
        v85.value = false
        v66(false)
        v97.updateScriptEditorPreferences({
            bottomPanelHeight = v84.value
        })
    end, {
        v97,
        v59,
        p16.infoOpen,
        p16.syncOpen
    })

    local v99 = ""
    local editInProgress, v100, v101, v102, v103

    for v104, v105 in p16.scripts do
        v101 = tostring(v104)
        v102 = v105.scriptName
        v103 = v105.loaded

        local v106 = tostring(v103)

        editInProgress = v105.editInProgress

        local v107 = tostring(editInProgress)

        v100 = v105.knownSyntaxError ~= nil
        v99 ..= v101 .. ":" .. v102 .. ":" .. v106 .. ":" .. v107 .. ":" .. tostring(v100) .. "\n"
    end

    local v108 = useMemo(function() -- line: 458
        -- upvalues: p16 (copy), MapUtil (copy)
        return MapUtil.values(p16.scripts)
    end, {
        p16.scripts,
        v99
    })
    local v109 = useMemo(function() -- line: 461
        -- upvalues: v108 (copy)
        local function v110(p63) -- line: 462
            return p63.loaded
        end

        local t9 = {}
        local n3 = 0

        for v111, v112 in v108 do
            local _ = v111 - 1

            if v112.loaded == true then
                n3 += 1
                t9[n3] = v112
            end
        end

        return t9
    end, { v108 })
    local v113 = useMemo(function() -- line: 477
        -- upvalues: p16 (copy), getRequiredScriptName (copy)
        local t10 = {}

        for v114, v115 in p16.scripts do
            local v116 = getRequiredScriptName(v115.scriptName)
            local v117 = p16.scriptContents[v114]

            if v117 == nil then
                v117 = ""
            end

            t10[v116] = v117
        end

        return {
            scripts = t10
        }
    end, {
        p16.scripts,
        p16.scriptContents,
        p16.scriptAnalysisUpdateId
    })

    local function v118(p64) -- line: 491
        -- upvalues: p16 (copy), v97 (copy), ScriptEditorComponent (copy)
        if p64 ~= p16.scriptId or p16.infoOpen or p16.syncOpen then
            local collaboration = v97.collaboration

            if collaboration ~= nil then
                collaboration.stopFollowing()
            end
        end

        v97.openScript(p64)

        if p64 ~= nil and p64 == p16.scriptId and not p16.infoOpen and not p16.syncOpen then
            task.defer(function() -- line: 502
                -- upvalues: p64 (copy), ScriptEditorComponent (copy)
                return ScriptEditorComponent:focusEditor(p64)
            end)
        end
    end

    local function v119() -- line: 507
        -- upvalues: p16 (copy), v97 (copy)
        if not p16.infoOpen then
            local collaboration = v97.collaboration

            if collaboration ~= nil then
                collaboration.stopFollowing()
            end
        end

        v97.openInfo()
    end

    local function v120() -- line: 516
        -- upvalues: p16 (copy), v97 (copy)
        if not p16.syncOpen then
            local collaboration = v97.collaboration

            if collaboration ~= nil then
                collaboration.stopFollowing()
            end
        end

        v97.openSync()
    end

    local function v121(p65) -- line: 525
        -- upvalues: p16 (copy), v97 (copy), v109 (copy), v118 (copy)
        local t11 = {}

        for _, v122 in p65 do
            t11[v122] = true
        end

        if p16.scriptId ~= nil and t11[p16.scriptId] ~= nil and not p16.infoOpen and not p16.syncOpen then
            local n4 = -1

            for v123, v124 in v109 do
                local _ = v123 - 1

                if v124.scriptId == p16.scriptId == true then
                    n4 = v123 - 1
                    break
                end
            end

            local v125

            for v126, v127 in v109 do
                if (n4 < v126 - 1 and t11[v127.scriptId] == nil) == true then
                    v125 = v127
                    break
                end
            end

            if v125 == nil then
                local t12 = {}
                local n5 = 0

                for v128, v129 in v109 do
                    if (v128 - 1 < n4 and t11[v129.scriptId] == nil) == true then
                        n5 += 1
                        t12[n5] = v129
                    end
                end

                local v130 = #t12

                v125 = t12[v130]
                t12[v130] = nil
            end

            if v125 ~= nil then
                v125 = v125.scriptId
            end

            v118(v125)
        end

        for v131 in t11 do
            v97.setScriptLoaded(v131, false)
        end
    end

    v101 = function(p66) -- line: 608
        -- upvalues: v121 (copy)
        return v121({ p66 })
    end

    local function v132(p67) -- line: 611
        -- upvalues: p16 (copy), v97 (copy), v54 (ref), ScriptEditorComponent (copy)
        if not v54 or ScriptEditorComponent:saveOpenDocument(p67) ~= nil then
            return nil
        end

        local v133 = p16.scripts[p67]
        local v134 = p16.scriptContents[p67]

        if v133 ~= nil then
            v133 = v133.editInProgress
        end

        if not v133 or v134 == nil then
            return nil
        end

        local v135 = v97.getDocumentRevision(p67)

        v97.requestValidation(p67, v134, v135)
        v97.editScriptContents(p67, v134, v135)
    end

    local function v136() -- line: 639
        -- upvalues: p16 (copy), v132 (copy), v54 (ref)
        if not v54 then
            return nil
        end

        for v137, v138 in p16.scripts do
            if v138.editInProgress then
                v132(v137)
            end
        end
    end

    v88.value = function(p68) -- line: 649
        -- upvalues: p16 (copy), v72 (copy), v78 (copy), v86 (copy), v87 (copy), v97 (copy), v109 (copy), v121 (copy), v54 (ref), v96 (copy), UserInputService (copy), resolveScriptEditorTabShortcut (copy)
        if p68.KeyCode == Enum.KeyCode.LeftControl or p68.KeyCode == Enum.KeyCode.RightControl then
            return false
        end

        if p68.KeyCode ~= Enum.KeyCode.F5 or v96 then
            local FocusedTextBox = UserInputService:GetFocusedTextBox()

            if FocusedTextBox == nil or FocusedTextBox == v78.value:getValue() then
                local value = v87.value
                local v139 = resolveScriptEditorTabShortcut(p68.KeyCode, UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl), os.clock(), value)

                v87.value = v139.chordExpiresAt

                if v139.command ~= nil then
                    local command = v139.command

                    if command == "close-active" then
                        if p16.scriptId == nil or p16.infoOpen or p16.syncOpen then
                            return false
                        end

                        v121({ p16.scriptId })
                    elseif command == "close-all" then
                        local function v140(p69) -- line: 682
                            return p69.scriptId
                        end

                        local v142 = table.create(#v109)

                        for v143, v144 in v109 do
                            local _ = v143 - 1

                            v142[v143] = v144.scriptId
                        end

                        v121(v142)
                    elseif command == "close-saved" then
                        local function v145(p70) -- line: 695
                            return not p70.editInProgress
                        end

                        local t13 = {}
                        local n6 = 0

                        for v146, v147 in v109 do
                            local _ = v146 - 1

                            if not v147.editInProgress == true then
                                n6 += 1
                                t13[n6] = v147
                            end
                        end

                        local function v148(p71) -- line: 709
                            return p71.scriptId
                        end

                        local v150 = table.create(#t13)

                        for v151, v152 in t13 do
                            local _ = v151 - 1

                            v150[v151] = v152.scriptId
                        end

                        v121(v150)
                    elseif command == "rename-active" then
                        if not v54 or p16.scriptId == nil or p16.infoOpen or p16.syncOpen then
                            return false
                        end

                        local t14 = {
                            scriptId = p16.scriptId
                        }

                        v86.value += 1
                        t14.requestId = v86.value
                        v72(t14)
                    end
                end

                return v139.handled
            end

            v87.value = nil

            return false
        end

        v87.value = nil

        if not p16.scriptsRunning then
            return false
        end

        v97.setScriptsRunning(false)

        return true
    end

    useEffect(function() -- line: 740
        -- upvalues: v87 (copy), v88 (copy), ContextActionService (copy), UserInputService (copy)
        local t15 = {}

        ContextActionService:BindActionAtPriority("ScriptEditorTabShortcuts", function(_, p73, p74) -- line: 754
            -- upvalues: t15 (copy), v88 (copy)
            local v153

            if p73 == Enum.UserInputState.Begin then
                v153 = t15[p74.KeyCode]

                if v153 == nil then
                    v153 = v88.value(p74)
                    t15[p74.KeyCode] = v153
                end
            else
                v153 = t15[p74.KeyCode] == true
            end

            if p73 == Enum.UserInputState.End or p73 == Enum.UserInputState.Cancel then
                t15[p74.KeyCode] = nil
            end

            if v153 then
                return Enum.ContextActionResult.Sink
            end

            return Enum.ContextActionResult.Pass
        end, false, Enum.ContextActionPriority.High.Value + 101, Enum.UserInputType.Keyboard)

        local connection = UserInputService.InputBegan:Connect(function(p75) -- line: 769
            -- upvalues: t15 (copy), v87 (copy), v88 (copy)
            if p75.UserInputType ~= Enum.UserInputType.Keyboard then
                v87.value = nil

                return
            end

            if t15[p75.KeyCode] == nil then
                local v154 = v88.value(p75)

                t15[p75.KeyCode] = v154
            end
        end)
        local connection2 = UserInputService.InputEnded:Connect(function(p76) -- line: 776
            -- upvalues: t15 (copy)
            task.defer(function() -- line: 777
                -- upvalues: p76 (copy), t15 (copy)
                local KeyCode = p76.KeyCode
                local v155 = t15[KeyCode] ~= nil

                t15[KeyCode] = nil

                return v155
            end)
        end)
        local connection3 = UserInputService.WindowFocusReleased:Connect(function() -- line: 786
            -- upvalues: t15 (copy), v87 (copy)
            table.clear(t15)
            v87.value = nil
        end)

        return function() -- line: 790
            -- upvalues: connection (copy), connection2 (copy), connection3 (copy), v87 (copy), ContextActionService (copy)
            ContextActionService:UnbindAction("ScriptEditorTabShortcuts")
            connection:Disconnect()
            connection2:Disconnect()
            connection3:Disconnect()
            v87.value = nil
        end
    end, {})

    local function v156(p77) -- line: 798
        -- upvalues: p16 (copy), v97 (copy), v121 (copy), v54 (ref)
        if not v54 then
            return nil
        end

        local v157 = p16.scripts[p77]

        if v157 ~= nil then
            v157 = v157.loaded
        end

        if v157 then
            v121({ p77 })
        end

        v97.deleteScript(p77)
    end

    v102 = function(p78) -- line: 813
        -- upvalues: v97 (copy), v54 (ref)
        if v54 then
            v97.createScript(p78)
        end
    end

    local function v158(p79, p80) -- line: 818
        -- upvalues: v97 (copy), v54 (ref)
        if v54 then
            v97.renameScript(p79, p80)
        end
    end

    local v159 = useMemo(function() -- line: 823
        -- upvalues: p16 (copy), v46 (copy), v69 (copy), v97 (copy), ScriptDiagnosticSeverity (copy)
        local t16 = {}

        for v160 in p16.scripts do
            local v161 = v97.getDocumentRevision(v160)
            local v162 = p16.scriptDiagnostics[v160] or {};

            ({})[1] = v161

            local t17 = {}
            local n7 = 0

            for v163, v164 in v162 do
                local _ = v163 - 1

                if v164.revision == v161 == true then
                    n7 += 1
                    t17[n7] = v164
                end
            end

            for _, v165 in t17 do
                table.insert(t16, v165)
            end

            local function v166(p81) -- line: 845
                -- upvalues: ScriptDiagnosticSeverity (copy)
                return p81.severity == ScriptDiagnosticSeverity.ERROR
            end

            local v167 = false

            for v168, v169 in t17 do
                local _ = v168 - 1

                if v169.severity == ScriptDiagnosticSeverity.ERROR then
                    v167 = true
                    break
                end
            end

            if not v167 then
                local v170 = v69[v160]

                if v170 ~= nil and v170.source == p16.scriptContents[v160] and v170.revision == v161 and v170.languageVersion == v46 then
                    for _, v171 in v170.diagnostics do
                        if v171.revision == v161 then
                            table.insert(t16, v171)
                        end
                    end
                end
            end
        end

        return t16
    end, {
        v97,
        p16.scriptDiagnostics,
        p16.scriptUpdateId,
        v69,
        v46
    })
    local v172 = useMemo(function() -- line: 873
        -- upvalues: p16 (copy), v89 (copy), getScriptDisplayName (copy), v36 (copy)
        local t18 = {}

        for v173, v174 in p16.scripts do
            t18[v173] = getScriptDisplayName(v174.scriptName)
        end

        v89.value = v36(v89.value, t18, function(p82, p83) -- line: 879
            return p82 == p83
        end)

        return v89.value
    end, {
        p16.scripts,
        p16.scriptUpdateId
    })

    useEffect(function() -- line: 884
        -- upvalues: p16 (copy), v46 (copy), v70 (copy), v73 (copy), v74 (copy), v75 (copy), v97 (copy), v113 (copy), ScriptDiagnosticSeverity (copy), buildSyntaxHighlightCacheFrameBudgeted (copy), getScriptLanguageVersion (copy), lintScriptFrameBudgeted (copy), ScriptDocument (copy), v5 (copy), v18 (copy)
        v74.value += 1

        local value = v74.value

        task.delay(0.75, function() -- line: 887
            -- upvalues: value (copy), p16 (copy), v46 (copy), v70 (copy), v73 (copy), v74 (copy), v75 (copy), v97 (copy), v113 (copy), ScriptDiagnosticSeverity (copy), buildSyntaxHighlightCacheFrameBudgeted (copy), getScriptLanguageVersion (copy), lintScriptFrameBudgeted (copy), ScriptDocument (copy), v5 (copy), v18 (copy)
            if value ~= v74.value or v46 ~= getScriptLanguageVersion() then
                return nil
            end

            local v175 = v5(p16.scripts, p16.scriptContents, v46)
            local v176 = v18(v75.value, v175)

            for v177, v178 in v175.sources do
                local v179 = v73.value[v177]
                local v180 = (if v179 == nil then v179 else v179.source) ~= v178

                if not v180 then
                    v180 = v179.revision ~= v97.getDocumentRevision(v177) or v179.languageVersion ~= v46
                end

                if v180 then
                    v176[v177] = true
                end
            end

            for v181 in v176 do
                if value ~= v74.value then
                    return nil
                end

                if v181 ~= p16.scriptId then
                    local v182 = v175.sources[v181]

                    if v182 ~= nil then
                        local v183 = v97.getDocumentRevision(v181)

                        if p16.scriptDiagnosticRevisions[v181] ~= v183 then
                            v97.requestValidation(v181, v182, v183)
                        end

                        local function v184() -- line: 922
                            -- upvalues: value (copy), v46 (copy), v74 (copy), getScriptLanguageVersion (copy)
                            if value == v74.value then
                                return v46 ~= getScriptLanguageVersion()
                            end

                            return true
                        end

                        local v185 = buildSyntaxHighlightCacheFrameBudgeted(v182, v184)

                        if v185 == nil or value ~= v74.value or v46 ~= getScriptLanguageVersion() then
                            return nil
                        end

                        local v186 = false

                        for v187, v188 in p16.scriptDiagnostics[v181] or {} do
                            local _ = v187 - 1

                            if v188.revision == v183 and v188.severity == ScriptDiagnosticSeverity.ERROR then
                                v186 = true
                                break
                            end
                        end

                        local v189 = lintScriptFrameBudgeted(v182, {
                            scriptId = v181,
                            revision = v183,
                            tokens = v185.tokens,
                            document = ScriptDocument.new(v182),
                            hasSyntaxError = v186,
                            autocompleteWorkspace = v113
                        }, v184)

                        if v189 == nil or value ~= v74.value or v46 ~= getScriptLanguageVersion() then
                            return nil
                        end

                        v70(function(p84) -- line: 954
                            -- upvalues: v182 (copy), v183 (copy), v189 (copy), v181 (copy), p16 (copy), v46 (copy)
                            local v190 = p84[v181]

                            if (if v190 == nil then v190 else v190.source) == v182 and v190.revision == v183 and v190.languageVersion == v46 and v190.diagnostics == v189 then
                                return p84
                            end

                            local t19 = {}

                            for v191, v192 in p84 do
                                if p16.scripts[v191] ~= nil then
                                    t19[v191] = v192
                                end
                            end

                            t19[v181] = {
                                source = v182,
                                revision = v183,
                                languageVersion = v46,
                                diagnostics = v189
                            }

                            return t19
                        end)
                    end
                end
            end

            if value == v74.value then
                v75.value = v175
            end
        end)

        return function() -- line: 987
            -- upvalues: value (copy), v74 (copy)
            if v74.value == value then
                v74.value += 1
            end
        end
    end, {
        p16.scriptAnalysisUpdateId,
        p16.scriptId,
        v97,
        v46,
        v113
    })
    useEffect(function() -- line: 993
        -- upvalues: p16 (copy), KnitClient (copy), Players (copy)
        if not Players.LocalPlayer or p16.runtime then
            return nil
        end

        local v193 = KnitClient.Controllers.ShiftLockController:registerShiftLockControlDisabler("script-editor")

        return function() -- line: 998
            -- upvalues: v193 (copy)
            return v193:DoCleaning()
        end
    end, { p16.runtime })
    useEffect(function() -- line: 1002
        -- upvalues: p16 (copy), KnitClient (copy)
        if p16.runtime then
            return nil
        end

        KnitClient.Controllers.HotbarController:hideHotbar("script-editor")

        return function() -- line: 1007
            -- upvalues: KnitClient (copy)
            return KnitClient.Controllers.HotbarController:unhideHotbar("script-editor")
        end
    end, { p16.runtime })
    useEffect(function() -- line: 1011
        -- upvalues: v55 (copy), v76 (copy), v80 (copy), v82 (copy), v93 (copy), Maid (copy), SCRIPT_EDITOR_MAX_EXPLORER_WIDTH (copy), SCRIPT_EDITOR_MIN_EXPLORER_WIDTH (copy)
        local v194 = Maid.new()
        local v195 = v76.value:getValue()

        local function v196() -- line: 1014
            -- upvalues: v195 (copy), v55 (copy), v80 (copy), v93 (copy), SCRIPT_EDITOR_MAX_EXPLORER_WIDTH (copy), SCRIPT_EDITOR_MIN_EXPLORER_WIDTH (copy)
            if not v195 then
                return nil
            end

            local v199 = math.max(SCRIPT_EDITOR_MIN_EXPLORER_WIDTH, (math.min(SCRIPT_EDITOR_MAX_EXPLORER_WIDTH, v195.AbsoluteSize.X / v93 - 360)))
            local value = v80.value
            local v200 = math.min(260, v199)
            local v201 = math.min(210, v200)

            v55(if value == nil then math.clamp(v195.AbsoluteSize.X * 0.12 / v93, v201, v200) else math.clamp(value, SCRIPT_EDITOR_MIN_EXPLORER_WIDTH, v199))
        end

        if v195 then
            v194:GiveTask(v195:GetPropertyChangedSignal("AbsoluteSize"):Connect(v196))
            v196()
        end

        return function() -- line: 1029
            -- upvalues: v194 (copy), v82 (copy)
            v194:DoCleaning()
            v82.value:DoCleaning()
        end
    end, { v93 })
    useEffect(function() -- line: 1034
        -- upvalues: v68 (copy), v77 (copy)
        local v204 = v77.value:getValue()

        if not v204 then
            return nil
        end

        local function v205() -- line: 1039
            -- upvalues: v204 (copy), v68 (copy)
            return v68(v204.AbsoluteSize.Y)
        end

        local connection = v204:GetPropertyChangedSignal("AbsoluteSize"):Connect(v205)

        v68(v204.AbsoluteSize.Y)

        return function() -- line: 1044
            -- upvalues: connection (copy)
            return connection:Disconnect()
        end
    end, {})

    local function v206(p85) -- line: 1048
        -- upvalues: v55 (copy), v57 (ref), v76 (copy), v79 (copy), v80 (copy), v81 (copy), v82 (copy), v93 (copy), v97 (copy), UserInputService (copy), SCRIPT_EDITOR_MAX_EXPLORER_WIDTH (copy), SCRIPT_EDITOR_MIN_EXPLORER_WIDTH (copy)
        if p85.UserInputType ~= Enum.UserInputType.MouseButton1 and p85.UserInputType ~= Enum.UserInputType.Touch then
            return nil
        end

        local v207 = v76.value:getValue()

        if not v207 then
            return nil
        end

        v82.value:DoCleaning()
        v81.value = true
        v57(true)
        v82.value:GiveTask(UserInputService.InputChanged:Connect(function(p86) -- line: 1066
            -- upvalues: p85 (copy), v207 (copy), v55 (copy), v79 (copy), v80 (copy), v93 (copy), UserInputService (copy), SCRIPT_EDITOR_MAX_EXPLORER_WIDTH (copy), SCRIPT_EDITOR_MIN_EXPLORER_WIDTH (copy)
            if p86.UserInputType == Enum.UserInputType.MouseMovement then
                local X = UserInputService:GetMouseLocation().X
                local v210 = math.max(SCRIPT_EDITOR_MIN_EXPLORER_WIDTH, (math.min(SCRIPT_EDITOR_MAX_EXPLORER_WIDTH, v207.AbsoluteSize.X / v93 - 360)))
                local v212 = math.clamp((X - v207.AbsolutePosition.X) / v93, SCRIPT_EDITOR_MIN_EXPLORER_WIDTH, v210)

                v80.value = v212
                v79.value = v212
                v55(v212)
            elseif p85.UserInputType == Enum.UserInputType.Touch and p86 == p85 then
                local X = p86.Position.X
                local v215 = math.max(SCRIPT_EDITOR_MIN_EXPLORER_WIDTH, (math.min(SCRIPT_EDITOR_MAX_EXPLORER_WIDTH, v207.AbsoluteSize.X / v93 - 360)))
                local v217 = math.clamp((X - v207.AbsolutePosition.X) / v93, SCRIPT_EDITOR_MIN_EXPLORER_WIDTH, v215)

                v80.value = v217
                v79.value = v217
                v55(v217)
            end
        end))
        v82.value:GiveTask(UserInputService.InputEnded:Connect(function(p87) -- line: 1073
            -- upvalues: p85 (copy), v57 (ref), v80 (copy), v81 (copy), v82 (copy), v97 (copy)
            if (p85.UserInputType ~= Enum.UserInputType.MouseButton1 or p87.UserInputType ~= Enum.UserInputType.MouseButton1) and p87 ~= p85 then
                return
            end

            local value = v80.value

            if value ~= nil then
                v97.updateScriptEditorPreferences({
                    explorerWidth = value
                })
            end

            v81.value = false
            v82.value:DoCleaning()
            v57(false)
        end))
    end

    local function v218(p88) -- line: 1087
        -- upvalues: v60 (copy), v97 (copy)
        v60(p88)
        v97.setConsoleOpen(p88 == "console")
        v97.updateScriptEditorPreferences({
            bottomPanelState = p88
        })
    end

    v103 = if p16.scriptId ~= nil then scaleScriptEditorUi(SCRIPT_EDITOR_STATUS_BAR_HEIGHT, v92) else 0

    local _math, v219

    if not (v67 > 0) then
        _math = math

        local CurrentCamera = Workspace.CurrentCamera

        if CurrentCamera ~= nil then
            CurrentCamera = CurrentCamera.ViewportSize.Y
        end

        if CurrentCamera == nil then
            CurrentCamera = 0
        end

        v219 = CurrentCamera - v94
        v67 = _math.max(0, v219)
    end

    local v220 = v67 < 440

    _math = if p16.scriptId ~= nil then scaleScriptEditorUi(SCRIPT_EDITOR_BREADCRUMB_HEIGHT, v92) else 0
    editInProgress = if p16.scriptId ~= nil then scaleScriptEditorUi(SCRIPT_EDITOR_BREADCRUMB_HEIGHT + 100, v92) else scaleScriptEditorUi(100, v92)

    local v221

    if v220 then
        v100 = 3 * getScriptEditorLineHeight(v52)
        v221 = _math + math.ceil(v100)
        editInProgress = math.min(editInProgress, v221)
    end

    local v222 = math.max(SCRIPT_EDITOR_MIN_BOTTOM_PANEL_HEIGHT, (math.floor((v67 - v103 - editInProgress) / v93)))
    local v223 = math.clamp(v61, SCRIPT_EDITOR_MIN_BOTTOM_PANEL_HEIGHT, v222)

    _math = if v59 == "collapsed" then scaleScriptEditorUi(SCRIPT_EDITOR_BOTTOM_PANEL_HEADER_HEIGHT, v92) else scaleScriptEditorUi(v223, v92)

    v67 = function(p89) -- line: 1119
        -- upvalues: v62 (copy), v66 (copy), v83 (copy), v84 (copy), v85 (copy), v92 (copy), v93 (copy), v97 (copy), v222 (copy), v223 (copy), RunService (copy), UserInputService (copy), SCRIPT_EDITOR_MIN_BOTTOM_PANEL_HEIGHT (copy), scaleScriptEditorUi (copy)
        if p89.UserInputType ~= Enum.UserInputType.MouseButton1 and p89.UserInputType ~= Enum.UserInputType.Touch then
            return nil
        end

        v83.value:DoCleaning()
        v85.value = true
        v66(true)

        local Y = if p89.UserInputType == Enum.UserInputType.Touch then p89.Position.Y else UserInputService:GetMouseLocation().Y
        local v224 = v223
        local n8 = 0

        local function v225(p90) -- line: 1130
            -- upvalues: v224 (ref), n8 (ref), Y (copy), v62 (copy), v84 (copy), v93 (copy), v222 (copy), v223 (copy), SCRIPT_EDITOR_MIN_BOTTOM_PANEL_HEIGHT (copy)
            local v226 = n8

            n8 = math.max(v226, (math.abs(Y - p90)))
            v224 = math.clamp(v223 + (Y - p90) / v93, SCRIPT_EDITOR_MIN_BOTTOM_PANEL_HEIGHT, v222)
            v84.value = v224
            v62(v224)
        end

        if p89.UserInputType == Enum.UserInputType.MouseButton1 then
            v83.value:GiveTask(RunService.RenderStepped:Connect(function() -- line: 1137
                -- upvalues: v225 (copy), UserInputService (copy)
                return v225(UserInputService:GetMouseLocation().Y)
            end))
        else
            v83.value:GiveTask(UserInputService.InputChanged:Connect(function(p91) -- line: 1141
                -- upvalues: p89 (copy), v224 (ref), n8 (ref), Y (copy), v62 (copy), v84 (copy), v93 (copy), v222 (copy), v223 (copy), SCRIPT_EDITOR_MIN_BOTTOM_PANEL_HEIGHT (copy)
                if p91 ~= p89 then
                    return
                end

                local Y2 = p91.Position.Y
                local v230 = n8

                n8 = math.max(v230, (math.abs(Y - Y2)))
                v224 = math.clamp(v223 + (Y - Y2) / v93, SCRIPT_EDITOR_MIN_BOTTOM_PANEL_HEIGHT, v222)
                v84.value = v224
                v62(v224)
            end))
        end

        v83.value:GiveTask(UserInputService.InputEnded:Connect(function(p92) -- line: 1147
            -- upvalues: p89 (copy), v224 (ref), n8 (ref), v66 (copy), v83 (copy), v85 (copy), v92 (copy), v97 (copy), v223 (copy), scaleScriptEditorUi (copy)
            if (p89.UserInputType ~= Enum.UserInputType.MouseButton1 or p92.UserInputType ~= Enum.UserInputType.MouseButton1) and p92 ~= p89 then
                return
            end

            v85.value = false
            v66(false)

            local v234 = v224 ~= v223

            if v234 then
                local v235 = p89.UserInputType ~= Enum.UserInputType.Touch

                if not v235 then
                    v235 = n8 > scaleScriptEditorUi(8, v92)
                end

                v234 = v235
            end

            if v234 then
                v97.updateScriptEditorPreferences({
                    bottomPanelHeight = v224
                })
            end

            v83.value:DoCleaning()
        end))
    end

    v221 = {
        openScript = v118,
        createScript = v102,
        renameScript = v158,
        deleteScript = v156,
        saveScript = v132,
        saveAll = v136,
        closeScriptTab = v101,
        closeScriptTabs = v121,
        openInfo = v119,
        openSync = v120,
        setPanelState = v218,
        selectPanelDiagnostic = function(p93) -- line: 1163
            -- upvalues: p16 (copy), v118 (copy), ScriptEditorComponent (copy)
            if p93.scriptId ~= p16.scriptId or p16.infoOpen or p16.syncOpen then
                v118(p93.scriptId)
            end

            ScriptEditorComponent:revealDiagnostic(p93)
        end,
        selectConsoleSource = function(p94, p95) -- line: 1169
            -- upvalues: p16 (copy), v118 (copy), ScriptEditorComponent (copy)
            if p94 ~= p16.scriptId or p16.infoOpen or p16.syncOpen then
                v118(p94)
            end

            ScriptEditorComponent:revealSourceLine(p94, p95)
        end,
        beginBottomPanelResize = v67
    }

    function v221.stopRunning() -- line: 1190
        -- upvalues: v97 (copy)
        return v97.setScriptsRunning(false)
    end

    function v221.followCollaborator(p96) -- line: 1193
        -- upvalues: v97 (copy)
        local collaboration = v97.collaboration

        if collaboration ~= nil then
            collaboration = collaboration.follow(p96)
        end

        return collaboration
    end

    function v221.updateOpenEditorsRatio(p97) -- line: 1200
        -- upvalues: v97 (copy)
        v97.updateScriptEditorPreferences({
            openEditorsRatio = p97
        })
        v97.flushScriptEditorPreferences()
    end

    local v237 = useValue(v221)

    v237.value = v221
    v221 = useMemo(function() -- line: 1210
        -- upvalues: v237 (copy)
        return {
            openScript = function(p98) -- openScript | line: 1212
                -- upvalues: v237 (copy)
                return v237.value.openScript(p98)
            end,
            createScript = function(p99) -- createScript | line: 1215
                -- upvalues: v237 (copy)
                return v237.value.createScript(p99)
            end,
            renameScript = function(p100, p101) -- renameScript | line: 1218
                -- upvalues: v237 (copy)
                return v237.value.renameScript(p100, p101)
            end,
            deleteScript = function(p102) -- deleteScript | line: 1221
                -- upvalues: v237 (copy)
                return v237.value.deleteScript(p102)
            end,
            saveScript = function(p103) -- saveScript | line: 1224
                -- upvalues: v237 (copy)
                return v237.value.saveScript(p103)
            end,
            saveAll = function() -- saveAll | line: 1227
                -- upvalues: v237 (copy)
                return v237.value.saveAll()
            end,
            closeScriptTab = function(p104) -- closeScriptTab | line: 1230
                -- upvalues: v237 (copy)
                return v237.value.closeScriptTab(p104)
            end,
            closeScriptTabs = function(p105) -- closeScriptTabs | line: 1233
                -- upvalues: v237 (copy)
                return v237.value.closeScriptTabs(p105)
            end,
            openInfo = function() -- openInfo | line: 1236
                -- upvalues: v237 (copy)
                return v237.value.openInfo()
            end,
            openSync = function() -- openSync | line: 1239
                -- upvalues: v237 (copy)
                return v237.value.openSync()
            end,
            setPanelState = function(p106) -- setPanelState | line: 1242
                -- upvalues: v237 (copy)
                return v237.value.setPanelState(p106)
            end,
            selectPanelDiagnostic = function(p107) -- selectPanelDiagnostic | line: 1245
                -- upvalues: v237 (copy)
                return v237.value.selectPanelDiagnostic(p107)
            end,
            selectConsoleSource = function(p108, p109) -- selectConsoleSource | line: 1248
                -- upvalues: v237 (copy)
                return v237.value.selectConsoleSource(p108, p109)
            end,
            beginBottomPanelResize = function(p110) -- beginBottomPanelResize | line: 1251
                -- upvalues: v237 (copy)
                return v237.value.beginBottomPanelResize(p110)
            end,
            stopRunning = function() -- stopRunning | line: 1254
                -- upvalues: v237 (copy)
                return v237.value.stopRunning()
            end,
            followCollaborator = function(p111) -- followCollaborator | line: 1257
                -- upvalues: v237 (copy)
                return v237.value.followCollaborator(p111)
            end,
            updateOpenEditorsRatio = function(p112) -- updateOpenEditorsRatio | line: 1260
                -- upvalues: v237 (copy)
                return v237.value.updateOpenEditorsRatio(p112)
            end
        }
    end, {})
    v158 = {
        ScriptEditorTopbarBackdrop = src.createFragment({
            ScriptEditorTopbarBackdrop = src.createElement("ScreenGui", {
                DisplayOrder = 1E+05,
                IgnoreGuiInset = true,
                ClipToDeviceSafeArea = false,
                ResetOnSpawn = false,
                ScreenInsets = Enum.ScreenInsets.None
            }, {
                src.createElement("TextButton", {
                    BorderSizePixel = 0,
                    AutoButtonColor = false,
                    Active = true,
                    Modal = true,
                    Text = "",
                    Size = UDim2.fromScale(1, 1),
                    BackgroundColor3 = ColorUtil.hexColor(1579032)
                })
            })
        })
    }
    v102 = #v158
    v102 = {
        DisplayOrder = 100001,
        IgnoreGuiInset = false,
        ResetOnSpawn = false,
        ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets
    }
    v156 = {
        src.createElement(DarkBackground, {
            DisableCloseOnClick = true,
            AppId = p16.AppId
        })
    }
    v136 = #v156
    v136 = {
        BackgroundTransparency = 0,
        BackgroundColor3 = ColorUtil.hexColor(1579032),
        Size = UDim2.fromScale(1, 1)
    }

    local t21 = {}

    v119 = #t21

    local t22 = {}

    v61 = #t22
    useValue = {
        [src.Ref] = v76.value,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1
    }
    useMemo = {
        src.createElement("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            FillDirection = Enum.FillDirection.Horizontal
        })
    }
    v219 = #useMemo
    v219 = {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        LayoutOrder = 1,
        Size = UDim2.new(0, v95, 1, 0),
        BackgroundColor3 = ColorUtil.hexColor(1973790)
    }

    local v238 = src.createElement(Empty, {
        Size = UDim2.fromScale(1, 1)
    }, {
        src.createElement(ScriptList, {
            availableScripts = v108,
            openScripts = v109,
            openScriptId = p16.scriptId,
            onOpenScript = v221.openScript,
            onCreateScript = v221.createScript,
            onRenameScript = v221.renameScript,
            onDeleteScript = v221.deleteScript,
            onSaveScript = v221.saveScript,
            onSaveAll = v221.saveAll,
            onCloseScript = v221.closeScriptTab,
            onCloseScripts = v221.closeScriptTabs,
            getScriptNameColor = v97.getScriptNameColor,
            fontSizeScale = v92,
            initialOpenEditorsRatio = v47.openEditorsRatio,
            onOpenEditorsRatioChanged = v221.updateOpenEditorsRatio,
            renameScriptRequest = v71,
            collaborationConnectionId = p16.scriptCollaborationConnectionId,
            collaborationParticipants = v90.value,
            collaborationPresences = v91.value
        })
    })

    v100 = {
        v238,
        src.createElement("Frame", {
            BorderSizePixel = 0,
            ZIndex = 9,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.fromScale(1, 0),
            Size = UDim2.new(0, if v48 or v51 then 2 else 1, 1, 0),
            BackgroundColor3 = if v48 or v51 then ColorUtil.hexColor(31436) else ColorUtil.hexColor(3618615)
        })
    }
    v71 = #v100
    v47 = {
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(1, 0),
        Size = UDim2.new(0, scaleScriptEditorUi(10, v92), 1, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Active = true,
        ZIndex = 10
    }

    v47[src.Event.InputBegan] = function(_, p114) -- line: 1372
        -- upvalues: v206 (copy)
        return v206(p114)
    end

    v47[src.Event.MouseEnter] = function() -- line: 1375
        -- upvalues: v56 (ref)
        return v56(true)
    end

    v47[src.Event.MouseLeave] = function() -- line: 1378
        -- upvalues: v56 (ref)
        return v56(false)
    end

    local v241 = {}
    local v239 = #v241

    if v48 or v51 then
        v51 = src.createElement(ScriptEditorResizeIndicator, {
            direction = "vertical",
            zIndex = 11,
            position = UDim2.fromScale(0.5, 0.5)
        })
    end

    if v51 then
        v241[v239 + 1] = v51
    end

    v100[v71 + 1] = src.createElement("Frame", v47, v241)
    useMemo.ExplorerBackground = src.createElement("Frame", v219, v100)

    local t24 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = 2,
        Size = UDim2.new(1, -v95, 1, 0)
    }

    v239 = {
        (src.createElement("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            FillDirection = Enum.FillDirection.Vertical
        }))
    }
    v239.OpenTabsBackground = src.createElement("Frame", {
        BackgroundTransparency = 0,
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 0, v94),
        BackgroundColor3 = ColorUtil.hexColor(1579032)
    }, {
        src.createElement(ScriptEditorTopBar, {
            activeTabScriptId = if p16.infoOpen or p16.syncOpen then nil else p16.scriptId,
            loadedTabs = v109,
            infoOpen = p16.infoOpen,
            syncOpen = p16.syncOpen,
            onOpenScript = v221.openScript,
            onSaveScript = v221.saveScript,
            onCloseScript = v221.closeScriptTab,
            onCloseScripts = v221.closeScriptTabs,
            onOpenInfo = v221.openInfo,
            onOpenSync = v221.openSync,
            onStopRunning = if not p16.scriptsRunning or v96 then nil else v221.stopRunning,
            getScriptNameColor = v97.getScriptNameColor,
            fontSizeScale = v92,
            onClose = v97.closeEditor,
            collaborationStatus = p16.scriptCollaborationStatus,
            collaborationConnectionId = p16.scriptCollaborationConnectionId,
            collaborationParticipants = v90.value,
            collaborationPresences = v91.value,
            collaborationFollowConnectionId = p16.scriptCollaborationFollowConnectionId,
            onFollowCollaborator = v221.followCollaborator
        })
    })
    v241 = #v239
    v241 = {
        [src.Ref] = v77.value,
        Size = UDim2.new(1, 0, 1, -v94),
        LayoutOrder = 2,
        BackgroundColor3 = ColorUtil.hexColor(1973790),
        BorderSizePixel = 0
    }

    local t26 = {}

    v219 = #t26
    v95 = p16.infoOpen == true and src.createElement(InfoView, {
        fontSizeScale = v92
    })

    if v95 then
        t26[v219 + 1] = v95
    end

    v219 = #t26

    local v242 = p16.syncOpen == true and src.createElement(SyncView, {
        fontSizeScale = v92,
        syncToken = if p16.runtime then p16.runtime.syncToken else KnitClient.Controllers.ScriptSyncController.syncToken
    })

    if v242 then
        t26[v219 + 1] = v242
    end

    v219 = #t26
    v242 = p16.infoOpen ~= true and p16.syncOpen ~= true and p16.scriptId ~= nil

    if v242 then
        local v243 = p16.scriptContents[p16.scriptId]

        if v243 == nil then
            v243 = ""
        end

        local t28 = {}

        t28.initialText = v243
        t28.autocompleteWorkspace = v113
        v243 = p16.scripts[p16.scriptId]

        if v243 ~= nil then
            v243 = v243.scriptName
        end

        if v243 == nil then
            v243 = "Script"
        end

        t28.scriptName = getScriptDisplayName(v243)
        t28.scriptId = p16.scriptId
        t28.textBoxRef = v78.value
        t28.scriptsRunning = p16.scriptsRunning
        v243 = p16.scripts[p16.scriptId]

        if v243 ~= nil then
            v243 = v243.editInProgress
        end

        t28.editInProgress = v243 == true
        v243 = p16.scriptDiagnostics[p16.scriptId]
        t28.diagnostics = if v243 == nil then t8 else v243
        t28.bottomPanelHeight = _math

        t28.onShowProblems = function() -- line: 1500
            -- upvalues: v218 (copy)
            return v218("problems")
        end

        t28.textSize = v52
        t28.uiScale = v92

        local v244 = v58

        t28.onTextSizeChanged = function(p115) -- line: 1505
            -- upvalues: v97 (copy), v244 (copy)
            v244(p115)
            v97.updateScriptEditorPreferences({
                fontSize = p115
            })
            v97.flushScriptEditorPreferences()
        end

        t28.onLintDiagnosticsChanged = function(p116, p117, p118) -- line: 1512
            -- upvalues: v46 (copy), v70 (copy), v97 (copy)
            v70(function(p119) -- line: 1513
                -- upvalues: p116 (copy), p117 (copy), p118 (copy), v46 (copy), v97 (copy)
                local v245 = p118[1]

                if v245 ~= nil then
                    v245 = v245.revision
                end

                if v245 == nil then
                    v245 = v97.getDocumentRevision(p116)
                end

                local v246 = p119[p116]

                if (if v246 == nil then v246 else v246.source) == p117 and v246.revision == v245 and v246.languageVersion == v46 and v246.diagnostics == p118 then
                    return p119
                end

                local t29 = {}

                for v247, v248 in p119 do
                    t29[v247] = v248
                end

                t29[p116] = {
                    source = p117,
                    revision = v245,
                    languageVersion = v46,
                    diagnostics = p118
                }

                return t29
            end)
        end

        t28.runtime = v97
        t28.collaborationActive = p16.scriptCollaborationStatus ~= "disabled" and p16.scriptCollaborationConnectionId ~= nil
        v91 = p16.scriptCollaborationStatus ~= "live" or p16.scriptCollaborationConnectionId == nil
        t28.collaborationReadOnly = v91 or p16.scriptCollaborationRecoveryConflicts[p16.scriptId] ~= nil
        t28.collaborationRecoveryConflict = p16.scriptCollaborationRecoveryConflicts[p16.scriptId] ~= nil
        t28.collaborationDeletedDraft = p16.scriptCollaborationDeletedDrafts[p16.scriptId] ~= nil
        t28.collaborationGeneration = p16.scriptCollaborationDocumentGenerations[p16.scriptId]
        t28.collaborationConnectionId = p16.scriptCollaborationConnectionId
        t28.collaborationParticipants = p16.scriptCollaborationParticipants
        t28.collaborationPresences = p16.scriptCollaborationPresences
        v242 = src.createElement(ScriptEditorComponent, t28)
    end

    if v242 then
        t26[v219 + 1] = v242
    end

    v219 = #t26
    v242 = p16.infoOpen ~= true and p16.syncOpen ~= true and src.createElement(ScriptEditorBottomPanel, {
        state = v59,
        height = _math,
        bottomInset = v103,
        diagnostics = v159,
        scriptNames = v172,
        consoleGroups = p16.consoleGroups,
        fontSizeScale = v92,
        compactLayout = v220,
        resizing = v65,
        resizeHovered = v63,
        onStateChanged = v221.setPanelState,
        onSelectDiagnostic = v221.selectPanelDiagnostic,
        onSelectConsoleSource = v221.selectConsoleSource,
        onClearConsole = v97.clearConsole,
        onExecuteConsoleCommand = v97.executeConsoleCommand,
        onResizeBegan = v221.beginBottomPanelResize,
        onResizeHoverChanged = v64
    })

    if v242 then
        t26[v219 + 1] = v242
    end

    v239.ScriptEditorBackground = src.createElement("Frame", v241, t26)
    useMemo.ScriptPanelBackground = src.createElement("Frame", t24, v239)
    t22[v61 + 1] = src.createElement("Frame", useValue, useMemo)
    t21[v119 + 1] = src.createElement(SlideIn, {}, t22)
    v156.EditorGrayBackground = src.createElement("Frame", v136, t21)
    v158.ScriptEditor = src.createFragment({
        ScriptEditor = src.createElement("ScreenGui", v102, v156)
    })

    return src.createFragment(v158)
end

local v249 = src2.new(src)(v45)

return {
    ScriptEditorApp = src3.connect(function(p120, p121) -- line: 1612
        local t30 = {}

        for v250, v251 in p121 do
            t30[v250] = v251
        end

        t30.scripts = p120.Game.scripts
        t30.scriptContents = p120.Game.scriptContents
        t30.scriptDiagnostics = p120.Game.scriptDiagnostics
        t30.scriptDiagnosticRevisions = p120.Game.scriptDiagnosticRevisions
        t30.consoleGroups = p120.Game.consoleGroups
        t30.consoleOpen = p120.Game.consoleOpen
        t30.infoOpen = p120.Game.infoOpen
        t30.syncOpen = p120.Game.syncOpen
        t30.scriptId = p120.Game.openScript
        t30.scriptUpdateId = p120.Game.scriptUpdateId
        t30.scriptAnalysisUpdateId = p120.Game.scriptAnalysisUpdateId
        t30.scriptsRunning = p120.Game.scriptsRunning
        t30.scriptCollaborationStatus = p120.Game.scriptCollaborationStatus
        t30.scriptCollaborationConnectionId = p120.Game.scriptCollaborationConnectionId
        t30.scriptCollaborationParticipants = p120.Game.scriptCollaborationParticipants
        t30.scriptCollaborationPresences = p120.Game.scriptCollaborationPresences
        t30.scriptCollaborationDocumentGenerations = p120.Game.scriptCollaborationDocumentGenerations
        t30.scriptCollaborationRecoveryConflicts = p120.Game.scriptCollaborationRecoveryConflicts
        t30.scriptCollaborationDeletedDrafts = p120.Game.scriptCollaborationDeletedDrafts
        t30.scriptCollaborationFollowConnectionId = p120.Game.scriptCollaborationFollowConnectionId

        return t30
    end)(v249)
}
