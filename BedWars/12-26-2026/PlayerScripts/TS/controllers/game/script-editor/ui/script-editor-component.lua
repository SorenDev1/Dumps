-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, Button, CircularSpinner, ColorUtil = out.AutoSizedText, out.Button, out.CircularSpinner, out.ColorUtil
local DeviceUtil, StringUtil, TooltipContainer = out.DeviceUtil, out.StringUtil, out.TooltipContainer
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContextActionService, RunService, TextService, UserInputService = services.ContextActionService, services.RunService, services.TextService, services.UserInputService
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "script-text-operation")
local applyScriptTextOperation, composeScriptTextOperations, createWindowedScriptTextOperation, createScriptTextOperation = v1.applyScriptTextOperation, v1.composeScriptTextOperations, v1.createWindowedScriptTextOperation, v1.createScriptTextOperation
local transformScriptTextOffset, transformScriptTextOperations = v1.transformScriptTextOffset, v1.transformScriptTextOperations
local ScriptEditorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "script-editor-util").ScriptEditorUtil
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "script-editor-preferences")
local SCRIPT_EDITOR_DEFAULT_FONT_SIZE, SCRIPT_EDITOR_MAX_FONT_SIZE, SCRIPT_EDITOR_MIN_FONT_SIZE = v2.SCRIPT_EDITOR_DEFAULT_FONT_SIZE, v2.SCRIPT_EDITOR_MAX_FONT_SIZE, v2.SCRIPT_EDITOR_MIN_FONT_SIZE
local v3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "types", "script-diagnostic")
local ScriptDiagnosticCode, ScriptDiagnosticSeverity = v3.ScriptDiagnosticCode, v3.ScriptDiagnosticSeverity
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local lib = RuntimeLib.import(script, script.Parent.Parent, "lib")
local buildBracketPairIndexFrameBudgeted, beginsWithScriptClosingToken, buildSyntaxHighlightCache, buildSyntaxHighlightCacheFrameBudgeted = lib.buildBracketPairIndexFrameBudgeted, lib.beginsWithScriptClosingToken, lib.buildSyntaxHighlightCache, lib.buildSyntaxHighlightCacheFrameBudgeted
local createScriptLintAnalysisContextFrameBudgeted, didScriptWorkspaceDependenciesChange, findBracketPairInIndex, findLiteralMatches = lib.createScriptLintAnalysisContextFrameBudgeted, lib.didScriptWorkspaceDependenciesChange, lib.findBracketPairInIndex, lib.findLiteralMatches
local formatScriptIndentation, getScriptCompletionContext, getScriptHoverContext, getScriptIdentifierOccurrences = lib.formatScriptIndentation, lib.getScriptCompletionContext, lib.getScriptHoverContext, lib.getScriptIdentifierOccurrences
local getScriptLanguageVersion, getScriptLintTypeAnalysisContext, getPlainSyntaxHighlightLine, getScriptSignatureContext = lib.getScriptLanguageVersion, lib.getScriptLintTypeAnalysisContext, lib.getPlainSyntaxHighlightLine, lib.getScriptSignatureContext
local getScriptWordNavigationOffset, MAX_HIGHLIGHT_SEGMENT_BYTES, getVisibleLineRange, indentLines = lib.getScriptWordNavigationOffset, lib.MAX_HIGHLIGHT_SEGMENT_BYTES, lib.getVisibleLineRange, lib.indentLines
local insertAutoIndentedNewline, isInsideScriptLiteral, lintScriptCompleteFrameBudgeted, lintScriptFastFrameBudgeted = lib.insertAutoIndentedNewline, lib.isInsideScriptLiteral, lib.lintScriptCompleteFrameBudgeted, lib.lintScriptFastFrameBudgeted
local normalizeScriptLineEndingOffset, normalizeScriptLineEndings, outdentLines, outdentClosingLine = lib.normalizeScriptLineEndingOffset, lib.normalizeScriptLineEndings, lib.outdentLines, lib.outdentClosingLine
local replaceAllLiteral, replaceMatch, isResolvedNativeScriptEditForTexts, liftResolvedNativeScriptEdit = lib.replaceAllLiteral, lib.replaceMatch, lib.isResolvedNativeScriptEditForTexts, lib.liftResolvedNativeScriptEdit
local resolveNativeScriptEdit, widenResolvedNativeScriptEdit, ELASTIC_WINDOW_LIMIT, NATIVE_TEXT_LIMIT = lib.resolveNativeScriptEdit, lib.widenResolvedNativeScriptEdit, lib.ELASTIC_WINDOW_LIMIT, lib.NATIVE_TEXT_LIMIT
local documentToNativeOffset, getNativeWindowResliceUrgency, getOffsetAtVisualColumn, getOffsetLinesAway = lib.documentToNativeOffset, lib.getNativeWindowResliceUrgency, lib.getOffsetAtVisualColumn, lib.getOffsetLinesAway
local getVisualColumn, isNativeSelectionStandIn, isStaleNativeText, mapNativeSelectionToDocument = lib.getVisualColumn, lib.isNativeSelectionStandIn, lib.isStaleNativeText, lib.mapNativeSelectionToDocument
local nativeToDocumentOffset, rememberReplacedNativeText, resolveNativeWindow, usesNativeWindow = lib.nativeToDocumentOffset, lib.rememberReplacedNativeText, lib.resolveNativeWindow, lib.usesNativeWindow
local SCRIPT_INDENT, ScriptDocument, sliceByOffset = lib.SCRIPT_INDENT, lib.ScriptDocument, lib.sliceByOffset
local v4 = RuntimeLib.import(script, script.Parent, "script-editor-context-menu")
local getScriptEditorContextMenuSize, isScriptEditorContextMenuEscapeClaimed, ScriptEditorContextMenu = v4.getScriptEditorContextMenuSize, v4.isScriptEditorContextMenuEscapeClaimed, v4.ScriptEditorContextMenu
local ScriptEditorDisclosureIcon = RuntimeLib.import(script, script.Parent, "script-editor-disclosure-icon").ScriptEditorDisclosureIcon
local v5 = RuntimeLib.import(script, script.Parent, "script-editor-autocomplete")
local getScriptEditorAutocompleteRowHeight, getScriptEditorAutocompleteWidth, SCRIPT_EDITOR_AUTOCOMPLETE_MAX_ITEMS, SCRIPT_EDITOR_AUTOCOMPLETE_ROW_HEIGHT = v5.getScriptEditorAutocompleteRowHeight, v5.getScriptEditorAutocompleteWidth, v5.SCRIPT_EDITOR_AUTOCOMPLETE_MAX_ITEMS, v5.SCRIPT_EDITOR_AUTOCOMPLETE_ROW_HEIGHT
local SCRIPT_EDITOR_AUTOCOMPLETE_WIDTH, ScriptEditorAutocomplete = v5.SCRIPT_EDITOR_AUTOCOMPLETE_WIDTH, v5.ScriptEditorAutocomplete
local v6 = RuntimeLib.import(script, script.Parent, "script-editor-diagnostic-tooltip")
local getScriptEditorDiagnosticTooltipHeight, getScriptEditorDiagnosticTooltipWidth, SCRIPT_EDITOR_DIAGNOSTIC_TOOLTIP_HEIGHT, SCRIPT_EDITOR_DIAGNOSTIC_TOOLTIP_WIDTH = v6.getScriptEditorDiagnosticTooltipHeight, v6.getScriptEditorDiagnosticTooltipWidth, v6.SCRIPT_EDITOR_DIAGNOSTIC_TOOLTIP_HEIGHT, v6.SCRIPT_EDITOR_DIAGNOSTIC_TOOLTIP_WIDTH
local ScriptEditorDiagnosticTooltip = v6.ScriptEditorDiagnosticTooltip
local ScriptEditorFindBar = RuntimeLib.import(script, script.Parent, "script-editor-find-bar").ScriptEditorFindBar
local ScriptEditorGutterLine = RuntimeLib.import(script, script.Parent, "script-editor-gutter-line").ScriptEditorGutterLine
local v7 = RuntimeLib.import(script, script.Parent, "script-editor-highlighted-line")
local getDiagnosticLineRange, ScriptEditorHighlightedLine = v7.getDiagnosticLineRange, v7.ScriptEditorHighlightedLine
local ScriptEditorMinimap = RuntimeLib.import(script, script.Parent, "script-editor-minimap").ScriptEditorMinimap
local v8 = RuntimeLib.import(script, script.Parent, "script-editor-hover-tooltip")
local getScriptEditorHoverHeight, getScriptEditorHoverWidth, SCRIPT_EDITOR_HOVER_HEIGHT, SCRIPT_EDITOR_HOVER_WIDTH = v8.getScriptEditorHoverHeight, v8.getScriptEditorHoverWidth, v8.SCRIPT_EDITOR_HOVER_HEIGHT, v8.SCRIPT_EDITOR_HOVER_WIDTH
local ScriptEditorHoverTooltip = v8.ScriptEditorHoverTooltip
local v9 = RuntimeLib.import(script, script.Parent, "script-editor-signature-help")
local getScriptEditorSignatureHeight, getScriptEditorSignatureWidth, SCRIPT_EDITOR_SIGNATURE_HEIGHT, SCRIPT_EDITOR_SIGNATURE_WIDTH = v9.getScriptEditorSignatureHeight, v9.getScriptEditorSignatureWidth, v9.SCRIPT_EDITOR_SIGNATURE_HEIGHT, v9.SCRIPT_EDITOR_SIGNATURE_WIDTH
local ScriptEditorSignatureHelp = v9.ScriptEditorSignatureHelp
local v10 = RuntimeLib.import(script, script.Parent, "script-editor-ui-scale")
local scaleScriptEditorText, scaleScriptEditorUi = v10.scaleScriptEditorText, v10.scaleScriptEditorUi

v8 = function(p1) -- line: 134
    return p1 * 1.35
end

local t1 = {
    [ScriptDiagnosticCode.UNKNOWN_MEMBER] = true,
    [ScriptDiagnosticCode.ARGUMENT_COUNT_MISMATCH] = true,
    [ScriptDiagnosticCode.ARGUMENT_TYPE_MISMATCH] = true,
    [ScriptDiagnosticCode.OPERATOR_TYPE_MISMATCH] = true,
    [ScriptDiagnosticCode.DEPRECATED_SYMBOL] = true,
    [ScriptDiagnosticCode.IGNORED_RETURN_VALUE] = true,
    [ScriptDiagnosticCode.INACCESSIBLE_MEMBER] = true
}

local function v11() -- line: 191
    -- upvalues: DeviceUtil (copy)
    return DeviceUtil.isMobileControls()
end

local function v12() -- line: 194
    -- upvalues: UserInputService (copy)
    return UserInputService:GetLastInputType() == Enum.UserInputType.Touch
end

local t2 = {
    12, 14, 16, 18, 20, 22, 24, 26,
    28
}
local t3 = {
    Color3.fromRGB(86, 156, 214),
    Color3.fromRGB(206, 145, 120),
    Color3.fromRGB(78, 201, 176),
    Color3.fromRGB(197, 134, 192),
    Color3.fromRGB(220, 220, 170),
    Color3.fromRGB(215, 186, 125),
    Color3.fromRGB(156, 220, 254),
    Color3.fromRGB(244, 135, 113),
    Color3.fromRGB(181, 206, 168),
    Color3.fromRGB(209, 105, 105),
    Color3.fromRGB(147, 112, 219),
    Color3.fromRGB(64, 224, 208)
}
local t4 = {
    ["\""] = "\"",
    ["'"] = "'",
    ["`"] = "`",
    ["("] = ")",
    ["["] = "]",
    ["{"] = "}"
}
local t5 = {
    ["\""] = true,
    ["'"] = true,
    ["`"] = true,
    [")"] = true,
    ["]"] = true,
    ["}"] = true
}
local t6 = {
    ["\""] = true,
    ["'"] = true,
    ["`"] = true
}
local t7 = {
    d = true,
    e = true,
    f = true,
    l = true,
    [")"] = true,
    ["}"] = true,
    ["]"] = true
}

local function v13() -- line: 251
    -- upvalues: UserInputService (copy)
    return UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)
end

local function v14() -- line: 254
    -- upvalues: UserInputService (copy)
    return UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl) or UserInputService:IsKeyDown(Enum.KeyCode.LeftMeta) or UserInputService:IsKeyDown(Enum.KeyCode.RightMeta)
end

local t8 = {
    [Enum.KeyCode.Unknown] = true,
    [Enum.KeyCode.LeftShift] = true,
    [Enum.KeyCode.RightShift] = true,
    [Enum.KeyCode.LeftControl] = true,
    [Enum.KeyCode.RightControl] = true,
    [Enum.KeyCode.LeftAlt] = true,
    [Enum.KeyCode.RightAlt] = true,
    [Enum.KeyCode.LeftMeta] = true,
    [Enum.KeyCode.RightMeta] = true
}

local function v15() -- line: 268
    -- upvalues: UserInputService (copy), t8 (copy)
    local KeysPressed = UserInputService:GetKeysPressed()

    local function v16(p2) -- line: 270
        -- upvalues: t8 (copy)
        return t8[p2.KeyCode] == nil
    end

    for v17, v18 in KeysPressed do
        local _ = v17 - 1

        if t8[v18.KeyCode] == nil then
            return true
        end
    end

    return false
end

local function v19() -- line: 285
    -- upvalues: UserInputService (copy), v14 (copy)
    local v20, v21, v22

    if v14() then
        local v23 = UserInputService:IsKeyDown(Enum.KeyCode.X)

        if v23 then
            v21 = v23
            v22 = true
        else
            v20 = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)
            v22 = false
        end
    else
        v20 = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)
        v22 = false
    end

    if not v22 then
        v21 = v20 and UserInputService:IsKeyDown(Enum.KeyCode.Delete)
    end

    return v21
end

local function v24(p3, p4) -- line: 288
    local v26 = math.clamp(math.floor(p3.startLine), 1, p4)

    return {
        firstLine = v26,
        lastLine = math.clamp(math.floor(p3.endLine), v26, p4)
    }
end

local function v28(p5) -- line: 296
    if p5 == Enum.KeyCode.Z then
        return true
    end

    return p5 == Enum.KeyCode.Y
end

local function v29(p6) -- line: 299
    if p6.UserInputType == Enum.UserInputType.MouseButton1 or p6.UserInputType == Enum.UserInputType.MouseButton2 then
        return true
    end

    return p6.UserInputType == Enum.UserInputType.Touch
end

local function v30(p7) -- line: 302
    -- upvalues: UserInputService (copy)
    if p7.UserInputType == Enum.UserInputType.Touch then
        return (Vector2.new(p7.Position.X, p7.Position.Y))
    end

    return (UserInputService:GetMouseLocation())
end

local function v31(p8, p9) -- line: 305
    if p8 ~= nil and p8.Visible then
        local AbsolutePosition, AbsoluteSize = p8.AbsolutePosition, p8.AbsoluteSize
        local v32 = p9.X >= AbsolutePosition.X and p9.X <= AbsolutePosition.X + AbsoluteSize.X and p9.Y >= AbsolutePosition.Y and p9.Y <= AbsolutePosition.Y + AbsoluteSize.Y

        return v32
    end

    return false
end

local function v33(p10) -- line: 313
    if p10 == Enum.KeyCode.Left
        or p10 == Enum.KeyCode.Right
        or p10 == Enum.KeyCode.Up
        or p10 == Enum.KeyCode.Down
        or p10 == Enum.KeyCode.Home
        or p10 == Enum.KeyCode.End
        or p10 == Enum.KeyCode.PageUp then
        return true
    end

    return p10 == Enum.KeyCode.PageDown
end

local function v34() -- line: 317
    -- upvalues: UserInputService (copy), t8 (copy), v33 (copy)
    local KeysPressed = UserInputService:GetKeysPressed()

    local function v35(p11) -- line: 319
        -- upvalues: t8 (copy), v33 (copy)
        return t8[p11.KeyCode] == nil and not v33(p11.KeyCode)
    end

    for v36, v37 in KeysPressed do
        local _ = v36 - 1

        if t8[v37.KeyCode] == nil and not v33(v37.KeyCode) then
            return true
        end
    end

    return false
end

local t9 = {
    Enum.KeyCode.Left,
    Enum.KeyCode.Up,
    Enum.KeyCode.Home,
    Enum.KeyCode.PageUp
}
local t10 = {
    Enum.KeyCode.Right,
    Enum.KeyCode.Down,
    Enum.KeyCode.End,
    Enum.KeyCode.PageDown
}
local t11 = {
    Enum.KeyCode.Up,
    Enum.KeyCode.Down,
    Enum.KeyCode.Home,
    Enum.KeyCode.End,
    Enum.KeyCode.PageUp,
    Enum.KeyCode.PageDown
}

local function v38(p12) -- line: 346
    if string.find(p12, "\r", 1, true) == nil then
        return p12
    end

    return (string.gsub(p12, "\r", ""))
end

local function v39() -- line: 349
    -- upvalues: getScriptLanguageVersion (copy)
    return {
        source = "",
        languageVersion = getScriptLanguageVersion(),
        lines = {},
        tokens = {}
    }
end

local v40 = src.Component:extend("ScriptEditorComponent")

function v40.init(p13, p14) -- line: 360
    -- upvalues: Maid (copy), src (copy), ScriptDocument (copy), v39 (copy), v40 (copy)
    p13.maid = Maid.new()
    p13.activeTextBoxMaid = Maid.new()
    p13.scrollingFrameRef = src.createRef()
    p13.editorRootRef = src.createRef()
    p13.nativeWindowReslicePending = false
    p13.nativeTextInputClock = (-1e999)
    p13.replacedNativeTexts = {}
    p13.pointerClickCount = 0
    p13.pointerClickClock = (-1e999)
    p13.pointerClickPosition = Vector2.zero
    p13.caretVisible = true
    p13.caretBlinkElapsed = 0
    p13.scrollingFrameUpdateScheduled = false
    p13.scrollingFramePresenceUpdatePending = false
    p13.editorFocusUpdateScheduled = false
    p13.selectionUpdateScheduled = false
    p13.selectionPropertyUpdateScheduled = false
    p13.pendingCaretRevealScheduled = false
    p13.pointerCaretCorrectionGeneration = 0
    p13.pointerCaretCorrectionPending = false
    p13.pointerCaretPressActive = false
    p13.pointerCaretDragUpdateScheduled = false
    p13.touchReturnClock = (-1e999)
    p13.nativeNewlineClock = (-1e999)
    p13.refocusRevealSuppressedUntil = (-1e999)
    p13.goToLineRef = src.createRef()
    p13.fontSizeButtonRef = src.createRef()
    p13.fontSizeMenuRef = src.createRef()
    p13.hoverTooltipRef = src.createRef()
    p13.validationGeneration = 0
    p13.analysisGeneration = 0
    p13.fastAnalysisRunning = false
    p13.semanticAnalysisRunning = false
    p13.intelliSenseGeneration = 0
    p13.intelliSenseRenderVersion = 0
    p13.reportedKeys = {}
    p13.claimedNavigationInputs = {}
    p13.stableNavigationSource = ""
    p13.selectedCompletionIndex = 0
    p13.hoverGeneration = 0
    p13.mounted = false
    p13.applyingText = false

    p13.measureLineTextWidth = function(p15, p16) -- line: 403
        -- upvalues: p13 (copy)
        return p13:measureTextWidth(p15, p16)
    end

    p13.activateGutterLine = function(p17, p18) -- line: 406
        -- upvalues: p13 (copy)
        if p18 ~= nil then
            p13:selectDiagnostic(p18)

            return nil
        end

        local v41 = p13.document:getLineStartOffset(p17)

        p13:selectOffsets(v41, v41)
    end

    p13.textWidthCache = {}
    p13.textWidthCacheEntryCount = 0
    p13.textWidthCacheByteCount = 0
    p13.characterWidthCache = {}
    p13.characterAdvanceCache = {}
    p13.uiTextWidthCache = {}
    p13.displaySegmentsCache = setmetatable({}, {
        __mode = "k"
    })
    p13.highlightedRowCache = {}
    p13.gutterRowCache = {}
    p13.histories = {}
    p13.restoringHistory = false
    p13.activeHistoryShortcutKeys = {}
    p13.runShortcutActive = false
    p13.tabShortcutActive = false
    p13.clipboardPromptGeneration = 0
    p13.collaborationRevealReady = false
    p13.applyingCollaborationScroll = false
    p13.collaborationScrollPresenceSuppressedUntil = 0
    p13.suppressCollaborationPresenceActivation = false

    local v42, v43 = src.createBinding(0)

    p13.caretTransparency = v42
    p13.setCaretTransparency = v43

    local v44, v45 = src.createBinding(UDim2.fromOffset(0, 0))

    p13.gutterCanvasPosition = v44
    p13.setGutterCanvasPosition = v45

    local v46, v47 = src.createBinding(UDim.new())

    p13.nativeWindowPaddingTop = v46
    p13.setNativeWindowPaddingTop = v47

    local v48, v49 = src.createBinding(UDim.new())

    p13.nativeWindowPaddingLeft = v48
    p13.setNativeWindowPaddingLeft = v49

    local v50 = ScriptDocument.new(p14.initialText)

    p13.document = v50
    p13.textBoxText = p14.initialText
    p13.nativeWindow = {
        docText = p14.initialText,
        start = 0,
        ["end"] = #p14.initialText,
        prefix = "",
        suffix = "",
        generation = 0,
        standIn = false,
        windowed = false
    }

    local v51 = v40.sessionViews[p14.scriptId]
    local textSize = p14.textSize
    local sessionFindState = v40.sessionFindState
    local t14 = {
        text = p14.initialText,
        revision = p13:getDocumentRevision(p14.scriptId),
        textSize = textSize
    }
    local v52 = if v51 == nil then v51 else v51.cursorOffset

    t14.cursorOffset = if v52 == nil then 0 else v52

    local v53 = if v51 == nil then v51 else v51.selectionStartOffset

    t14.selectionStartOffset = if v53 == nil then 0 else v53

    if v51 ~= nil then
        v51 = v51.canvasPosition
    end

    t14.canvasPosition = if v51 == nil then Vector2.zero else v51
    t14.viewportSize = Vector2.zero
    t14.renderFirstLine = 1
    t14.renderLastLine = math.min(v50:getLineCount(), 80)
    t14.maxLineWidth = p13:measureMaxLineWidth(v50, textSize)
    t14.highlightCache = v39()
    t14.bracketPairIndex = {}
    t14.lintDiagnostics = {}
    t14.immediateHighlightSource = ""
    t14.immediateHighlightLines = {}
    t14.findMode = sessionFindState.mode
    t14.findCollapsed = sessionFindState.collapsed
    t14.findFocusVersion = 0
    t14.findQuery = sessionFindState.query
    t14.replacement = sessionFindState.replacement
    t14.matchCase = sessionFindState.matchCase
    t14.wholeWord = sessionFindState.wholeWord
    t14.activeMatch = 0
    t14.goToLineOpen = false
    t14.goToLineText = ""
    t14.fontSizeMenuOpen = false
    t14.editorFocused = false
    t14.completionIndex = 0
    t14.intelliSenseVersion = 0
    t14.completionDismissedSource = false
    t14.contextMenuPosition = false
    t14.clipboardPrompt = false
    t14.hoverContext = false
    t14.hoverAnchor = Vector2.zero
    p13:setState(t14)
end

function v40.saveOpenDocument(_, p20) -- line: 523
    -- upvalues: v40 (copy)
    local v55 = v40.activeEditors[p20]

    if v55 ~= nil then
        v55 = v55:save()
    end

    return v55
end

function v40.revealCollaborationOffset(p21, p22, p23, p24, p25, p26, p27) -- line: 532
    -- upvalues: v40 (copy)
    local v56 = p24
    local v57 = p25
    local v58 = p26
    local v59 = p24

    if p24 == nil then
        v56 = false
        v59 = false
    end

    local v60 = p25

    if p25 == nil then
        v57 = 0
        v60 = 0
    end

    local v61 = p26

    if p26 == nil then
        v58 = 20
        v61 = 20
    end

    local v62

    if p27 ~= nil then
        v62 = p27
    else
        p21.collaborationRevealGeneration += 1
        v62 = p21.collaborationRevealGeneration
    end

    if v62 ~= p21.collaborationRevealGeneration then
        return nil
    end

    local v63 = v40.activeEditors[p22]

    if v63 ~= nil then
        v63 = v63:revealCollaborationPosition(p23, v59, v60)
    end

    if v63 then
        return nil
    end

    if not (v61 > 0) then
        return
    end

    task.delay(0.05, function() -- line: 562
        -- upvalues: v56 (ref), v57 (ref), v58 (ref), p21 (copy), p22 (copy), p23 (copy), v62 (ref)
        return p21:revealCollaborationOffset(p22, p23, v56, v57, v58 - 1, v62)
    end)
end

function v40.cancelCollaborationReveal(p28) -- line: 567
    p28.collaborationRevealGeneration += 1

    for _, v64 in p28.activeEditors do
        v64:cancelCollaborationScroll()
    end
end

function v40.revealDiagnostic(p29, p30, p31) -- line: 573
    -- upvalues: v40 (copy)
    local v65 = p31
    local v66 = p31

    if p31 == nil then
        v65 = 20
        v66 = 20
    end

    local v67 = v40.activeEditors[p30.scriptId]

    if (if v67 == nil then v67 else v67.state.revision) == p30.revision then
        v67:selectDiagnostic(p30)

        return nil
    end

    if v66 > 0 then
        task.delay(0.05, function() -- line: 589
            -- upvalues: v65 (ref), p29 (copy), p30 (copy)
            return p29:revealDiagnostic(p30, v65 - 1)
        end)
    end
end

function v40.focusEditor(_, p33) -- line: 594
    -- upvalues: v40 (copy)
    local v68 = v40.activeEditors[p33]

    if v68 ~= nil then
        v68:refocusEditor(v68.props.textBoxRef:getValue())
    end
end

function v40.revealSourceLine(p34, p35, p36, p37) -- line: 603
    -- upvalues: v40 (copy)
    local v69 = p37
    local v70 = p37

    if p37 == nil then
        v69 = 20
        v70 = 20
    end

    local v71 = v40.activeEditors[p35]

    if v71 ~= nil then
        v71:selectSourceLine(p36)

        return nil
    end

    if v70 > 0 then
        task.delay(0.05, function() -- line: 615
            -- upvalues: v69 (ref), p34 (copy), p35 (copy), p36 (copy)
            return p34:revealSourceLine(p35, p36, v69 - 1)
        end)
    end
end

function v40.refreshScriptLanguage(p38) -- line: 620
    for _, v72 in p38.activeEditors do
        v72:handleScriptLanguageChanged()
    end
end

function v40.didMount(p39) -- line: 625
    -- upvalues: RunService (copy), v40 (copy)
    p39.mounted = true
    v40.activeEditors[p39.props.scriptId] = p39
    p39.maid:GiveTask(p39.activeTextBoxMaid)
    p39:registerTextBox()
    p39:registerScrollingFrame()
    p39.collaborationRevealReady = true
    p39:registerKeyboardShortcuts()
    p39:registerPopupDismissal()
    p39:registerEditorHover()
    p39.maid:GiveTask(RunService.Heartbeat:Connect(function(p40) -- line: 638
        -- upvalues: p39 (copy)
        p39:updateCaretBlink(p40)
        p39:updatePointerDragAutoScroll(p40)
        p39:updateCollaborationScroll(p40)
        p39:flushNativeWindowReslice()
    end))
    p39:scheduleAnalysis(p39.state.text, p39.state.revision)
    p39:scheduleValidation(p39.state.text, p39.state.revision)

    local collaboration = p39.props.runtime.collaboration

    if collaboration ~= nil then
        collaboration.acknowledgeRenderedText(p39.props.scriptId, p39.state.text)
    end

    p39:publishCollaborationPresence()
end

function v40.invalidateIntelliSense(p41) -- line: 652
    p41.intelliSenseGeneration += 1
    p41.pendingIntelliSenseRequest = nil
    p41.intelliSenseSnapshot = nil
    p41.completionSnapshot = nil
end

function v40.getCurrentLintAnalysis(p42, p43) -- line: 658
    -- upvalues: getScriptLanguageVersion (copy)
    local v73 = if p43 == nil then p42.state.text else p43
    local preparedAnalysis = p42.preparedAnalysis

    return if preparedAnalysis ~= nil and preparedAnalysis.text == v73 and preparedAnalysis.revision == p42.state.revision and preparedAnalysis.languageVersion == getScriptLanguageVersion() then preparedAnalysis.lintContext else nil
end

function v40.getCurrentTypeAnalysis(p44, p45) -- line: 668
    -- upvalues: getScriptLintTypeAnalysisContext (copy)
    local v74 = p44:getCurrentLintAnalysis(if p45 == nil then p44.state.text else p45)

    return if v74 ~= nil then getScriptLintTypeAnalysisContext(v74) else nil
end

function v40.canShowIntelliSense(p46, p47, p48, p49) -- line: 675
    local v75 = if p47 == nil then p46.state.text else p47
    local v76 = if p48 == nil then p46.state.cursorOffset else p48
    local v77 = if p49 == nil then p46.state.selectionStartOffset else p49

    return p46:canMutateDocument() and p46.state.editorFocused and v76 == v77 and p46.state.completionDismissedSource ~= v75 and p46.state.highlightCache.source == v75
end

function v40.getCachedIntelliSense(p50) -- line: 687
    if not p50:canShowIntelliSense() then
        return nil
    end

    local intelliSenseSnapshot = p50.intelliSenseSnapshot

    return if (if intelliSenseSnapshot == nil then intelliSenseSnapshot else intelliSenseSnapshot.source) == p50.state.text and intelliSenseSnapshot.cursorOffset == p50.state.cursorOffset and intelliSenseSnapshot.selectionStartOffset == p50.state.selectionStartOffset then intelliSenseSnapshot else nil
end

function v40.updateCompletionSnapshot(p51, p52) -- line: 702
    if p52 == nil or #p52.items == 0 then
        p51.completionSnapshot = nil
        p51.selectedCompletionIndex = 0

        return 0
    end

    local v80 = math.clamp(p51.selectedCompletionIndex, 0, #p52.items - 1)

    p51.selectedCompletionIndex = v80
    p51.completionSnapshot = {
        source = p51.state.text,
        cursorOffset = p51.state.cursorOffset,
        selectionStartOffset = p51.state.selectionStartOffset,
        context = p52,
        selectedIndex = v80
    }

    return v80
end

function v40.syncCompletionSnapshot(p53) -- line: 719
    -- upvalues: getScriptCompletionContext (copy), getScriptSignatureContext (copy)
    if not p53:canShowIntelliSense() then
        if p53.intelliSenseSnapshot ~= nil or p53.pendingIntelliSenseRequest ~= nil or p53.completionSnapshot ~= nil then
            p53:invalidateIntelliSense()
        end

        return nil
    end

    local text, cursorOffset, selectionStartOffset = p53.state.text, p53.state.cursorOffset, p53.state.selectionStartOffset
    local v81 = p53:getCurrentTypeAnalysis(text)
    local v82 = v81 ~= nil
    local intelliSenseSnapshot = p53.intelliSenseSnapshot

    if (if intelliSenseSnapshot == nil then intelliSenseSnapshot else intelliSenseSnapshot.source) == text and intelliSenseSnapshot.cursorOffset == cursorOffset and intelliSenseSnapshot.selectionStartOffset == selectionStartOffset and intelliSenseSnapshot.semanticReady == v82 then
        p53:updateCompletionSnapshot(intelliSenseSnapshot.completion)

        return nil
    end

    local pendingIntelliSenseRequest = p53.pendingIntelliSenseRequest

    if (if pendingIntelliSenseRequest == nil then pendingIntelliSenseRequest else pendingIntelliSenseRequest.source) == text and pendingIntelliSenseRequest.revision == p53.state.revision and pendingIntelliSenseRequest.cursorOffset == cursorOffset and pendingIntelliSenseRequest.selectionStartOffset == selectionStartOffset and pendingIntelliSenseRequest.semanticReady == v82 then
        return nil
    end

    local t15 = {
        source = text,
        revision = p53.state.revision,
        cursorOffset = cursorOffset,
        selectionStartOffset = selectionStartOffset,
        semanticReady = v82,
        tokens = p53.state.highlightCache.tokens,
        typeAnalysis = v81
    }

    p53.intelliSenseGeneration += 1
    t15.generation = p53.intelliSenseGeneration
    p53.pendingIntelliSenseRequest = t15
    task.spawn(function() -- line: 770
        -- upvalues: p53 (copy), text (copy), cursorOffset (copy), selectionStartOffset (copy), v81 (copy), t15 (copy), v82 (copy), getScriptCompletionContext (copy), getScriptSignatureContext (copy)
        local v83 = getScriptCompletionContext(text, cursorOffset, t15.tokens, p53.props.autocompleteWorkspace, v81)
        local v84 = getScriptSignatureContext(text, cursorOffset, t15.tokens, p53.props.autocompleteWorkspace, v81)

        if p53.pendingIntelliSenseRequest == t15 then
            p53.pendingIntelliSenseRequest = nil
        end

        if p53.mounted and t15.generation == p53.intelliSenseGeneration and t15.revision == p53.state.revision and text == p53.state.text and cursorOffset == p53.state.cursorOffset and selectionStartOffset == p53.state.selectionStartOffset and t15.tokens == p53.state.highlightCache.tokens and v82 == (p53:getCurrentTypeAnalysis(text) ~= nil) and p53:canShowIntelliSense(text, cursorOffset, selectionStartOffset) then
            p53.intelliSenseSnapshot = {
                source = text,
                cursorOffset = cursorOffset,
                selectionStartOffset = selectionStartOffset,
                semanticReady = v82,
                completion = v83,
                signature = v84
            }

            local v86 = p53:updateCompletionSnapshot(v83)

            p53.intelliSenseRenderVersion += 1
            p53:setState({
                completionIndex = v86,
                intelliSenseVersion = p53.intelliSenseRenderVersion
            })

            return
        end

        return nil
    end)
end

function v40.handleScriptLanguageChanged(p54) -- line: 795
    p54:invalidateIntelliSense()
    p54.selectedCompletionIndex = 0
    p54:clearEditorHover()
    p54:setState({
        completionIndex = 0,
        completionDismissedSource = false,
        hoverContext = false
    })
    p54:scheduleAnalysis(p54.state.text, p54.state.revision)
end

function v40.getDocumentRevision(p55, p56) -- line: 806
    return p55.props.runtime.getDocumentRevision(p56)
end

function v40.nextDocumentRevision(p57, p58) -- line: 809
    return p57.props.runtime.nextDocumentRevision(p58)
end

function v40.updateScriptContents(p59, p60, p61) -- line: 812
    p59.props.runtime.updateScriptContents(p60, p61)
end

function v40.setEditInProgress(p62, p63, p64) -- line: 815
    p62.props.runtime.setEditInProgress(p63, p64)
end

function v40.loadDocument(p65, p66, p67, p68) -- line: 818
    -- upvalues: ScriptDocument (copy), v39 (copy)
    p65.hoverLineCache = nil
    p65.hoverGeneration += 1
    p65.hoverTargetKey = nil
    table.clear(p65.activeHistoryShortcutKeys)
    p65.keyboardHistoryRestore = nil
    p65.navigationKeySession = nil
    table.clear(p65.claimedNavigationInputs)
    p65.pendingSelectionRestore = nil
    p65:invalidateIntelliSense()
    p65.completionKeySession = nil
    p65.selectedCompletionIndex = 0

    local v87 = ScriptDocument.new(p66)

    p65.document = v87

    return {
        renderFirstLine = 1,
        immediateHighlightSource = "",
        completionIndex = 0,
        completionDismissedSource = false,
        hoverContext = false,
        text = p66,
        revision = p67,
        cursorOffset = v87:clampOffset(p68.cursorOffset),
        selectionStartOffset = v87:clampOffset(p68.selectionStartOffset),
        canvasPosition = p68.canvasPosition,
        renderLastLine = math.min(v87:getLineCount(), 80),
        maxLineWidth = p65:measureMaxLineWidth(v87, p65.state.textSize),
        highlightCache = v39(),
        bracketPairIndex = {},
        lintDiagnostics = {},
        immediateHighlightLines = {},
        hoverAnchor = Vector2.zero
    }
end

function v40.rebaseHistoryForRemoteText(p69, p70, p71, p72) -- line: 854
    -- upvalues: applyScriptTextOperation (copy), composeScriptTextOperations (copy)
    local v89 = p69:getHistory()

    p69:endHistoryTransaction(v89)

    if p72 and applyScriptTextOperation(p70, p72) == p71 then
        local pendingRebase = v89.pendingRebase
        local v90 = (if pendingRebase == nil then pendingRebase else pendingRebase.nextText) == p70
        local v91 = if v90 then composeScriptTextOperations(pendingRebase.operation, p72) else nil

        if not v90 or not v91 then
            p69:applyPendingRebase(v89)
            v89.pendingRebase = {
                previousText = p70,
                nextText = p71,
                operation = p72
            }

            return
        end

        pendingRebase.operation = v91
        pendingRebase.nextText = p71

        return nil
    end

    p69:clearHistory(v89)

    return nil
end

function v40.applyPendingRebase(p73, p74) -- line: 881
    -- upvalues: applyScriptTextOperation (copy), createWindowedScriptTextOperation (copy), transformScriptTextOffset (copy), transformScriptTextOperations (copy)
    local v92 = if p74 == nil then p73:getHistory() else p74
    local pendingRebase = v92.pendingRebase

    if pendingRebase == nil then
        return nil
    end

    v92.pendingRebase = nil

    local previousText, nextText, operation = pendingRebase.previousText, pendingRebase.nextText, pendingRebase.operation

    for _, v93 in {
            v92.undo,
            v92.redo
        } do
        for _, v94 in v93 do
            local v96 = transformScriptTextOperations(operation, (createWindowedScriptTextOperation(previousText, v94.text)))

            if not v96 then
                p73:clearHistory(v92)

                return nil
            end

            local v97 = applyScriptTextOperation(nextText, v96[2])

            if v97 == nil then
                p73:clearHistory(v92)

                return nil
            end

            v94.text = v97
            v94.cursorOffset = transformScriptTextOffset(v94.cursorOffset, v96[1])
            v94.selectionStartOffset = transformScriptTextOffset(v94.selectionStartOffset, v96[1])
        end
    end
end

function v40.didUpdate(p75, p76, p77) -- line: 913
    -- upvalues: DeviceUtil (copy), transformScriptTextOffset (copy), didScriptWorkspaceDependenciesChange (copy), v40 (copy)
    p75:registerTextBox()
    p75:registerScrollingFrame()

    local v98 = p75.props.textBoxRef:getValue()

    if p75.state.text == p75.props.initialText and (v98 == nil or p75:mirrorsDocument(v98, p75.state.text)) then
        local collaboration = p75.props.runtime.collaboration

        if collaboration ~= nil then
            collaboration.acknowledgeRenderedText(p75.props.scriptId, p75.state.text)
        end
    end

    if p76.scriptId ~= p75.props.scriptId or p77.text ~= p75.state.text or p77.cursorOffset ~= p75.state.cursorOffset or p77.selectionStartOffset ~= p75.state.selectionStartOffset or p77.editorFocused ~= p75.state.editorFocused then
        p75:resetCaretBlink()
    end

    if p75.props.scriptId ~= p76.scriptId then
        p75:endHistoryTransaction(p75:getHistory(p76.scriptId))
        p75:endHistoryTransaction(p75:getHistory(p75.props.scriptId))
        p75:cancelCollaborationScroll()
        p75:clearTouchCaretState()
        p75.collaborationRevealReady = false
        v40.activeEditors[p76.scriptId] = nil
        v40.activeEditors[p75.props.scriptId] = p75
        p75:storeCurrentView(p76.scriptId, p77)
        p75:getHistory(p76.scriptId).hiddenText = p77.text

        local collaboration = p75.props.runtime.collaboration

        if collaboration ~= nil then
            collaboration.acknowledgeRenderedText(p76.scriptId, p77.text)
        end

        if not p76.collaborationReadOnly then
            p75:updateScriptContents(p76.scriptId, p77.text)
        end

        local v99 = v40.sessionViews[p75.props.scriptId]

        if v99 == nil then
            v99 = {
                cursorOffset = 0,
                selectionStartOffset = 0,
                canvasPosition = Vector2.zero
            }
        end

        local initialText = p75.props.initialText
        local v100 = p75:getHistory(p75.props.scriptId)

        if v100.hiddenText ~= nil and v100.hiddenText ~= initialText then
            p75:clearHistory(v100)
        end

        local v101 = p75:getDocumentRevision(p75.props.scriptId)
        local v102 = p75:loadDocument(initialText, v101, v99)

        p75:loadTextBox(initialText, v102.cursorOffset, v102.selectionStartOffset, nil, true)

        local t17 = {}

        for v103, v104 in v102 do
            t17[v103] = v104
        end

        t17.goToLineOpen = false
        t17.fontSizeMenuOpen = false
        t17.contextMenuPosition = false
        t17.clipboardPrompt = false
        t17.activeMatch = 0
        p75:setState(t17)

        local scriptId = p75.props.scriptId

        task.defer(function() -- line: 979
            -- upvalues: p75 (copy), v102 (copy), scriptId (copy), DeviceUtil (copy)
            if p75.props.scriptId ~= scriptId then
                return nil
            end

            local v105 = p75.scrollingFrameRef:getValue()

            if v105 then
                v105.CanvasPosition = v102.canvasPosition
            end

            local v106 = p75.props.textBoxRef:getValue()

            if v106 then
                p75.suppressCollaborationPresenceActivation = true

                if not DeviceUtil.isMobileControls() then
                    v106:CaptureFocus()
                end

                p75:syncNativeSelection(v106, v102.cursorOffset, v102.selectionStartOffset)
                p75.suppressCollaborationPresenceActivation = false
            end

            p75.collaborationRevealReady = true
            p75:focusPendingRunDiagnostic()
        end)
        p75:scheduleAnalysis(initialText, v101)
        p75:scheduleValidation(initialText, v101)
        p75:publishCollaborationPresence(v102.cursorOffset, v102.selectionStartOffset, p75:getViewportAnchorOffset(v102.canvasPosition.Y), p75:getViewportAnchorLineFraction(v102.canvasPosition.Y))

        return nil
    end

    if p75.props.collaborationActive and (p75.props.collaborationGeneration ~= p76.collaborationGeneration or p75.props.initialText ~= p76.initialText and p75.props.initialText ~= p75.state.text) then
        local initialText = p75.props.initialText
        local document = p75.document
        local v107 = p75.props.collaborationGeneration ~= p76.collaborationGeneration
        local collaboration

        if not v107 then
            collaboration = p75.props.runtime.collaboration

            if collaboration ~= nil then
                collaboration = collaboration.getPendingTextTransition(p75.props.scriptId, p75.state.text, initialText)
            end
        end

        local v108 = if collaboration == nil then nil else p75:transformNativeWindow(p75.state.text, collaboration)
        local v109, v110

        if v107 then
            local v111 = p75:getHistory()

            p75:clearHistory(v111)
            v110 = 0
            p75:endHistoryTransaction(v111)
            v109 = v110
        else
            p75:rebaseHistoryForRemoteText(p75.state.text, initialText, collaboration)
            v110 = if collaboration then transformScriptTextOffset(p75.state.cursorOffset, collaboration) else math.clamp(p75.state.cursorOffset, 0, #initialText)
            v109 = if collaboration then transformScriptTextOffset(p75.state.selectionStartOffset, collaboration) else v110
        end

        local v113 = p75:nextDocumentRevision(p75.props.scriptId)
        local v114 = p75:loadDocument(initialText, v113, {
            cursorOffset = v110,
            selectionStartOffset = v109,
            canvasPosition = if v107 then Vector2.zero else p75.state.canvasPosition
        })

        v114.lintDiagnostics = p75:rebaseLintDiagnostics(document, p75.document, v113)
        p75:loadTextBox(initialText, v114.cursorOffset, v114.selectionStartOffset, v108, v107)
        p75:setState(v114)

        if v107 and p75.nativeWindow.windowed then
            local v115 = p75.scrollingFrameRef:getValue()

            if v115 then
                v115.CanvasPosition = v114.canvasPosition
            end
        end

        p75:publishLintDiagnostics(initialText, v113, v114.lintDiagnostics)
        p75:scheduleAnalysis(initialText, v113)
        p75:scheduleValidation(initialText, v113)
        p75:publishCollaborationPresence(v114.cursorOffset, v114.selectionStartOffset)

        return nil
    end

    if p75.props.initialText ~= p76.initialText and p75.props.initialText ~= p75.state.text and not p76.editInProgress and not p75.props.editInProgress then
        local initialText = p75.props.initialText
        local document = p75.document
        local v116 = p75:getHistory()

        p75:clearHistory(v116)
        p75:endHistoryTransaction(v116)

        local v117 = p75:getDocumentRevision(p75.props.scriptId)
        local v118 = p75:loadDocument(initialText, v117, {
            cursorOffset = 0,
            selectionStartOffset = 0,
            canvasPosition = Vector2.zero
        })

        v118.lintDiagnostics = p75:rebaseLintDiagnostics(document, p75.document, v117)

        local document2 = p75.document

        p75:loadTextBox(initialText, 0, 0, nil, true)
        p75:setState(v118)
        p75:publishLintDiagnostics(initialText, v117, v118.lintDiagnostics)

        local scriptId = p75.props.scriptId

        task.defer(function() -- line: 1070
            -- upvalues: p75 (copy), initialText (copy), document2 (copy), scriptId (copy)
            if p75.props.scriptId ~= scriptId or p75.state.text ~= initialText then
                return nil
            end

            local v119 = p75.scrollingFrameRef:getValue()

            if v119 then
                v119.CanvasPosition = Vector2.zero
            end

            local v120 = p75.props.textBoxRef:getValue()

            if v120 then
                p75:syncNativeSelection(v120, 0, 0)
            end

            p75:updateVisibleRange(document2)
        end)
        p75:scheduleAnalysis(initialText, v117)
        p75:scheduleValidation(initialText, v117)

        return nil
    end

    if p75.props.initialText ~= p76.initialText and p76.editInProgress then
        p75:setEditInProgress(p75.props.scriptId, true)
    end

    if p77.textSize ~= p75.state.textSize then
        p75:setState({
            maxLineWidth = p75:measureMaxLineWidth(p75.document, p75.state.textSize)
        })
        p75:updateVisibleRange()
        p75:updateNativeWindowGeometry()
    end

    if p76.textSize ~= p75.props.textSize and p75.props.textSize ~= p75.state.textSize then
        p75:setState({
            textSize = p75.props.textSize
        })
    end

    if not p77.goToLineOpen and p75.state.goToLineOpen then
        task.defer(function() -- line: 1104
            -- upvalues: p75 (copy)
            local v121 = p75.goToLineRef:getValue()

            if v121 ~= nil then
                v121 = v121:CaptureFocus()
            end

            return v121
        end)
    end

    if p76.diagnostics ~= p75.props.diagnostics or p77.lintDiagnostics ~= p75.state.lintDiagnostics then
        p75:clearEditorHover()
    end

    if p76.autocompleteWorkspace ~= p75.props.autocompleteWorkspace and didScriptWorkspaceDependenciesChange(p75.state.text, p76.autocompleteWorkspace, p75.props.autocompleteWorkspace) then
        p75:invalidateIntelliSense()
        p75:scheduleAnalysis(p75.state.text, p75.state.revision)
    end

    if p76.diagnostics ~= p75.props.diagnostics then
        task.defer(function() -- line: 1121
            -- upvalues: p75 (copy)
            return p75:focusPendingRunDiagnostic()
        end)
    end

    p75:syncCompletionSnapshot()
end

function v40.willUnmount(p78) -- line: 1127
    -- upvalues: v40 (copy)
    p78.mounted = false
    p78.collaborationRevealReady = false
    p78:clearTouchCaretState()

    if v40.activeEditors[p78.props.scriptId] == p78 then
        v40.activeEditors[p78.props.scriptId] = nil
    end

    p78.validationGeneration += 1
    p78.analysisGeneration += 1
    p78.intelliSenseGeneration += 1
    p78.hoverGeneration += 1
    p78:storeCurrentView(p78.props.scriptId, p78.state)

    if p78:canMutateDocument() then
        p78:updateScriptContents(p78.props.scriptId, p78.state.text)
    end

    p78.props.runtime.flushScriptEditorPreferences()

    local collaboration = p78.props.runtime.collaboration

    if collaboration ~= nil then
        collaboration.updatePresence(nil)
    end

    p78.maid:DoCleaning()
end

function v40.publishCollaborationPresence(p79, p80, p81, p82, p83) -- line: 1153
    local v122 = if p80 == nil then p79.state.cursorOffset else p80
    local v123 = if p81 == nil then p79.state.selectionStartOffset else p81
    local v124 = if p82 == nil then p79:getViewportAnchorOffset() else p82
    local v125 = if p83 == nil then p79:getViewportAnchorLineFraction() else p83

    if not p79.props.collaborationActive then
        return nil
    end

    local collaboration = p79.props.runtime.collaboration

    if collaboration ~= nil then
        collaboration.updatePresence(p79.props.scriptId, v122, v123, v124, v125)
    end
end

function v40.activateCollaborationPresence(p84, p85) -- line: 1174
    if not p85 then
        return nil
    end

    local scriptId = p84.props.scriptId

    task.defer(function() -- line: 1179
        -- upvalues: p84 (copy), p85 (copy), scriptId (copy)
        if not p84.mounted or p84.props.scriptId ~= scriptId or not p85.Parent then
            return nil
        end

        p84:updateSelectionState(p85)
    end)
end

function v40.getViewportAnchorOffset(p86, p87) -- line: 1186
    local v126

    if p87 ~= nil then
        v126 = p87
    else
        local v127 = p86.scrollingFrameRef:getValue()

        if v127 ~= nil then
            v127 = v127.CanvasPosition.Y
        end

        v126 = v127
    end

    if v126 == nil then
        v126 = p86.state.canvasPosition.Y
    end

    local v130 = math.clamp(math.floor(math.max(0, v126) / p86:getLineHeight()) + 1, 1, p86.document:getLineCount())

    return p86.document:getLineStartOffset(v130)
end

function v40.getViewportAnchorLineFraction(p88, p89) -- line: 1202
    local v131

    if p89 ~= nil then
        v131 = p89
    else
        local v132 = p88.scrollingFrameRef:getValue()

        if v132 ~= nil then
            v132 = v132.CanvasPosition.Y
        end

        v131 = v132
    end

    local _math = math

    if v131 == nil then
        v131 = p88.state.canvasPosition.Y
    end

    local v133 = _math.max(0, v131) / p88:getLineHeight()

    return (math.clamp(v133 - math.floor(v133), 0, 0.999999))
end

function v40.getLineHeight(p90, p91) -- line: 1219
    return (if p91 == nil then p90.state.textSize else p91) * 1.35
end

function v40.scaleUi(p92, p93) -- line: 1225
    -- upvalues: scaleScriptEditorUi (copy)
    return scaleScriptEditorUi(p93, p92.props.uiScale)
end

function v40.scaleUiText(p94, p95) -- line: 1228
    -- upvalues: scaleScriptEditorText (copy)
    return scaleScriptEditorText(p95, p94.props.uiScale)
end

function v40.setTextSize(p96, p97) -- line: 1231
    -- upvalues: SCRIPT_EDITOR_MAX_FONT_SIZE (copy), SCRIPT_EDITOR_MIN_FONT_SIZE (copy)
    local v135 = math.clamp(p97, SCRIPT_EDITOR_MIN_FONT_SIZE, SCRIPT_EDITOR_MAX_FONT_SIZE)

    p96.hoverLineCache = nil
    p96:clearEditorHover()
    p96:setState({
        fontSizeMenuOpen = false,
        textSize = v135
    })
    p96.props.onTextSizeChanged(v135)
end

function v40.updateFindState(p98, p99, p100) -- line: 1241
    -- upvalues: v40 (copy)
    local v136 = if p100 == nil then {} else p100
    local t19 = {
        mode = p98.state.findMode,
        collapsed = p98.state.findCollapsed,
        query = p98.state.findQuery,
        replacement = p98.state.replacement,
        matchCase = p98.state.matchCase,
        wholeWord = p98.state.wholeWord
    }

    for v137, v138 in p99 do
        t19[v137] = v138
    end

    v40.sessionFindState = t19
    p98:setState({
        findMode = t19.mode,
        findCollapsed = t19.collapsed,
        findQuery = t19.query,
        replacement = t19.replacement,
        matchCase = t19.matchCase,
        wholeWord = t19.wholeWord
    })

    if v136.activeMatch ~= nil then
        p98:setState({
            activeMatch = v136.activeMatch
        })
    end

    if v136.findFocusVersion ~= nil then
        p98:setState({
            findFocusVersion = v136.findFocusVersion
        })
    end

    if v136.goToLineOpen ~= nil then
        p98:setState({
            goToLineOpen = v136.goToLineOpen
        })
    end
end

function v40.openFind(p101, p102) -- line: 1282
    local v139 = p101.props.textBoxRef:getValue()

    if if v139 == nil then v139 else v139:IsFocused() then
        v139:ReleaseFocus()
    end

    p101:updateFindState({
        collapsed = false,
        mode = p102
    }, {
        goToLineOpen = false,
        findFocusVersion = p101.state.findFocusVersion + 1
    })
end

function v40.getDiagnosticsData(p103) -- line: 1299
    -- upvalues: ScriptDiagnosticSeverity (copy)
    local diagnosticsCache = p103.diagnosticsCache

    if (if diagnosticsCache == nil then diagnosticsCache else diagnosticsCache.server) == p103.props.diagnostics and diagnosticsCache.lint == p103.state.lintDiagnostics and diagnosticsCache.scriptId == p103.props.scriptId and diagnosticsCache.revision == p103.state.revision then
        return diagnosticsCache
    end

    local diagnostics = p103.props.diagnostics
    local t20 = {}
    local n1 = 0

    for v140, v141 in diagnostics do
        local _ = v140 - 1

        if (v141.scriptId == p103.props.scriptId and v141.revision == p103.state.revision) == true then
            n1 += 1
            t20[n1] = v141
        end
    end

    local function v142(p104) -- line: 1327
        -- upvalues: ScriptDiagnosticSeverity (copy)
        return p104.severity == ScriptDiagnosticSeverity.ERROR
    end

    local v143 = false

    for v144, v145 in t20 do
        local _ = v144 - 1

        if v145.severity == ScriptDiagnosticSeverity.ERROR then
            v143 = true
            break
        end
    end

    local lintDiagnostics = p103.state.lintDiagnostics
    local t21 = {}
    local n2 = 0

    for v146, v147 in lintDiagnostics do
        local _ = v146 - 1

        if (v147.scriptId == p103.props.scriptId and v147.revision == p103.state.revision) == true then
            n2 += 1
            t21[n2] = v147
        end
    end

    if not v143 then
        local t22 = {}
        local v148 = #t22
        local v149 = #t20

        table.move(t20, 1, v149, v148 + 1, t22)
        t20 = t22

        local v150 = v148 + v149

        table.move(t21, 1, #t21, v150 + 1, t22)
    end

    local n3 = 0

    for _, v151 in t20 do
        if v151.severity == ScriptDiagnosticSeverity.ERROR then
            n3 += 1
        end
    end

    local t23 = {
        server = p103.props.diagnostics,
        lint = p103.state.lintDiagnostics,
        scriptId = p103.props.scriptId,
        revision = p103.state.revision,
        all = t20,
        errorCount = n3,
        warningCount = #t20 - n3
    }

    p103.diagnosticsCache = t23
    p103.diagnosticsByLineCache = nil

    return t23
end

function v40.getDiagnosticsByLine(p105) -- line: 1387
    local all = p105:getDiagnosticsData().all
    local v152 = p105.document:getLineCount()
    local diagnosticsByLineCache = p105.diagnosticsByLineCache

    if (if diagnosticsByLineCache == nil then diagnosticsByLineCache else diagnosticsByLineCache.diagnostics) == all and diagnosticsByLineCache.lineCount == v152 then
        return diagnosticsByLineCache.byLine
    end

    local t24 = {}

    for _, v153 in all do
        local v155 = math.clamp(math.floor(v153.startLine), 1, v152)
        local t25 = {
            firstLine = v155,
            lastLine = math.clamp(math.floor(v153.endLine), v155, v152)
        }
        local v157, lastLine = t25.firstLine, t25.lastLine
        local v158 = false

        while true do
            if v158 then
                v157 += 1
            else
                v158 = true
            end

            if not (v157 <= lastLine) then
                break
            end

            local v159 = t24[v157]

            if v159 then
                table.insert(v159, v153)
            else
                t24[v157] = { v153 }
            end
        end
    end

    p105.diagnosticsByLineCache = {
        diagnostics = all,
        lineCount = v152,
        byLine = t24
    }

    return t24
end

function v40.getDiagnosticsForLine(p106, p107) -- line: 1438
    local v161 = math.clamp(math.floor(p107), 1, p106.document:getLineCount())

    return p106:getDiagnosticsByLine()[v161] or {}
end

function v40.storeCurrentView(_, p109, p110) -- line: 1442
    -- upvalues: v40 (copy)
    v40.sessionViews[p109] = {
        cursorOffset = p110.cursorOffset,
        selectionStartOffset = p110.selectionStartOffset,
        canvasPosition = p110.canvasPosition
    }
end

function v40.canMutateDocument(p111) -- line: 1452
    return not p111.props.collaborationReadOnly
end

function v40.applyNativeTextTransform(p112, p113, p114) -- line: 1455
    if not p112:canMutateDocument() then
        p112:loadTextBox(p112.state.text, p112.state.cursorOffset, p112.state.selectionStartOffset, p112:getNativeWindowHint(p112.state.text))

        return nil
    end

    local t26 = {
        textBox = p113,
        source = p114.source,
        cursorOffset = p114.endOffset,
        selectionStartOffset = p114.startOffset
    }

    p112.pendingSelectionRestore = t26
    p112:setWindow(p113, p114.source, p114.endOffset, p114.startOffset, p112:getNativeWindowHint(p114.source))
    p112:handleTextChanged(p114.source, "isolated", nil, {
        cursorOffset = p114.endOffset,
        selectionStartOffset = p114.startOffset
    })
    p112:finishSelectionRestore(t26)
end

function v40.setWindow(p115, p116, p117, p118, p119, p120, p121) -- line: 1474
    -- upvalues: NATIVE_TEXT_LIMIT (copy), rememberReplacedNativeText (copy), resolveNativeWindow (copy), usesNativeWindow (copy), sliceByOffset (copy)
    local v162 = p121
    local v163 = p121

    if p121 == nil then
        v162 = false
        v163 = false
    end

    local nativeWindow = p115.nativeWindow
    local v164 = usesNativeWindow(#p117, not v163 and nativeWindow.windowed)
    local v165 = resolveNativeWindow(p117, p118, p119, v164, if p115.document.source == p117 then p115.document.lineStarts else nil, p120)
    local window, standIn = v165.window, v165.standIn
    local v166 = window.start == 0 and window["end"] == #p117
    local v167 = if v166 then p117 else sliceByOffset(p117, window.start, window["end"])

    assert(#v167 <= NATIVE_TEXT_LIMIT, "[ScriptEditor] The TextBox window exceeds the native text limit.")

    local v170 = if v166 then "" else sliceByOffset(p117, 0, window.start)
    local v169 = if v166 then "" else sliceByOffset(p117, window["end"])
    local applyingText = p115.applyingText

    p115.applyingText = true

    local function v171() -- line: 1492
        -- upvalues: v162 (ref), p115 (copy), p116 (copy), p117 (copy), p118 (copy), p119 (copy), nativeWindow (copy), v164 (copy), window (copy), standIn (copy), v166 (copy), v167 (copy), v169 (copy), v170 (copy), rememberReplacedNativeText (copy)
        local Text = if v164 or nativeWindow.windowed then p116.Text else nil

        if v166 or Text ~= v167 then
            p116.Text = v167
        end

        if v162 then
            p115.replacedNativeTexts = {}
        elseif Text ~= nil then
            local v172 = v170 ~= nativeWindow.prefix or v169 ~= nativeWindow.suffix

            p115.replacedNativeTexts = rememberReplacedNativeText(p115.replacedNativeTexts, if v172 then {
                text = Text,
                prefix = nativeWindow.prefix,
                suffix = nativeWindow.suffix
            } else nil, v167)
        end

        p115.nativeWindow = {
            docText = p117,
            start = window.start,
            ["end"] = window["end"],
            prefix = v170,
            suffix = v169,
            generation = if nativeWindow.start ~= window.start or p115.textBoxText ~= v167 then nativeWindow.generation + 1 else nativeWindow.generation,
            standIn = standIn,
            windowed = v164
        }
        p115.textBoxText = v167
        p115:writeNativeSelection(p116, p118, p119)
    end

    local ok, result = pcall(v171)

    p115.applyingText = applyingText

    if not ok then
        error(result, 0)
    end

    p115:updateNativeWindowGeometry()
end

function v40.writeNativeSelection(p122, p123, p124, p125) -- line: 1529
    -- upvalues: DeviceUtil (copy), documentToNativeOffset (copy)
    local nativeWindow = p122.nativeWindow
    local v173 = #p123.Text
    local v174 = documentToNativeOffset(nativeWindow, p124, v173)
    local v175 = if nativeWindow.standIn then v174 else documentToNativeOffset(nativeWindow, p125, v173)
    local v176 = #nativeWindow.docText

    nativeWindow.applied = {
        cursorOffset = math.clamp(p124, 0, v176),
        selectionStartOffset = math.clamp(p125, 0, v176),
        nativeCursorOffset = v174,
        nativeSelectionStartOffset = v175
    }

    if p123.CursorPosition == -1 and not p123:IsFocused() and DeviceUtil.isMobileControls() then
        return nil
    end

    local v177 = v174 + 1
    local v178 = if v175 == v174 then -1 else v175 + 1

    if p123.CursorPosition ~= v177 then
        p123.CursorPosition = v177
    end

    if p123.SelectionStart ~= v178 then
        p123.SelectionStart = v178
    end
end

function v40.syncNativeSelection(p126, p127, p128, p129) -- line: 1556
    -- upvalues: getNativeWindowResliceUrgency (copy), isNativeSelectionStandIn (copy), usesNativeWindow (copy)
    local v179 = if p129 == nil then p128 else p129
    local touchCaretHold = p126.touchCaretHold

    if touchCaretHold ~= nil and (p128 ~= touchCaretHold.offset or v179 ~= touchCaretHold.offset) then
        p126.touchCaretHold = nil
    end

    local nativeWindow = p126.nativeWindow
    local v180 = #nativeWindow.docText
    local v182 = getNativeWindowResliceUrgency(nativeWindow, v180, p128, v179, (usesNativeWindow(v180, nativeWindow.windowed)))

    if v182 == "immediate" and p127.Text == p126.textBoxText then
        p126:setWindow(p127, nativeWindow.docText, p128, v179)

        return nil
    end

    nativeWindow.standIn = nativeWindow.windowed and isNativeSelectionStandIn(p128, v179)
    p126:writeNativeSelection(p127, p128, v179)

    if v182 ~= "none" then
        p126.nativeWindowReslicePending = true
    end
end

function v40.readNativeOffsets(_, p131) -- line: 1580
    if p131.CursorPosition == -1 then
        return nil
    end

    local v183 = #p131.Text
    local v185 = math.clamp(p131.CursorPosition - 1, 0, v183)

    return {
        v185,
        if p131.SelectionStart == -1 then v185 else math.clamp(p131.SelectionStart - 1, 0, v183)
    }
end

function v40.readNativeSelection(p132, p133, p134) -- line: 1588
    -- upvalues: mapNativeSelectionToDocument (copy)
    local v188 = p134 ~= nil and p134
    local v189 = p132:readNativeOffsets(p133)

    if v189 ~= nil then
        local nativeWindow = p132.nativeWindow

        if not nativeWindow.windowed then
            return {
                cursorOffset = v189[1],
                selectionStartOffset = v189[2]
            }
        end

        if p133.Text == p132.textBoxText then
            return mapNativeSelectionToDocument(nativeWindow, v189[1], v189[2], nativeWindow.applied, nativeWindow.standIn)
        end

        if v188 then
            return {
                cursorOffset = nativeWindow.start + v189[1],
                selectionStartOffset = nativeWindow.start + v189[2]
            }
        end
    end

    return nil
end

function v40.isNativeSelectionApplied(p135, p136) -- line: 1614
    local applied = p135.nativeWindow.applied

    if applied ~= nil and p136.Text == p135.textBoxText then
        local v191 = p135:readNativeOffsets(p136)
        local v190 = v191 ~= nil and v191[1] == applied.nativeCursorOffset and v191[2] == applied.nativeSelectionStartOffset

        return v190
    end

    return false
end

do
    function v40.requestNativeWindowReslice(p137, p138, p139) -- line: 1622
        -- upvalues: getNativeWindowResliceUrgency (copy), usesNativeWindow (copy)
        local nativeWindow = p137.nativeWindow
        local v192 = #nativeWindow.docText

        if getNativeWindowResliceUrgency(nativeWindow, v192, p138, p139, usesNativeWindow(v192, nativeWindow.windowed)) ~= "none" then
            p137.nativeWindowReslicePending = true
        end
    end
end

do
    function v40.flushNativeWindowReslice(p140) -- line: 1630
        -- upvalues: getNativeWindowResliceUrgency (copy), usesNativeWindow (copy), v34 (copy)
        if not p140.nativeWindowReslicePending then
            return nil
        end

        local activeTextBox = p140.activeTextBox

        if not (if activeTextBox == nil then activeTextBox else activeTextBox.Parent) or not activeTextBox:IsFocused() or p140.pointerCaretPressActive or os.clock() - p140.nativeTextInputClock < 0.25 or v34() then
            return nil
        end

        local nativeWindow = p140.nativeWindow

        if nativeWindow.docText ~= p140.state.text or activeTextBox.Text ~= p140.textBoxText then
            return nil
        end

        p140.nativeWindowReslicePending = false

        local v193 = p140:readNativeSelection(activeTextBox) or {
            cursorOffset = p140.state.cursorOffset,
            selectionStartOffset = p140.state.selectionStartOffset
        }
        local v194 = #nativeWindow.docText

        if getNativeWindowResliceUrgency(nativeWindow, v194, v193.cursorOffset, v193.selectionStartOffset, usesNativeWindow(v194, nativeWindow.windowed)) == "none" then
            return nil
        end

        p140:setWindow(activeTextBox, nativeWindow.docText, v193.cursorOffset, v193.selectionStartOffset)
    end
end

do
    function v40.updateNativeWindowGeometry(p141) -- line: 1661
        -- upvalues: sliceByOffset (copy)
        local nativeWindow, document = p141.nativeWindow, p141.document

        if document.source ~= nativeWindow.docText then
            return nil
        end

        local v195, v196

        if nativeWindow.start > 0 then
            local line = document:offsetToPosition(nativeWindow.start).line
            local v197 = document:getLineStartOffset(line)

            v195 = (line - 1) * p141:getLineHeight()
            v196 = if v197 < nativeWindow.start and document:offsetToPosition(nativeWindow["end"]).line == line then p141:measureTextWidth(sliceByOffset(nativeWindow.docText, v197, nativeWindow.start), p141.state.textSize, false) else 0
        else
            v195 = 0
            v196 = 0
        end

        local v198 = UDim.new(0, v195)
        local v199 = UDim.new(0, v196)

        if p141.nativeWindowPaddingTop:getValue() ~= v198 then
            p141.setNativeWindowPaddingTop(v198)
        end

        if p141.nativeWindowPaddingLeft:getValue() ~= v199 then
            p141.setNativeWindowPaddingLeft(v199)
        end
    end
end

do
    function v40.needsWindowedPointerCorrection(p142, p143, p144) -- line: 1687
        local nativeWindow = p142.nativeWindow

        if not nativeWindow.windowed then
            return false
        end

        if nativeWindow.standIn or p143 < nativeWindow.start or nativeWindow["end"] < p143 then
            return true
        end

        local document = p142.document

        if nativeWindow.start ~= 0 and document.source == nativeWindow.docText then
            local line = document:offsetToPosition(nativeWindow.start).line
            local v200 = document:getLineStartOffset(line) < nativeWindow.start and document:offsetToPosition(nativeWindow["end"]).line ~= line and document:offsetToPosition(p143).line == line and p144 ~= p143

            return v200
        end

        return false
    end
end

do
    function v40.composeNativeText(p145, p146) -- line: 1703
        local nativeWindow = p145.nativeWindow
        local prefix, suffix = nativeWindow.prefix, nativeWindow.suffix

        if prefix ~= "" or suffix ~= "" then
            return prefix .. p146 .. suffix
        end

        return p146
    end
end

do
    function v40.mirrorsDocument(p147, p148, p149) -- line: 1709
        local nativeWindow = p147.nativeWindow
        local prefix, suffix, docText = nativeWindow.prefix, nativeWindow.suffix, nativeWindow.docText

        if prefix == "" and suffix == "" then
            return p148.Text == p149
        end

        if docText == p149 then
            return p148.Text == p147.textBoxText
        end

        return false
    end
end

do
    function v40.toDocumentOffset(p150, p151) -- line: 1719
        -- upvalues: nativeToDocumentOffset (copy)
        return nativeToDocumentOffset(p150.nativeWindow, p151)
    end
end

do
    function v40.getNativeWindowHint(p152, p153) -- line: 1722
        local nativeWindow = p152.nativeWindow

        return {
            start = nativeWindow.start,
            ["end"] = nativeWindow["end"] + #p153 - #nativeWindow.docText
        }
    end
end

do
    function v40.transformNativeWindow(p154, p155, p156) -- line: 1729
        -- upvalues: transformScriptTextOffset (copy)
        local nativeWindow = p154.nativeWindow

        return if nativeWindow.docText == p155 then {
            start = transformScriptTextOffset(nativeWindow.start, p156, "before"),
            ["end"] = transformScriptTextOffset(nativeWindow["end"], p156, "after")
        } else nil
    end
end

do
    function v40.isLeakedNativeWindowText(p157, p158) -- line: 1739
        local nativeWindow = p157.nativeWindow
        local prefix, suffix = nativeWindow.prefix, nativeWindow.suffix

        if prefix == "" and suffix == "" or p158 ~= p157.textBoxText or p158 == p157.state.text then
            return false
        end

        warn("[ScriptEditor] Rejected a " .. tostring(#p158) .. "-byte TextBox window passed as the whole document.")

        return true
    end
end

do
    function v40.finishSelectionRestore(p159, p160) -- line: 1749
        -- upvalues: DeviceUtil (copy), RunService (copy)
        local textBox = p160.textBox

        task.spawn(function() -- line: 1752
            -- upvalues: p159 (copy), p160 (copy), textBox (copy), DeviceUtil (copy), RunService (copy)
            RunService.Heartbeat:Wait()

            if p159.pendingSelectionRestore == p160 then
                if p159.activeTextBox == textBox and p159:mirrorsDocument(textBox, p160.source) then
                    if not textBox:IsFocused() and not DeviceUtil.isMobileControls() then
                        textBox:CaptureFocus()
                    end

                    p159:syncNativeSelection(textBox, p160.cursorOffset, p160.selectionStartOffset)
                    p159.pendingSelectionRestore = nil
                    p159:setState({
                        cursorOffset = p160.cursorOffset,
                        selectionStartOffset = p160.selectionStartOffset
                    })

                    return
                end

                p159.pendingSelectionRestore = nil

                if p159.activeTextBox == textBox then
                    p159:updateSelectionState(textBox)
                end
            end

            return nil
        end)
    end
end

do
    function v40.scheduleSelectionRestore(p161, p162) -- line: 1775
        local v202 = p161.props.textBoxRef:getValue()

        if not v202 then
            return nil
        end

        local t30 = {
            textBox = v202,
            source = p162.text,
            cursorOffset = p162.cursorOffset,
            selectionStartOffset = p162.selectionStartOffset
        }

        p161.pendingSelectionRestore = t30
        p161:finishSelectionRestore(t30)
    end
end

do
    function v40.registerTextBox(p163) -- line: 1789
        -- upvalues: DeviceUtil (copy), UserInputService (copy), normalizeScriptLineEndingOffset (copy), normalizeScriptLineEndings (copy), liftResolvedNativeScriptEdit (copy), resolveNativeScriptEdit (copy), widenResolvedNativeScriptEdit (copy), isStaleNativeText (copy), rememberReplacedNativeText (copy), v14 (copy), v15 (copy)
        local v203 = p163.props.textBoxRef:getValue()

        if not v203 or v203 == p163.activeTextBox then
            return nil
        end

        p163.activeTextBox = v203
        p163.activeTextBoxMaid:DoCleaning()
        p163:clearTouchCaretState()
        p163:setWindow(v203, p163.state.text, p163.state.cursorOffset, p163.state.selectionStartOffset, nil, true)
        p163:rememberStableNavigationSelection(v203)
        p163.activeTextBoxMaid:GiveTask(v203:GetPropertyChangedSignal("Text"):Connect(function() -- line: 1799
            -- upvalues: p163 (copy), v203 (copy), UserInputService (copy), normalizeScriptLineEndingOffset (copy), normalizeScriptLineEndings (copy), liftResolvedNativeScriptEdit (copy), resolveNativeScriptEdit (copy), widenResolvedNativeScriptEdit (copy), isStaleNativeText (copy), rememberReplacedNativeText (copy), v14 (copy), v15 (copy)
            if p163.applyingText then
                return nil
            end

            local Text = v203.Text

            if Text == p163.textBoxText then
                return nil
            end

            p163.touchCaretHold = nil

            local nativeWindow = p163.nativeWindow

            if (nativeWindow.prefix ~= "" or nativeWindow.suffix ~= "") and nativeWindow.docText ~= p163.state.text then
                p163:loadTextBox(p163.state.text, p163.state.cursorOffset, p163.state.selectionStartOffset)

                return nil
            end

            local v204 = p163:getPressedHistoryShortcutKey()

            if v204 ~= nil and p163.activeHistoryShortcutKeys[v204] == nil then
                p163:loadTextBox(p163.state.text, p163.state.cursorOffset, p163.state.selectionStartOffset, p163:getNativeWindowHint(p163.state.text))

                if p163:canMutateDocument() then
                    p163:executeKeyboardHistoryShortcut(v204)
                end

                return nil
            end

            local v205 = p163:composeNativeText(Text)
            local keyboardHistoryRestore = p163.keyboardHistoryRestore

            if keyboardHistoryRestore ~= nil and v205 ~= keyboardHistoryRestore.entry.text then
                p163:loadTextBox(keyboardHistoryRestore.entry.text, keyboardHistoryRestore.entry.cursorOffset, keyboardHistoryRestore.entry.selectionStartOffset, p163:getNativeWindowHint(keyboardHistoryRestore.entry.text))

                return nil
            end

            if not p163:canMutateDocument() then
                p163:loadTextBox(p163.state.text, p163.state.cursorOffset, p163.state.selectionStartOffset, p163:getNativeWindowHint(p163.state.text))

                return nil
            end

            local textBoxText = p163.textBoxText
            local docText = nativeWindow.docText
            local v206 = if v203.CursorPosition == -1 then #Text else math.max(0, v203.CursorPosition - 1)
            local v208 = if v203.SelectionStart == -1 then v206 else math.max(0, v203.SelectionStart - 1)
            local v210 = p163:toDocumentOffset(v206)
            local v211 = p163:toDocumentOffset(v208)
            local v212, v213

            if v14() then
                local v214 = UserInputService:IsKeyDown(Enum.KeyCode.V)

                if v214 then
                    v212 = v214
                    v213 = true
                else
                    local v215 = UserInputService:IsKeyDown(Enum.KeyCode.X)

                    if v215 then
                        v212 = v215
                        v213 = true
                    else
                        v213 = false
                    end
                end
            else
                v213 = false
            end

            if not v213 then
                v212 = (UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)) and (UserInputService:IsKeyDown(Enum.KeyCode.Insert) or UserInputService:IsKeyDown(Enum.KeyCode.Delete))
            end

            local v216 = if v212 then "other"
                elseif UserInputService:IsKeyDown(Enum.KeyCode.Backspace) then "backspace-key"
                elseif UserInputService:IsKeyDown(Enum.KeyCode.Delete) then "delete-key"
                elseif v15() then "text-key"
                else "other"
            local v217 = v216 == "other"

            if v217 then
                p163.nativeTextInputClock = os.clock()

                if not v212 and isStaleNativeText(p163.replacedNativeTexts, Text, nativeWindow.prefix, nativeWindow.suffix) then
                    warn("[ScriptEditor] Rejected a native undo of a replaced TextBox window.")
                    p163:loadTextBox(p163.state.text, p163.state.cursorOffset, p163.state.selectionStartOffset, p163:getNativeWindowHint(p163.state.text))

                    return nil
                end
            end

            if nativeWindow.standIn then
                local v218, v219, v220

                if v14() then
                    local v221 = UserInputService:IsKeyDown(Enum.KeyCode.X)

                    if v221 then
                        v219 = v221
                        v220 = true
                    else
                        v218 = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)
                        v220 = false
                    end
                else
                    v218 = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)
                    v220 = false
                end

                if not v220 then
                    v219 = v218 and UserInputService:IsKeyDown(Enum.KeyCode.Delete)
                end

                if v219 then
                    p163:loadTextBox(p163.state.text, p163.state.cursorOffset, p163.state.selectionStartOffset, p163:getNativeWindowHint(p163.state.text))
                    p163:showNativeClipboardLimitPrompt()

                    return nil
                end
            end

            local v222 = p163.state.cursorOffset - nativeWindow.start
            local v224 = resolveNativeScriptEdit(textBoxText, Text, v222, if nativeWindow.standIn then v222 else p163.state.selectionStartOffset - nativeWindow.start, v206, v208, v216)
            local v225 = if v224 == nil then nil else liftResolvedNativeScriptEdit(v224, docText, v205, nativeWindow.start)

            if v225 ~= nil and string.find(v225.descriptor.insertedText, "\n", 1, true) ~= nil then
                p163.nativeNewlineClock = os.clock()
            end

            local v226 = if not nativeWindow.standIn or v225 == nil then nil else widenResolvedNativeScriptEdit(v225, p163.state.cursorOffset, p163.state.selectionStartOffset)

            if v226 ~= nil then
                v225 = v226
                v205 = v226.nextText
                v210 = v226.descriptor.newEndOffset
                v211 = v210
            end

            local v227 = if v225 == nil or string.find(v225.descriptor.insertedText, "\r", 1, true) ~= nil then normalizeScriptLineEndings(v205) else v205

            if v227 ~= v205 then
                p163:applyNativeTextTransform(v203, {
                    source = v227,
                    startOffset = normalizeScriptLineEndingOffset(v205, v211),
                    endOffset = normalizeScriptLineEndingOffset(v205, v210)
                })

                return nil
            end

            local completionKeySession = p163.completionKeySession

            if completionKeySession ~= nil then
                completionKeySession = completionKeySession.accepted
            end

            if not v217 and completionKeySession ~= nil and v205 ~= completionKeySession.source then
                p163:applyEdit(completionKeySession.source, completionKeySession.cursorOffset)

                return nil
            end

            local completionSnapshot = p163.completionSnapshot

            if not v217 and completionSnapshot ~= nil then
                if p163:isUnshiftedTabDown() and p163:isCompletionInsertion(completionSnapshot, v205, "\t") then
                    local t31 = {
                        keyCode = Enum.KeyCode.Tab,
                        textBox = v203,
                        cursorOffset = completionSnapshot.cursorOffset,
                        selectionStartOffset = completionSnapshot.selectionStartOffset
                    }

                    p163.completionKeySession = t31
                    p163:applyCompletion(v203, completionSnapshot.source, completionSnapshot.context, completionSnapshot.selectedIndex, t31)

                    return nil
                end

                if p163:isCompletionInsertion(completionSnapshot, v205, "\n") then
                    local t32 = {
                        keyCode = Enum.KeyCode.Return,
                        textBox = v203,
                        cursorOffset = completionSnapshot.cursorOffset,
                        selectionStartOffset = completionSnapshot.selectionStartOffset
                    }

                    p163.completionKeySession = t32
                    p163:applyCompletion(v203, completionSnapshot.source, completionSnapshot.context, completionSnapshot.selectedIndex, t32)

                    return nil
                end
            end

            p163.completionSnapshot = nil

            if not v217 then
                local v229 = p163:getAutoClosingPairDeletionEdit(docText, v205, if v225 == nil then v225 else v225.descriptor)

                if v229 ~= nil then
                    p163:applyNativeTextTransform(v203, v229)

                    return nil
                end

                local v231 = p163:getAutoClosingPairEdit(docText, if v225 == nil then v225 else v225.descriptor)

                if v231 ~= nil then
                    p163:applyNativeTextTransform(v203, v231)

                    return nil
                end
            end

            if v226 == nil then
                p163.textBoxText = Text
                nativeWindow.docText = v205
                nativeWindow["end"] = nativeWindow.start + #Text
                nativeWindow.standIn = false
                nativeWindow.applied = nil

                local v232 = false

                for v233, v234 in p163.replacedNativeTexts do
                    local _ = v233 - 1

                    if v234.text == Text then
                        v232 = true
                        break
                    end
                end

                if v232 then
                    p163.replacedNativeTexts = rememberReplacedNativeText(p163.replacedNativeTexts, nil, Text)
                end
            end

            local v235 = if not v217 then p163:getAutoIndentedNewline(docText, if v225 == nil then v225 else v225.descriptor) else nil

            if v235 then
                p163:applyNativeTextTransform(v203, v235)

                return nil
            end

            local v237 = if not v217 then p163:getNewlyCompletedClosingLineOutdent(docText, v205, v210, if v225 == nil then v225 else v225.descriptor) else nil

            if v237 then
                p163:applyNativeTextTransform(v203, v237)

                return nil
            end

            if v226 ~= nil then
                p163:setWindow(v203, v205, v210, v211)
            end

            p163:handleTextChanged(v205, v217 and "isolated" or "native", v225, {
                cursorOffset = v210,
                selectionStartOffset = v211
            })
        end))
        p163.activeTextBoxMaid:GiveTask(v203:GetPropertyChangedSignal("CursorPosition"):Connect(function() -- line: 2008
            -- upvalues: p163 (copy), v203 (copy)
            p163:capturePointerCaretBeforeSelectionUpdate(v203)

            local pointerCaretDragSession = p163.pointerCaretDragSession

            if pointerCaretDragSession ~= nil then
                pointerCaretDragSession = pointerCaretDragSession.dragging
            end

            if pointerCaretDragSession then
                return nil
            end

            p163:scheduleSelectionPropertyUpdate(v203)
        end))
        p163.activeTextBoxMaid:GiveTask(v203:GetPropertyChangedSignal("SelectionStart"):Connect(function() -- line: 2019
            -- upvalues: p163 (copy), v203 (copy)
            p163:capturePointerCaretBeforeSelectionUpdate(v203)

            local pointerCaretDragSession = p163.pointerCaretDragSession

            if pointerCaretDragSession ~= nil then
                pointerCaretDragSession = pointerCaretDragSession.dragging
            end

            if pointerCaretDragSession then
                return nil
            end

            p163:scheduleSelectionPropertyUpdate(v203)
        end))
        task.defer(function() -- line: 2030
            -- upvalues: p163 (copy), v203 (copy), DeviceUtil (copy)
            if p163.activeTextBox ~= v203 or not v203.Parent then
                return nil
            end

            p163.suppressCollaborationPresenceActivation = true

            if not DeviceUtil.isMobileControls() then
                v203:CaptureFocus()
            end

            p163:syncNativeSelection(v203, p163.state.cursorOffset, p163.state.selectionStartOffset)
            p163.suppressCollaborationPresenceActivation = false
        end)
    end
end

do
    function v40.loadTextBox(p164, p165, p166, p167, p168, p169) -- line: 2042
        local v240 = p169 ~= nil and p169
        local v241 = p164.props.textBoxRef:getValue()

        if not v241 then
            return nil
        end

        p164:setWindow(v241, p165, p166, p167, p168, v240)
        p164:rememberStableNavigationSelection(v241)
    end
end

do
    function v40.registerScrollingFrame(p170) -- line: 2053
        -- upvalues: Maid (copy)
        local v242 = p170.scrollingFrameRef:getValue()

        if not v242 or p170.maid.ScriptEditorScrollFrame ~= nil then
            return nil
        end

        local v243 = Maid.new()

        p170.maid.ScriptEditorScrollFrame = v243
        v243:GiveTask(v242:GetPropertyChangedSignal("CanvasPosition"):Connect(function() -- line: 2060
            -- upvalues: p170 (copy), v242 (copy)
            p170.setGutterCanvasPosition(UDim2.fromOffset(0, -v242.CanvasPosition.Y))
            p170:scheduleScrollingFrameUpdate(v242, not p170.applyingCollaborationScroll and os.clock() >= p170.collaborationScrollPresenceSuppressedUntil)
        end))
        v243:GiveTask(v242:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- line: 2064
            -- upvalues: p170 (copy), v242 (copy)
            return p170:scheduleScrollingFrameUpdate(v242, os.clock() >= p170.collaborationScrollPresenceSuppressedUntil)
        end))
        v243:GiveTask(v242:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(function() -- line: 2067
            -- upvalues: p170 (copy)
            return p170:flushPendingCaretReveal()
        end))
        v242.CanvasPosition = p170.state.canvasPosition
        p170.setGutterCanvasPosition(UDim2.fromOffset(0, -v242.CanvasPosition.Y))
        p170:scheduleScrollingFrameUpdate(v242)
        p170:flushPendingCaretReveal()
    end
end

do
    function v40.scheduleScrollingFrameUpdate(p171, p172, p173) -- line: 2075
        local v244 = p173 == nil or p173

        p171:clearEditorHover()

        if v244 then
            p171.scrollingFramePresenceUpdatePending = true
        end

        if p171.scrollingFrameUpdateScheduled then
            return nil
        end

        p171.scrollingFrameUpdateScheduled = true
        task.defer(function() -- line: 2087
            -- upvalues: p171 (copy), p172 (copy)
            p171.scrollingFrameUpdateScheduled = false

            local scrollingFramePresenceUpdatePending = p171.scrollingFramePresenceUpdatePending

            p171.scrollingFramePresenceUpdatePending = false

            if not p171.mounted or p171.scrollingFrameRef:getValue() ~= p172 then
                return nil
            end

            local CanvasPosition, AbsoluteSize = p172.CanvasPosition, p172.AbsoluteSize
            local v245 = p171:getRenderLineRange(p171.document, CanvasPosition.Y, AbsoluteSize.Y)

            if CanvasPosition ~= p171.state.canvasPosition or AbsoluteSize ~= p171.state.viewportSize or v245.firstLine ~= p171.state.renderFirstLine or v245.lastLine ~= p171.state.renderLastLine then
                p171:setState({
                    canvasPosition = CanvasPosition,
                    viewportSize = AbsoluteSize,
                    renderFirstLine = v245.firstLine,
                    renderLastLine = v245.lastLine
                })
            end

            if not scrollingFramePresenceUpdatePending then
                return
            end

            p171:publishCollaborationPresence(p171.state.cursorOffset, p171.state.selectionStartOffset, p171:getViewportAnchorOffset(CanvasPosition.Y), p171:getViewportAnchorLineFraction(CanvasPosition.Y))
        end)
    end
end

do
    function v40.registerEditorHover(p174) -- line: 2110
        -- upvalues: UserInputService (copy)
        p174.maid:GiveTask(UserInputService.InputChanged:Connect(function(p175) -- line: 2111
            -- upvalues: p174 (copy)
            if p175.UserInputType == Enum.UserInputType.Touch then
                p174:updateTouchTap(p175)

                return nil
            end

            if p175.UserInputType ~= Enum.UserInputType.MouseMovement then
                return nil
            end

            local v247 = Vector2.new(p175.Position.X, p175.Position.Y)

            p174:schedulePointerDragSelection(v247)
            p174.lastHoverPosition = v247
            p174:scheduleEditorHover(v247)
        end))
    end
end

do
    function v40.getEditorOffsetAtPointer(p176, p177, p178) -- line: 2125
        -- upvalues: getOffsetAtVisualColumn (copy)
        local v248 = p178 ~= nil and p178
        local v249 = p176.scrollingFrameRef:getValue()

        if not v249 then
            return nil
        end

        local v250 = p177.X - v249.AbsolutePosition.X
        local v251 = p177.Y - v249.AbsolutePosition.Y
        local v253 = math.max(0, v249.AbsoluteSize.X - v249.ScrollBarThickness)
        local v255 = math.max(0, v249.AbsoluteSize.Y - v249.ScrollBarThickness)

        if v253 <= 0 or v255 <= 0 then
            return nil
        end

        local v256, v257, document, v258, v259, v260, v261, v262

        if not (v250 < 0) and not (v253 <= v250) and not (v251 < 0) and not (v255 <= v251) then
            v256 = (v251 + v249.CanvasPosition.Y) / p176:getLineHeight()
            v257 = math.floor(v256) + 1
            document = p176.document
            v258 = math.clamp(v257, 1, document:getLineCount())
            v259 = p176.document:getLineStartOffset(v258)
            v260 = p176.document:getLineEndOffset(v258)
            v261 = (v250 + v249.CanvasPosition.X - 8) / p176:getCharacterAdvance()
            v262 = math.max(0, v261)

            return getOffsetAtVisualColumn(p176.state.text, v259, v260, v262)
        end

        if not v248 then
            return nil
        end

        v250 = math.clamp(v250, 0, v253 - 1)
        v258 = math.clamp(math.floor((math.clamp(v251, 0, v255 - 1) + v249.CanvasPosition.Y) / p176:getLineHeight()) + 1, 1, p176.document:getLineCount())
        v259 = p176.document:getLineStartOffset(v258)
        v260 = p176.document:getLineEndOffset(v258)
        v262 = math.max(0, (v250 + v249.CanvasPosition.X - 8) / p176:getCharacterAdvance())

        return getOffsetAtVisualColumn(p176.state.text, v259, v260, v262)
    end
end

do
    function v40.capturePointerCaretBeforeSelectionUpdate(p179, p180) -- line: 2153
        -- upvalues: UserInputService (copy)
        if p179.pointerCaretPressActive or p179.pointerCaretCorrectionPending or not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) or p179.nativeWindow.windowed and (p179.applyingText or p179:isNativeSelectionApplied(p180)) then
            return nil
        end

        local lastHoverPosition = p179.lastHoverPosition

        if lastHoverPosition == nil then
            return nil
        end

        p179:beginPointerCaretPress(p180, lastHoverPosition)
    end
end

do
    function v40.correctPointerCaretAtPosition(p181, p182, p183) -- line: 2167
        -- upvalues: UserInputService (copy)
        local v265 = p181:getEditorOffsetAtPointer(p183)

        if v265 == nil then
            return nil
        end

        local text = p181.state.text
        local line = p181.document:offsetToPosition(v265).line
        local v266 = if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift) then p181.state.selectionStartOffset else v265

        p181.pointerCaretCorrectionGeneration += 1

        local pointerCaretCorrectionGeneration = p181.pointerCaretCorrectionGeneration

        p181.pointerCaretCorrectionPending = true
        task.defer(function() -- line: 2178
            -- upvalues: p181 (copy), p182 (copy), v265 (copy), text (copy), line (copy), pointerCaretCorrectionGeneration (copy), v266 (copy)
            if pointerCaretCorrectionGeneration ~= p181.pointerCaretCorrectionGeneration then
                return nil
            end

            if p181.mounted and p182.Parent and p181:mirrorsDocument(p182, text) then
                local v267 = p181:readNativeSelection(p182)

                if v267 ~= nil then
                    v267 = v267.cursorOffset
                end

                if (if v267 == nil then nil else p181.document:offsetToPosition(v267).line) ~= line or p181:needsWindowedPointerCorrection(v265, v267) then
                    p181:syncNativeSelection(p182, v265, v266)
                end

                p181.pointerCaretCorrectionPending = false
                p181:updateSelectionState(p182)

                return
            end

            p181.pointerCaretCorrectionPending = false

            return nil
        end)
    end
end

do
    function v40.beginPointerCaretPress(p184, p185, p186) -- line: 2199
        -- upvalues: UserInputService (copy)
        p184.touchCaretHold = nil

        local v268 = p184:getEditorOffsetAtPointer(p186)

        if p184.pointerCaretPressActive or v268 == nil then
            return nil
        end

        p184.pointerCaretPressActive = true
        p184.pointerCaretDragSession = {
            dragging = false,
            autoScrollDirection = 0,
            autoScrollElapsed = 0,
            textBox = p185,
            source = p184.state.text,
            anchorOffset = if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift) then p184.state.selectionStartOffset else v268,
            targetOffset = v268,
            initialPointerPosition = p186,
            pointerPosition = p186
        }
        p184:correctPointerCaretAtPosition(p185, p186)

        if not p184.nativeWindow.windowed or p184:countPointerClick(p186) ~= 3 then
            return
        end

        local line = p184.document:offsetToPosition(v268).line
        local v269 = if line < p184.document:getLineCount() then p184.document:getLineStartOffset(line + 1) else p184.document:getLineEndOffset(line)

        p184.pointerCaretDragSession = nil
        p184:overrideNativeSelection(p185, function() -- line: 2223
            -- upvalues: UserInputService (copy)
            return UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
        end, v269, p184.document:getLineStartOffset(line))
    end
end

do
    function v40.countPointerClick(p187, p188) -- line: 2228
        local elapsed = os.clock()

        if not (elapsed - p187.pointerClickClock <= 0.5 and (p188 - p187.pointerClickPosition).Magnitude <= 4 and p187.pointerClickCount < 3) then
            p187.pointerClickCount = 1
        else
            p187.pointerClickCount += 1
        end

        p187.pointerClickClock = elapsed
        p187.pointerClickPosition = p188

        return p187.pointerClickCount
    end
end

do
    function v40.schedulePointerDragSelection(p189, p190) -- line: 2242
        local pointerCaretDragSession = p189.pointerCaretDragSession

        if pointerCaretDragSession == nil then
            return nil
        end

        pointerCaretDragSession.pointerPosition = p190

        if not pointerCaretDragSession.dragging and (p190 - pointerCaretDragSession.initialPointerPosition).Magnitude >= 2 then
            pointerCaretDragSession.dragging = true
        end

        if not pointerCaretDragSession.dragging or p189.pointerCaretDragUpdateScheduled then
            return nil
        end

        p189.pointerCaretDragUpdateScheduled = true
        task.defer(function() -- line: 2261
            -- upvalues: p189 (copy), pointerCaretDragSession (copy)
            p189.pointerCaretDragUpdateScheduled = false

            if p189.pointerCaretDragSession == pointerCaretDragSession then
                p189:updatePointerDragSelection(pointerCaretDragSession)
            end
        end)
    end
end

do
    function v40.updatePointerDragSelection(p191, p192) -- line: 2268
        local textBox = p192.textBox

        if not p191.mounted or not textBox.Parent or not p191:mirrorsDocument(textBox, p192.source) or p191.state.text ~= p192.source then
            return nil
        end

        local v270 = p191:getEditorOffsetAtPointer(p192.pointerPosition, true)

        if v270 == nil then
            return nil
        end

        local applied = p191.nativeWindow.applied
        local v271 = v270 == p192.targetOffset
        local v272

        if v271 then
            local v273 = (if applied == nil then applied else applied.cursorOffset) == v270

            if v273 then
                local v274

                if applied.selectionStartOffset == p192.anchorOffset then
                    v274 = p191:isNativeSelectionApplied(textBox)

                    if v274 then
                        v274 = p191.state.cursorOffset == v270 and p191.state.selectionStartOffset == p192.anchorOffset
                    end
                else
                    v274 = false
                end

                v272 = v274
            else
                v272 = v273
            end
        else
            v272 = v271
        end

        if v272 then
            return nil
        end

        p192.targetOffset = v270
        p191:syncNativeSelection(textBox, v270, p192.anchorOffset)
        p191:updateSelectionState(textBox, false)
    end
end

do
    function v40.updatePointerDragAutoScroll(p193, p194) -- line: 2296
        local pointerCaretDragSession = p193.pointerCaretDragSession
        local v275 = p193.scrollingFrameRef:getValue()
        local v276 = not (if pointerCaretDragSession == nil then pointerCaretDragSession else pointerCaretDragSession.dragging)

        if not v276 then
            v276 = not (if v275 == nil then v275 else v275.Parent)
        end

        if v276 then
            return nil
        end

        local Y = v275.AbsolutePosition.Y
        local v278 = math.max(0, v275.AbsoluteSize.Y - v275.ScrollBarThickness)
        local v279 = Y + v278
        local v282 = math.min(p193:scaleUi(32), v278 / 2)

        if v282 <= 0 then
            return nil
        end

        local v283, v284

        if pointerCaretDragSession.pointerPosition.Y < Y + v282 then
            v283 = -1
            v284 = math.clamp((Y + v282 - pointerCaretDragSession.pointerPosition.Y) / v282, 0, 1)
        elseif pointerCaretDragSession.pointerPosition.Y > v279 - v282 then
            v283 = 1
            v284 = math.clamp((pointerCaretDragSession.pointerPosition.Y - (v279 - v282)) / v282, 0, 1)
        else
            v283 = 0
            v284 = 0
        end

        if v283 == 0 then
            pointerCaretDragSession.autoScrollDirection = 0
            pointerCaretDragSession.autoScrollElapsed = 0

            return nil
        end

        if v283 == pointerCaretDragSession.autoScrollDirection then
            pointerCaretDragSession.autoScrollElapsed += p194
        else
            pointerCaretDragSession.autoScrollDirection = v283
            pointerCaretDragSession.autoScrollElapsed = 0
        end

        local v288 = (math.exp(v284 * 3) - 1) / 19.085536923187668
        local v290 = math.pow(2, pointerCaretDragSession.autoScrollElapsed / 0.7)
        local v292 = math.min(240, v288 * 24 * v290)
        local v294 = math.max(0, v275.AbsoluteCanvasSize.Y - v275.AbsoluteSize.Y)
        local v296 = math.clamp(v275.CanvasPosition.Y + v283 * p193:getLineHeight() * v292 * p194, 0, v294)

        if v296 == v275.CanvasPosition.Y then
            return nil
        end

        v275.CanvasPosition = Vector2.new(v275.CanvasPosition.X, v296)
        p193:updatePointerDragSelection(pointerCaretDragSession)
    end
end

do
    function v40.finishPointerCaretPress(p195, p196) -- line: 2352
        local pointerCaretDragSession = p195.pointerCaretDragSession

        if pointerCaretDragSession ~= nil and p196 ~= nil then
            pointerCaretDragSession.pointerPosition = p196
        end

        if if pointerCaretDragSession == nil then pointerCaretDragSession else pointerCaretDragSession.dragging then
            p195:updatePointerDragSelection(pointerCaretDragSession)
        end

        p195.pointerCaretDragSession = nil
        p195.pointerCaretPressActive = false

        if pointerCaretDragSession ~= nil and not pointerCaretDragSession.dragging then
            p195:scheduleSelectionPropertyUpdate(pointerCaretDragSession.textBox)
        end
    end
end

do
    function v40.correctPointerCaret(p197, p198) -- line: 2370
        if p198.UserInputType ~= Enum.UserInputType.MouseButton1 then
            return nil
        end

        local v297 = p197.props.textBoxRef:getValue()

        if not v297 then
            return nil
        end

        p197:beginPointerCaretPress(v297, Vector2.new(p198.Position.X, p198.Position.Y))
    end
end

do
    function v40.beginTouchTap(p199, p200, p201) -- line: 2380
        local v298 = not p200

        if not v298 then
            local touchTapSession = p199.touchTapSession

            if touchTapSession ~= nil then
                touchTapSession = touchTapSession.input
            end

            v298 = touchTapSession == p201
        end

        if not v298 then
            p199.touchCaretHold = nil

            local v299 = Vector2.new(p201.Position.X, p201.Position.Y)
            local v300 = p199.scrollingFrameRef:getValue()
            local t36, cursorOffset

            if v300 and p199:getEditorOffsetAtPointer(v299) ~= nil then
                local v301 = p200:IsFocused()

                t36 = {
                    moved = false,
                    input = p201,
                    startPosition = v299,
                    startClock = os.clock(),
                    startCanvasPosition = v300.CanvasPosition,
                    focusedAtStart = v301
                }

                if v301 and p199.state.cursorOffset == p199.state.selectionStartOffset then
                    cursorOffset = p199.state.cursorOffset
                end

                t36.caretAtStart = cursorOffset
                t36.textAtStart = p199.state.text
                p199.touchTapSession = t36

                return
            end

            p199.touchTapSession = nil
        end

        return nil
    end
end

do
    function v40.isTouchTapMoved(p202, p203, p204) -- line: 2411
        local v302 = p202:scaleUi(12)
        local v303 = p202.scrollingFrameRef:getValue()

        return v302 < (p204 - p203.startPosition).Magnitude or v303 ~= nil and v302 < (v303.CanvasPosition - p203.startCanvasPosition).Magnitude
    end
end

do
    function v40.updateTouchTap(p205, p206) -- line: 2428
        local touchTapSession = p205.touchTapSession

        if touchTapSession ~= nil and touchTapSession.input == p206 and not touchTapSession.moved then
            if p205:isTouchTapMoved(touchTapSession, Vector2.new(p206.Position.X, p206.Position.Y)) then
                touchTapSession.moved = true
            end

            return
        end

        return nil
    end
end

do
    function v40.finishTouchTap(p207, p208) -- line: 2437
        local touchTapSession = p207.touchTapSession

        if touchTapSession == nil or touchTapSession.input ~= p208 then
            return nil
        end

        p207.touchTapSession = nil

        if p208.UserInputState == Enum.UserInputState.Cancel then
            return nil
        end

        local v304 = Vector2.new(p208.Position.X, p208.Position.Y)

        if touchTapSession.moved or p207:isTouchTapMoved(touchTapSession, v304) then
            p207:restoreCaretAfterTouchScroll(touchTapSession)

            return nil
        end

        if touchTapSession.focusedAtStart and os.clock() - touchTapSession.startClock >= 0.5 then
            return nil
        end

        local v305 = p207.props.textBoxRef:getValue()

        if not v305 or v305 ~= p207.activeTextBox then
            return nil
        end

        p207:placeTouchCaret(v305, v304)
    end
end

do
    function v40.restoreCaretAfterTouchScroll(p209, p210) -- line: 2461
        local caretAtStart = p210.caretAtStart
        local v306 = p209.scrollingFrameRef:getValue()

        if caretAtStart == nil or not v306 or (v306.CanvasPosition - p210.startCanvasPosition).Magnitude <= p209:scaleUi(12) or p209.state.text ~= p210.textAtStart then
            return nil
        end

        local v307 = true

        if p209.state.cursorOffset == caretAtStart then
        elseif p209.state.cursorOffset == p209.state.selectionStartOffset then
            local v308 = p209.props.textBoxRef:getValue()

            if v308 and v308 == p209.activeTextBox then
                p209:syncNativeSelection(v308, caretAtStart, caretAtStart)
            end

            v307 = false
        end

        if v307 then
            return nil
        end

        p209:setState({
            cursorOffset = caretAtStart,
            selectionStartOffset = caretAtStart
        })
        p209:publishCollaborationPresence(caretAtStart, caretAtStart)
    end
end

do
    function v40.placeTouchCaret(p211, p212, p213) -- line: 2488
        local v309 = p211:getEditorOffsetAtPointer(p213)

        if v309 == nil then
            return nil
        end

        if p211.state.fontSizeMenuOpen then
            p211:setState({
                fontSizeMenuOpen = false
            })
        end

        if p211.state.contextMenuPosition ~= false then
            p211:setState({
                contextMenuPosition = false
            })
        end

        local scriptId = p211.props.scriptId
        local text = p211.state.text

        task.defer(function() -- line: 2506
            -- upvalues: p211 (copy), p212 (copy), v309 (copy), scriptId (copy), text (copy)
            if not p211.mounted
                or p211.props.scriptId ~= scriptId
                or p211.activeTextBox ~= p212
                or not p212.Parent
                or p211.state.text ~= text
                or not p211:mirrorsDocument(p212, text) then
                return nil
            end

            if not p212:IsFocused() then
                if not p211:canMutateDocument() then
                    p211:setState({
                        cursorOffset = v309,
                        selectionStartOffset = v309
                    })

                    return nil
                end

                p212:CaptureFocus()
            end

            p211:holdTouchCaret(p212, text, v309)
            p211:syncNativeSelection(p212, v309, v309)
            p211:updateSelectionState(p212, false)
        end)
    end
end

do
    function v40.holdTouchCaret(p214, p215, p216, p217) -- line: 2529
        p214.touchCaretHold = {
            reasserts = 0,
            textBox = p215,
            source = p216,
            offset = p217,
            expiresAt = os.clock() + 1
        }
    end
end

do
    function v40.reassertTouchCaret(p218, p219, p220) -- line: 2538
        -- upvalues: UserInputService (copy)
        local touchCaretHold = p218.touchCaretHold

        if touchCaretHold ~= nil then
            if touchCaretHold.textBox == p219 and not (os.clock() > touchCaretHold.expiresAt) and not (touchCaretHold.reasserts >= 3) and p220.cursorOffset == p220.selectionStartOffset and p218:mirrorsDocument(p219, touchCaretHold.source) and not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) and not (#UserInputService:GetKeysPressed() > 0) then
                if p220.cursorOffset == touchCaretHold.offset then
                    return false
                end

                touchCaretHold.reasserts += 1
                p218:syncNativeSelection(p219, touchCaretHold.offset, touchCaretHold.offset)

                return true
            end

            p218.touchCaretHold = nil
        end

        return false
    end
end

do
    function v40.clearTouchCaretState(p221) -- line: 2554
        p221.touchTapSession = nil
        p221.touchCaretHold = nil
        p221.touchReturnSnapshot = nil
    end
end

do
    function v40.handleTouchReturn(p222, p223) -- line: 2559
        -- upvalues: DeviceUtil (copy), RunService (copy), insertAutoIndentedNewline (copy)
        if not DeviceUtil.isMobileControls() or p223 ~= p222.activeTextBox or not p222:canMutateDocument() then
            return nil
        end

        local elapsed = os.clock()

        if p222.touchReturnSnapshot ~= nil or elapsed - p222.touchReturnClock < 0.1 then
            return nil
        end

        p222.touchReturnClock = elapsed

        local t37 = {
            textBox = p223,
            scriptId = p222.props.scriptId,
            source = p222.state.text,
            cursorOffset = p222.state.cursorOffset,
            selectionStartOffset = p222.state.selectionStartOffset
        }

        p222.touchReturnSnapshot = t37
        task.spawn(function() -- line: 2577
            -- upvalues: p222 (copy), p223 (copy), t37 (copy), RunService (copy), insertAutoIndentedNewline (copy)
            RunService.Heartbeat:Wait()

            if p222.touchReturnSnapshot ~= t37 then
                return nil
            end

            p222.touchReturnSnapshot = nil

            if not p222.mounted
                or p222.props.scriptId ~= t37.scriptId
                or p222.activeTextBox ~= p223
                or not p223.Parent
                or p223:IsFocused()
                or p222.state.text ~= t37.source
                or os.clock() - p222.nativeNewlineClock < 0.3
                or not p222:canMutateDocument() then
                return nil
            end

            local v310 = insertAutoIndentedNewline(t37.source, t37.cursorOffset, t37.selectionStartOffset)

            p222:applyEdit(v310.source, v310.startOffset, v310.endOffset, false)
            task.delay(0.1, function() -- line: 2589
                -- upvalues: v310 (copy), p222 (copy), p223 (copy)
                if not p222.mounted or p222.activeTextBox ~= p223 or not p223.Parent or p222.state.text ~= v310.source then
                    return nil
                end

                if not p223:IsFocused() then
                    p223:CaptureFocus()
                end

                p222:holdTouchCaret(p223, v310.source, v310.endOffset)
                p222:syncNativeSelection(p223, v310.endOffset, v310.endOffset)
            end)
        end)
    end
end

do
    function v40.clearEditorHover(p224) -- line: 2604
        if p224.hoverTargetKey == nil and p224.state.hoverContext == false then
            return nil
        end

        p224.hoverGeneration += 1
        p224.hoverTargetKey = nil

        if p224.mounted and p224.state.hoverContext ~= false then
            p224:setState({
                hoverContext = false
            })
        end
    end
end

do
    function v40.getEditorHoverTarget(p225, p226) -- line: 2616
        -- upvalues: ScriptDiagnosticSeverity (copy), getDiagnosticLineRange (copy)
        local v311 = p225.scrollingFrameRef:getValue()
        local v312 = p225.editorRootRef:getValue()

        if not v311 or not v312 then
            return nil
        end

        local v313 = p226.X - v311.AbsolutePosition.X
        local v314 = p226.Y - v311.AbsolutePosition.Y
        local v316 = math.max(0, v311.AbsoluteSize.X - v311.ScrollBarThickness)
        local v318 = math.max(0, v311.AbsoluteSize.Y - v311.ScrollBarThickness)

        if v314 < 0 or v318 <= v314 then
            return nil
        end

        local v320 = math.floor((v314 + v311.CanvasPosition.Y) / p225:getLineHeight()) + 1

        if v320 < 1 or p225.document:getLineCount() < v320 then
            return nil
        end

        local v321 = p225:getDiagnosticsForLine(v320)

        if v313 < 0 then
            if v313 < -p225:getGutterWidth() then
                return nil
            end

            local function v322(p227) -- line: 2639
                -- upvalues: ScriptDiagnosticSeverity (copy)
                return p227.severity == ScriptDiagnosticSeverity.ERROR
            end

            local v323

            for v324, v325 in v321 do
                local _ = v324 - 1

                if v325.severity == ScriptDiagnosticSeverity.ERROR == true then
                    v323 = v325
                    break
                end

                v323 = nil
            end

            if v323 == nil then
                v323 = v321[1]
            end

            return if v323 ~= nil then {
                type = "diagnostic",
                diagnostic = v323,
                anchor = Vector2.new(v311.AbsolutePosition.X - v312.AbsolutePosition.X + 4, v311.AbsolutePosition.Y - v312.AbsolutePosition.Y + v320 * p225:getLineHeight() - v311.CanvasPosition.Y),
                key = "diagnostic:" .. tostring(p225.props.scriptId) .. ":" .. tostring(p225.state.revision) .. ":" .. tostring(v320) .. ":" .. v323.code .. ":" .. tostring(v323.startLine) .. ":" .. tostring(v323.startColumn) .. ":" .. tostring(v323.endLine) .. ":" .. tostring(v323.endColumn)
            } else nil
        end

        if v316 <= v313 then
            return nil
        end

        local v332 = v313 + v311.CanvasPosition.X

        if v332 < 8 then
            return nil
        end

        local v333 = p225.document:getLineStartOffset(v320)
        local v334 = p225.document:getLineEndOffset(v320)
        local n4 = 0
        local v335

        for _, v336 in v321 do
            local v337 = getDiagnosticLineRange(v336, v320, v334 - v333)
            local v338 = v333 + v337.startOffset
            local v339 = v333 + v337.endOffset
            local v340 = 8 + p225:measureSourceWidth(v333, v338)
            local v342 = v340 + math.max(p225:getCharacterWidth(), p225:measureSourceWidth(v338, v339))

            if not (v332 < v340 or v342 < v332) and (v335 == nil or v335.severity == ScriptDiagnosticSeverity.WARNING and v336.severity == ScriptDiagnosticSeverity.ERROR) then
                n4 = v340
                v335 = v336
            end
        end

        if v335 == nil then
            if 8 + p225:measureSourceWidth(v333, v334) < v332 then
                return nil
            end

            local highlightCache = p225.state.highlightCache

            if highlightCache.source ~= p225.state.text then
                return nil
            end

            local hoverLineCache = p225.hoverLineCache
            local v343 = (if hoverLineCache == nil then hoverLineCache else hoverLineCache.source) == p225.state.text and hoverLineCache.textSize == p225.state.textSize and hoverLineCache.line == v320
            local v344

            if v343 then
                v344 = hoverLineCache.zones
            else
                v344 = {}

                local tokens = highlightCache.tokens
                local v345 = 0
                local v346 = #tokens

                while v345 < v346 do
                    local v348 = math.floor((v345 + v346) / 2)

                    if tokens[v348 + 1].endOffset <= v333 then
                        v345 = v348 + 1
                    else
                        v346 = v348
                    end
                end

                local v349 = false

                repeat
                    if v349 then
                        v345 += 1
                    else
                        v349 = true
                    end

                    local v350 = true

                    if v345 < #tokens then
                        local v351 = tokens[v345 + 1]

                        if v334 <= v351.startOffset then
                        else
                            if v351.type == "iden" or v351.type == "builtin" or v351.type == "func" then
                                table.insert(v344, {
                                    token = v351,
                                    startX = 8 + p225:measureSourceWidth(v333, v351.startOffset),
                                    endX = 8 + p225:measureSourceWidth(v333, v351.endOffset)
                                })
                            end

                            v350 = false
                        end
                    end
                until v350

                p225.hoverLineCache = {
                    source = p225.state.text,
                    textSize = p225.state.textSize,
                    line = v320,
                    zones = v344
                }
            end

            local v352

            for v353, v354 in v344 do
                local _ = v353 - 1

                if (v354.startX <= v332 and v332 <= v354.endX) == true then
                    v352 = v354
                    break
                end

                v352 = nil
            end

            if v352 == nil then
                return nil
            end

            local v355 = Vector2.new(v311.AbsolutePosition.X - v312.AbsolutePosition.X + v352.startX - v311.CanvasPosition.X, v311.AbsolutePosition.Y - v312.AbsolutePosition.Y + v320 * p225:getLineHeight() - v311.CanvasPosition.Y)

            return {
                type = "symbol",
                token = v352.token,
                anchor = v355,
                key = "symbol:" .. tostring(p225.props.scriptId) .. ":" .. tostring(p225.state.revision) .. ":" .. tostring(v352.token.startOffset) .. ":" .. tostring(v352.token.endOffset)
            }
        end

        return {
            type = "diagnostic",
            diagnostic = v335,
            anchor = Vector2.new(v311.AbsolutePosition.X - v312.AbsolutePosition.X + n4 - v311.CanvasPosition.X, v311.AbsolutePosition.Y - v312.AbsolutePosition.Y + v320 * p225:getLineHeight() - v311.CanvasPosition.Y),
            key = "diagnostic:" .. tostring(p225.props.scriptId) .. ":" .. tostring(p225.state.revision) .. ":" .. tostring(v320) .. ":" .. v335.code .. ":" .. tostring(v335.startLine) .. ":" .. tostring(v335.startColumn) .. ":" .. tostring(v335.endLine) .. ":" .. tostring(v335.endColumn)
        }
    end
end

do
    function v40.scheduleEditorHover(p228, p229) -- line: 2791
        -- upvalues: getScriptHoverContext (copy), getScriptLintTypeAnalysisContext (copy)
        if p228.state.hoverContext ~= false then
            local v365 = p228.hoverTooltipRef:getValue()

            if v365 ~= nil and v365.Visible then
                local AbsolutePosition, AbsoluteSize = v365.AbsolutePosition, v365.AbsoluteSize

                if p229.X >= AbsolutePosition.X and p229.X <= AbsolutePosition.X + AbsoluteSize.X and p229.Y >= AbsolutePosition.Y and p229.Y <= AbsolutePosition.Y + AbsoluteSize.Y then
                    return nil
                end
            end
        end

        local v366 = p228:getEditorHoverTarget(p229)

        if v366 == nil then
            p228:clearEditorHover()

            return nil
        end

        if p228.hoverTargetKey == v366.key then
            return nil
        end

        p228.hoverGeneration += 1

        local hoverGeneration = p228.hoverGeneration

        p228.hoverTargetKey = v366.key

        if p228.state.hoverContext ~= false then
            p228:setState({
                hoverContext = false
            })
        end

        task.delay(0.35, function() -- line: 2811
            -- upvalues: p228 (copy), v366 (copy), hoverGeneration (copy), getScriptHoverContext (copy), getScriptLintTypeAnalysisContext (copy)
            if not p228.mounted or hoverGeneration ~= p228.hoverGeneration or p228.hoverTargetKey ~= v366.key then
                return nil
            end

            local v367 = p228.lastHoverPosition and p228:getEditorHoverTarget(p228.lastHoverPosition)

            if (if v367 == nil then v367 else v367.key) ~= v366.key then
                p228:clearEditorHover()

                return nil
            end

            local t42

            if v367.type == "diagnostic" then
                t42 = {
                    type = "diagnostic",
                    diagnostic = v367.diagnostic
                }
            else
                local preparedAnalysis = p228.preparedAnalysis
                local v368 = if preparedAnalysis ~= nil and p228:isAnalysisCurrent(preparedAnalysis) then getScriptLintTypeAnalysisContext(preparedAnalysis.lintContext) else nil
                local v369 = getScriptHoverContext(p228.state.text, v367.token.startOffset, p228.state.highlightCache.tokens, p228.props.autocompleteWorkspace, v368)

                if v369 ~= nil then
                    t42 = {
                        type = "symbol",
                        symbol = v369
                    }
                end
            end

            if t42 == nil then
                p228:clearEditorHover()

                return nil
            end

            p228:setState({
                hoverContext = t42,
                hoverAnchor = v367.anchor
            })
        end)
    end
end

do
    function v40.scheduleEditorFocusUpdate(p230) -- line: 2851
        if p230.editorFocusUpdateScheduled then
            return nil
        end

        p230.editorFocusUpdateScheduled = true
        task.defer(function() -- line: 2856
            -- upvalues: p230 (copy)
            p230.editorFocusUpdateScheduled = false

            if not p230.mounted then
                return nil
            end

            local v370 = p230.props.textBoxRef:getValue()

            if v370 ~= nil then
                v370 = v370:IsFocused()
            end

            if v370 == nil then
                v370 = false
            end

            if v370 ~= p230.state.editorFocused then
                p230:setState({
                    editorFocused = v370
                })
            end
        end)
    end
end

do
    function v40.setCaretVisible(p231, p232) -- line: 2878
        if p232 == p231.caretVisible then
            return nil
        end

        p231.caretVisible = p232
        p231.setCaretTransparency(p232 and 0 or 1)
    end
end

do
    function v40.resetCaretBlink(p233) -- line: 2885
        p233.caretBlinkElapsed = 0
        p233:setCaretVisible(true)
    end
end

do
    function v40.updateCaretBlink(p234, p235) -- line: 2889
        local v371 = p234.props.textBoxRef:getValue()

        if v371 ~= nil then
            v371 = v371:IsFocused()
        end

        if v371 == nil then
            v371 = false
        end

        if v371 ~= p234.state.editorFocused then
            p234:setState({
                editorFocused = v371
            })
            p234:resetCaretBlink()

            return nil
        end

        if not p234.state.editorFocused or p234.state.cursorOffset ~= p234.state.selectionStartOffset then
            p234:resetCaretBlink()

            return nil
        end

        p234.caretBlinkElapsed += p235

        if p234.caretBlinkElapsed < 0.5 then
            return nil
        end

        p234.caretBlinkElapsed %= 0.5
        p234:setCaretVisible(not p234.caretVisible)
    end
end

do
    function v40.handleHistoryShortcut(p236, p237) -- line: 2918
        -- upvalues: UserInputService (copy), v14 (copy)
        local KeyCode = p237.KeyCode

        if KeyCode ~= Enum.KeyCode.Z and KeyCode ~= Enum.KeyCode.Y then
            return false
        end

        local v372 = v14()
        local v373 = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)

        if not v372 then
            return false
        end

        local v374 = p237.KeyCode == Enum.KeyCode.Z and not v373

        if p237.KeyCode == Enum.KeyCode.Y then
            v373 = true
        elseif p237.KeyCode ~= Enum.KeyCode.Z then
            v373 = false
        end

        if v374 or v373 then
            if p236:canMutateDocument() and p236.activeHistoryShortcutKeys[p237.KeyCode] == nil then
                p236:executeKeyboardHistoryShortcut(p237.KeyCode)
            end

            return true
        end

        return false
    end
end

do
    function v40.executeKeyboardHistoryShortcut(p238, p239) -- line: 2945
        -- upvalues: UserInputService (copy)
        p238.activeHistoryShortcutKeys[p239] = true

        local t43 = {
            keyCode = p239,
            redo = p239 == Enum.KeyCode.Y or p239 == Enum.KeyCode.Z and (UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)),
            scriptId = p238.props.scriptId,
            entry = {
                text = p238.state.text,
                cursorOffset = p238.state.cursorOffset,
                selectionStartOffset = p238.state.selectionStartOffset
            }
        }

        p238.keyboardHistoryRestore = t43

        if t43.redo then
            p238:redo("keyboard")
        else
            p238:undo("keyboard")
        end

        task.spawn(function() -- line: 2965
            -- upvalues: p238 (copy), t43 (copy)
            return p238:repeatKeyboardHistoryShortcut(t43)
        end)
    end
end

do
    function v40.repeatKeyboardHistoryShortcut(p240, p241) -- line: 2969
        -- upvalues: RunService (copy), UserInputService (copy), v14 (copy)
        local v376 = os.clock() + 0.35

        while p240.mounted do
            local v377, v378

            if p240.keyboardHistoryRestore == p241 and p240.props.scriptId == p241.scriptId and UserInputService:IsKeyDown(p241.keyCode) then
                RunService.Heartbeat:Wait()

                if v14() then
                    if os.clock() < v376 then
                        v377 = v376
                    else
                        if p241.redo then
                            p240:redo("keyboard")
                        else
                            p240:undo("keyboard")
                        end

                        v377 = os.clock() + 0.06
                    end

                    v378 = false
                else
                    v378 = true
                end
            else
                v378 = true
            end

            if v378 then
                break
            end

            v376 = v377
        end

        if p240.keyboardHistoryRestore == p241 then
            p240:finishKeyboardHistoryShortcut(p241)
        end
    end
end

do
    function v40.finishKeyboardHistoryShortcut(p242, p243) -- line: 2990
        p242.activeHistoryShortcutKeys[p243.keyCode] = nil
        task.defer(function() -- line: 2994
            -- upvalues: p242 (copy), p243 (copy)
            if not p242.mounted or p242.keyboardHistoryRestore ~= p243 then
                return nil
            end

            p242.keyboardHistoryRestore = nil

            if p242.props.scriptId ~= p243.scriptId or p242.state.text ~= p243.entry.text or p242.state.cursorOffset ~= p243.entry.cursorOffset or p242.state.selectionStartOffset ~= p243.entry.selectionStartOffset then
                return nil
            end

            p242:loadTextBox(p243.entry.text, p243.entry.cursorOffset, p243.entry.selectionStartOffset, p242:getNativeWindowHint(p243.entry.text))
            p242:scheduleSelectionRestore(p243.entry)
        end)
    end
end

do
    function v40.getPressedHistoryShortcutKey(_) -- line: 3006
        -- upvalues: UserInputService (copy), v14 (copy)
        if v14() then
            if UserInputService:IsKeyDown(Enum.KeyCode.Z) then
                return Enum.KeyCode.Z
            end

            if UserInputService:IsKeyDown(Enum.KeyCode.Y) then
                return Enum.KeyCode.Y
            end
        end

        return nil
    end
end

do
    function v40.handleRunShortcut(p245, p246) -- line: 3018
        if p246.KeyCode ~= Enum.KeyCode.F5 then
            return false
        end

        if not p245.runShortcutActive then
            p245.runShortcutActive = true
            p245:toggleRunning()
        end

        return true
    end
end

do
    function v40.handleTabShortcut(p247, p248) -- line: 3031
        -- upvalues: UserInputService (copy)
        if p247.tabShortcutActive then
            return nil
        end

        p247.tabShortcutActive = true

        local v379 = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)

        if v379 or not p247:handleCompletionKey(p248, Enum.KeyCode.Tab) then
            p247:applyIndent(v379)
        end
    end
end

do
    function v40.isControlArrowDown(_) -- line: 3042
        -- upvalues: UserInputService (copy), v14 (copy)
        return v14() and (UserInputService:IsKeyDown(Enum.KeyCode.Left) or UserInputService:IsKeyDown(Enum.KeyCode.Right) or UserInputService:IsKeyDown(Enum.KeyCode.Up) or UserInputService:IsKeyDown(Enum.KeyCode.Down))
    end
end

do
    function v40.rememberStableNavigationSelection(p250, p251) -- line: 3045
        local v380 = p250:readNativeSelection(p251)

        if v380 == nil then
            return nil
        end

        if p250.nativeWindow.windowed then
            p250.stableNavigationSource = p250.nativeWindow.docText
        else
            p250.stableNavigationSource = p251.Text
        end

        p250.stableNavigationSelection = v380
    end
end

do
    function v40.refocusEditor(p252, p253) -- line: 3053
        -- upvalues: DeviceUtil (copy)
        if not p253 or DeviceUtil.isMobileControls() then
            return nil
        end

        p252.refocusRevealSuppressedUntil = os.clock() + 0.25
        p253:CaptureFocus()
        p252:syncNativeSelection(p253, p252.state.cursorOffset, p252.state.selectionStartOffset)
    end
end

do
    function v40.getNativeDocument(p254, p255) -- line: 3066
        -- upvalues: ScriptDocument (copy)
        local v381 = if p254.nativeWindow.windowed then p254.nativeWindow.docText else p255.Text

        if p254.document.source == v381 then
            return p254.document
        end

        return (ScriptDocument.new(v381))
    end
end

do
    function v40.moveByWord(p256, p257, p258) -- line: 3070
        -- upvalues: UserInputService (copy), getScriptWordNavigationOffset (copy)
        local v382 = p256:readNativeSelection(p257)

        if v382 == nil then
            return nil
        end

        local v383 = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)
        local v386 = getScriptWordNavigationOffset(p256:getNativeDocument(p257), v382.cursorOffset, if p258 == Enum.KeyCode.Left then "left" else "right")

        p256:syncNativeSelection(p257, v386, if v383 then v382.selectionStartOffset else v386)
        p256:updateSelectionState(p257)
    end
end

do
    function v40.scrollEditorByLine(p259, p260) -- line: 3080
        local v387 = p259.scrollingFrameRef:getValue()

        if not v387 then
            return nil
        end

        local v388 = if p260 == Enum.KeyCode.Up then -1 else 1
        local Y = v387.CanvasPosition.Y
        local v390 = math.max(0, v387.AbsoluteCanvasSize.Y - v387.AbsoluteSize.Y)
        local v392 = math.clamp(Y + v388 * p259:getLineHeight(), 0, v390)

        v387.CanvasPosition = Vector2.new(v387.CanvasPosition.X, v392)
    end
end

do
    function v40.selectByLine(p261, p262, p263, p264) -- line: 3091
        local v393 = p261:readNativeSelection(p262)

        if v393 == nil then
            return nil
        end

        local v394 = p261:getNativeDocument(p262)

        p261:syncNativeSelection(p262, v394:positionToOffset(math.clamp(v394:offsetToPosition(v393.cursorOffset).line + (if p263 == Enum.KeyCode.Up then -1 else 1), 1, v394:getLineCount()), p264), v393.selectionStartOffset)
        p261:updateSelectionState(p262)
    end
end

do
    function v40.handlesDocumentCaretKey(p265, p266, p267) -- line: 3103
        -- upvalues: v14 (copy), t11 (copy)
        if table.find(t11, p267) == nil or v14() or #p266.Text <= 16383 then
            return false
        end

        if p267 ~= Enum.KeyCode.Up and p267 ~= Enum.KeyCode.Down then
            return true
        end

        local v396 = p265:getActiveCompletion()

        if v396 == nil then
            return true
        end

        return #v396.items == 0
    end
end

do
    function v40.reportKey(p268, p269) -- line: 3119
        p268.reportedKeys[p269] = true
        p268.unreportedCaretKeySince = nil
    end
end

do
    function v40.pruneReportedKeys(p270) -- line: 3125
        -- upvalues: UserInputService (copy)
        for v397 in p270.reportedKeys do
            if not UserInputService:IsKeyDown(v397) then
                p270.reportedKeys[v397] = nil
            end
        end
    end
end

do
    function v40.isUnreportedCaretKeyDown(p271, p272) -- line: 3132
        -- upvalues: UserInputService (copy), t11 (copy)
        p271:pruneReportedKeys()

        local v398 = false

        for v399, v400 in t11 do
            local _ = v399 - 1

            if UserInputService:IsKeyDown(v400) and p271.reportedKeys[v400] == nil and p271:handlesDocumentCaretKey(p272, v400) then
                v398 = true
                break
            end
        end

        if v398 then
            local elapsed = os.clock()

            if p271.unreportedCaretKeySince == nil then
                p271.unreportedCaretKeySince = elapsed
            end

            return elapsed - p271.unreportedCaretKeySince < 0.25
        end

        p271.unreportedCaretKeySince = nil

        return false
    end
end

do
    function v40.hasUnreportedKeyDown(p273, p274) -- line: 3166
        -- upvalues: UserInputService (copy), t8 (copy)
        p273:pruneReportedKeys()

        for v401, v402 in (UserInputService:GetKeysPressed()) do
            local _ = v401 - 1
            local v403 = v402.KeyCode ~= p274

            v403 = v403 and t8[v402.KeyCode] == nil and p273.reportedKeys[v402.KeyCode] == nil

            if v403 then
                return true
            end
        end

        return false
    end
end

do
    function v40.getHeldCaretKeySelection(p275, p276) -- line: 3193
        -- upvalues: UserInputService (copy)
        local heldCaretKey = p275.heldCaretKey

        if heldCaretKey ~= nil then
            if not heldCaretKey.settled or UserInputService:IsKeyDown(heldCaretKey.keyCode) then
                if p275:hasUnreportedKeyDown(heldCaretKey.keyCode) then
                    p275.heldCaretKey = nil

                    local navigationKeySession = p275.navigationKeySession

                    if navigationKeySession ~= nil then
                        navigationKeySession = navigationKeySession.input
                    end

                    if navigationKeySession == heldCaretKey.input then
                        p275.navigationKeySession = nil
                    end

                    return nil
                end

                local docText = p275.nativeWindow.docText

                if not p276:IsFocused() or p276.Text ~= p275.textBoxText or p275.state.text ~= docText then
                    return nil
                end

                local v404 = {
                    cursorOffset = p275.state.cursorOffset,
                    selectionStartOffset = p275.state.selectionStartOffset
                }
                local navigationKeySession = p275.navigationKeySession

                if (if navigationKeySession == nil then navigationKeySession else navigationKeySession.input) == heldCaretKey.input then
                    if navigationKeySession.expectedSelection == nil or navigationKeySession.documentText ~= docText then
                        navigationKeySession.expectedSelection = v404
                        navigationKeySession.documentText = docText

                        local v405 = p275.scrollingFrameRef:getValue()

                        navigationKeySession.expectedCanvasPosition = if v405 ~= nil then v405.CanvasPosition else v405
                    end

                    v404 = navigationKeySession.expectedSelection
                end

                local v406 = p275:readNativeSelection(p276)

                if (if v406 == nil then v406 else v406.cursorOffset) ~= v404.cursorOffset or v406.selectionStartOffset ~= v404.selectionStartOffset then
                    p275:syncNativeSelection(p276, v404.cursorOffset, v404.selectionStartOffset)
                end

                return v404
            end

            p275.heldCaretKey = nil
        end

        return nil
    end
end

do
    function v40.moveDocumentCaret(p277, p278) -- line: 3253
        -- upvalues: UserInputService (copy), getOffsetLinesAway (copy), getVisualColumn (copy), isNativeSelectionStandIn (copy), t9 (copy)
        local textBox = p278.textBox
        local v407 = p278.expectedSelection or p277:readNativeSelection(textBox)

        if v407 == nil then
            return nil
        end

        local cursorOffset, selectionStartOffset = v407.cursorOffset, v407.selectionStartOffset
        local v408 = p277:getNativeDocument(textBox)
        local keyCode = p278.keyCode
        local v409 = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)
        local v410 = table.find(t9, keyCode) ~= nil
        local v411

        if not v409 and p277.nativeWindow.windowed and isNativeSelectionStandIn(cursorOffset, selectionStartOffset) then
            v411 = if v410 then math.min(cursorOffset, selectionStartOffset) else math.max(cursorOffset, selectionStartOffset)

            local v412 = v408:getLineStartOffset(v408:offsetToPosition(v411).line)

            p278.preferredVisualColumn = getVisualColumn(v408.source, v412, v411)
        elseif keyCode == Enum.KeyCode.Home or keyCode == Enum.KeyCode.End then
            local line = v408:offsetToPosition(cursorOffset).line

            v411 = if keyCode == Enum.KeyCode.Home then v408:getLineStartOffset(line) else v408:getLineEndOffset(line)
        else
            local v413 = if v410 then -1 else 1
            local v414 = p277.scrollingFrameRef:getValue()
            local v415 = v413

            if keyCode == Enum.KeyCode.PageUp or keyCode == Enum.KeyCode.PageDown then
                local v416 = p277:getLineHeight()

                v415 = v413 * math.max(1, (math.floor((if v414 then v414.AbsoluteSize.Y - v414.ScrollBarThickness else 0) / v416)))

                if v414 then
                    local v420 = math.max(0, v414.AbsoluteCanvasSize.Y - v414.AbsoluteSize.Y)

                    v414.CanvasPosition = Vector2.new(v414.CanvasPosition.X, (math.clamp(v414.CanvasPosition.Y + v415 * v416, 0, v420)))
                end
            end

            v411 = getOffsetLinesAway(v408.source, v408.lineStarts, cursorOffset, v415, p278.preferredVisualColumn)
        end

        if not v409 then
            selectionStartOffset = v411
        end

        p278.expectedSelection = {
            cursorOffset = v411,
            selectionStartOffset = selectionStartOffset
        }
        p278.documentText = p277.nativeWindow.docText
        p277.completionSnapshot = nil
        p277:syncNativeSelection(textBox, v411, selectionStartOffset)
        p277:updateSelectionState(textBox)
    end
end

do
    function v40.applyNavigationKey(p279, p280) -- line: 3302
        -- upvalues: UserInputService (copy)
        local keyCode = p280.keyCode

        if p280.documentCaret then
            p279:moveDocumentCaret(p280)
        elseif keyCode == Enum.KeyCode.Left or keyCode == Enum.KeyCode.Right then
            p279:moveByWord(p280.textBox, keyCode)
        elseif UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift) then
            p279:selectByLine(p280.textBox, keyCode, p280.preferredColumn)
        else
            p279:scrollEditorByLine(keyCode)
        end
    end
end

do
    function v40.captureNavigationState(p281, p282) -- line: 3314
        p282.expectedSelection = p281:readNativeSelection(p282.textBox)
        p282.documentText = p281.nativeWindow.docText

        local v422 = p281.scrollingFrameRef:getValue()

        p282.expectedCanvasPosition = if v422 ~= nil then v422.CanvasPosition else v422
        p281:rememberStableNavigationSelection(p282.textBox)
    end
end

do
    function v40.restoreNavigationState(p283, p284) -- line: 3324
        local textBox = p284.textBox

        if p284.documentCaret then
            local heldCaretKey = p283.heldCaretKey

            if heldCaretKey ~= nil then
                heldCaretKey = heldCaretKey.input
            end

            if heldCaretKey ~= p284.input or p283:getHeldCaretKeySelection(textBox) == nil then
                return nil
            end
        else
            local expectedSelection = p284.expectedSelection
            local v423 = p283:readNativeSelection(textBox)
            local v424 = expectedSelection ~= nil

            v424 = v424 and ((if v423 == nil then v423 else v423.cursorOffset) ~= expectedSelection.cursorOffset or v423.selectionStartOffset ~= expectedSelection.selectionStartOffset)

            if v424 then
                p283:syncNativeSelection(textBox, expectedSelection.cursorOffset, expectedSelection.selectionStartOffset)
            end
        end

        local v425 = p283.scrollingFrameRef:getValue()

        if v425 and p284.expectedCanvasPosition and v425.CanvasPosition ~= p284.expectedCanvasPosition then
            v425.CanvasPosition = p284.expectedCanvasPosition
        end
    end
end

do
    function v40.repeatNavigationKey(p285, p286) -- line: 3362
        -- upvalues: RunService (copy), UserInputService (copy), v14 (copy)
        local v426 = os.clock() + 0.35

        while true do
            local v427 = false
            local v428 = false
            local v429 = false
            local v430 = false
            local v431 = false
            local v432 = false

            if p285.mounted then
                v427 = true
            end

            if v427 then
                if p285.navigationKeySession == p286 then
                    v428 = true
                else
                    v432 = false
                end
            end

            v427 = false

            if v428 then
                if UserInputService:IsKeyDown(p286.keyCode) then
                    v427 = true
                else
                    v432 = false
                end
            end

            v428 = false

            if v427 then
                RunService.Heartbeat:Wait()

                if p286.documentCaret then
                    v428 = true
                else
                    v429 = true
                end
            end

            v427 = false

            if v428 then
                if p285.mounted then
                    v427 = true
                else
                    v432 = false
                end
            end

            v428 = false

            if v427 then
                if p285.navigationKeySession == p286 then
                    v428 = true
                else
                    v432 = false
                end
            end

            v427 = false

            if v428 then
                if UserInputService:IsKeyDown(p286.keyCode) then
                    v429 = true
                else
                    v432 = false
                end
            end

            v428 = false

            if v429 then
                if p286.fallback then
                    v428 = true
                else
                    v427 = true
                end
            end

            v429 = false

            if v428 then
                v427 = true
                p285:restoreNavigationState(p286)
            end

            v428 = false

            local v433

            if v427 then
                local documentCaret = p286.documentCaret

                if documentCaret then
                    v428 = true
                else
                    v433 = documentCaret
                    v429 = true
                end
            end

            v427 = false

            if v428 then
                if p285.navigationKeySession == p286 then
                    v430 = true
                else
                    v427 = true
                end
            end

            v428 = false

            local v434

            if v427 then
                v434 = true
                v428 = true
            end

            v427 = false

            if v430 then
                v434 = false
                v428 = true
            end

            v430 = false

            local v435

            if v428 then
                if v434 then
                    v435 = v434
                    v427 = true
                else
                    v430 = true
                end
            end

            v428 = false

            local heldCaretKey, v436

            if v430 then
                heldCaretKey = p285.heldCaretKey

                if heldCaretKey ~= nil then
                    v428 = true
                else
                    v436 = heldCaretKey
                    v431 = true
                end
            end

            v430 = false

            if v428 then
                v436 = heldCaretKey.input
                v431 = true
            end

            v428 = false

            if v431 then
                if v436 == p286.input then
                    v430 = true
                else
                    v428 = true
                end
            end

            if v428 then
                v435 = true
                v427 = true
            end

            if v430 then
                v435 = false
                v427 = true
            end

            if v427 then
                v433 = v435
                v429 = true
            end

            if v429 then
                v432 = not v433
            end

            if v432 then
                if p286.documentCaret or v14() then
                    if p286.textBox.Parent and p286.textBox:IsFocused() and not (os.clock() < v426) then
                        p285:applyNavigationKey(p286)
                        p285:captureNavigationState(p286)
                        v426 = os.clock() + 0.06
                    end

                    continue
                end

                if p285.navigationKeySession == p286 then
                    p285.navigationKeySession = nil
                end

                break
            end

            if p285.navigationKeySession == p286 then
                p285.navigationKeySession = nil
            end

            return
        end

        return nil
    end
end

do
    function v40.startNavigationKey(p287, p288, p289, p290, p291, p292, p293, p294) -- line: 3405
        -- upvalues: RunService (copy), getVisualColumn (copy)
        local v437 = p291 ~= nil and p291
        local v438

        if p293 ~= nil then
            v438 = p293
        else
            local v439 = p287.scrollingFrameRef:getValue()

            if v439 ~= nil then
                v439 = v439.CanvasPosition
            end

            v438 = v439
        end

        local v440 = p294 ~= nil and p294
        local navigationKeySession = p287.navigationKeySession

        if navigationKeySession ~= nil then
            navigationKeySession = navigationKeySession.input
        end

        if navigationKeySession == p290 then
            return nil
        end

        if v437 then
            if p292 ~= nil then
                p287:syncNativeSelection(p288, p292.cursorOffset, p292.selectionStartOffset)
            end

            local v441 = p287.scrollingFrameRef:getValue()

            if v441 and v438 then
                v441.CanvasPosition = v438
            end
        end

        local v442 = p287:readNativeSelection(p288)
        local v443 = if v442 == nil then v442 else v442.cursorOffset

        if v443 == nil then
            v443 = p287.nativeWindow.start
        end

        local column = p287.document:offsetToPosition(v443).column
        local t44 = {
            keyCode = p289,
            textBox = p288,
            input = p290,
            fallback = v437,
            documentCaret = v440,
            preferredColumn = column,
            preferredVisualColumn = getVisualColumn(p287.document.source, v443 - column + 1, v443),
            expectedSelection = v442,
            documentText = p287.nativeWindow.docText
        }
        local v444 = p287.scrollingFrameRef:getValue()

        t44.expectedCanvasPosition = if v444 ~= nil then v444.CanvasPosition else v444
        p287.navigationKeySession = t44
        p287:applyNavigationKey(t44)
        p287:captureNavigationState(t44)

        if v437 then
            task.spawn(function() -- line: 3468
                -- upvalues: p287 (copy), p288 (copy), p290 (copy), t44 (copy), RunService (copy)
                RunService.RenderStepped:Wait()

                if p287.mounted and p288.Parent and p288:IsFocused() then
                    p287:restoreNavigationState(t44)
                end

                local heldCaretKey = p287.heldCaretKey

                if heldCaretKey ~= nil then
                    heldCaretKey = heldCaretKey.input
                end

                if heldCaretKey == p290 then
                    p287.heldCaretKey.settled = true
                end
            end)
        end

        task.spawn(function() -- line: 3483
            -- upvalues: p287 (copy), t44 (copy)
            return p287:repeatNavigationKey(t44)
        end)
    end
end

do
    function v40.scheduleNavigationFallback(p295, p296, p297) -- line: 3487
        -- upvalues: v14 (copy)
        local KeyCode = p297.KeyCode
        local v445 = KeyCode == Enum.KeyCode.Left or KeyCode == Enum.KeyCode.Right or KeyCode == Enum.KeyCode.Up or KeyCode == Enum.KeyCode.Down
        local v446 = p295:handlesDocumentCaretKey(p296, KeyCode)

        if not (v446 or v445 and v14()) then
            return false
        end

        if v446 then
            p295:reportKey(KeyCode)

            local heldCaretKey = p295.heldCaretKey

            if heldCaretKey ~= nil then
                heldCaretKey = heldCaretKey.input
            end

            if heldCaretKey ~= p297 then
                p295.heldCaretKey = {
                    settled = false,
                    input = p297,
                    keyCode = KeyCode
                }
            end
        end

        local stableNavigationSelection = if p295:mirrorsDocument(p296, p295.stableNavigationSource) then p295.stableNavigationSelection else nil
        local v447 = if not (v446 and p295:mirrorsDocument(p296, p295.state.text)) then stableNavigationSelection or p295:readNativeSelection(p296) else {
            cursorOffset = p295.state.cursorOffset,
            selectionStartOffset = p295.state.selectionStartOffset
        }
        local v448 = p295.scrollingFrameRef:getValue()

        if v448 ~= nil then
            v448 = v448.CanvasPosition
        end

        task.defer(function() -- line: 3521
            -- upvalues: p295 (copy), p296 (copy), p297 (copy), KeyCode (copy), v446 (copy), v448 (ref), v447 (copy)
            local navigationKeySession = p295.navigationKeySession

            if navigationKeySession ~= nil then
                navigationKeySession = navigationKeySession.input
            end

            if navigationKeySession == p297 then
                return nil
            end

            local v449 = not p295.mounted
            local v450

            if v449 then
                v450 = v449
            else
                local v451 = p295.claimedNavigationInputs[p297] ~= nil

                if v451 then
                    v450 = v451
                else
                    local v452 = not p296.Parent or not p296:IsFocused()

                    if v452 then
                        v450 = v452
                    else
                        local v453 = v446

                        if v446 then
                            local heldCaretKey = p295.heldCaretKey

                            if heldCaretKey ~= nil then
                                heldCaretKey = heldCaretKey.input
                            end

                            v453 = heldCaretKey ~= p297
                        end

                        v450 = v453
                    end
                end
            end

            if v450 then
                local heldCaretKey = p295.heldCaretKey

                if heldCaretKey ~= nil then
                    heldCaretKey = heldCaretKey.input
                end

                if heldCaretKey == p297 then
                    p295.heldCaretKey = nil
                end

                return nil
            end

            p295:startNavigationKey(p296, KeyCode, p297, true, v447, v448, v446)
        end)

        return true
    end
end

do
    function v40.handleWindowedKey(p298, p299, p300) -- line: 3563
        -- upvalues: UserInputService (copy), v14 (copy)
        if not p298.nativeWindow.windowed then
            return false
        end

        local v454 = v14()
        local v455 = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)
        local state = p298.state
        local text, cursorOffset, selectionStartOffset = state.text, state.cursorOffset, state.selectionStartOffset

        local function v456() -- line: 3573
            -- upvalues: p300 (copy), UserInputService (copy)
            return UserInputService:IsKeyDown(p300)
        end

        if p298:hasStandInSelection() then
            local defer

            if v454 and (p300 == Enum.KeyCode.C or p300 == Enum.KeyCode.Insert or p300 == Enum.KeyCode.X) then
                defer = task.defer
                defer(function() -- line: 3579
                    -- upvalues: p298 (copy)
                    if p298.mounted then
                        p298:showNativeClipboardLimitPrompt()
                    end
                end)

                return true
            end

            local v457 = if v455 then p300 == Enum.KeyCode.Delete else nil

            if v455 and v457 then
                defer = task.defer
                defer(function() -- line: 3579
                    -- upvalues: p298 (copy)
                    if p298.mounted then
                        p298:showNativeClipboardLimitPrompt()
                    end
                end)

                return true
            end

            if p300 == Enum.KeyCode.Backspace or p300 == Enum.KeyCode.Delete then
                p298:scheduleStandInDeletion(p299)

                return true
            end

            if not (v454 or v455 or p300 ~= Enum.KeyCode.Left and p300 ~= Enum.KeyCode.Right) then
                local v458 = if p300 == Enum.KeyCode.Left then math.min(cursorOffset, selectionStartOffset) else math.max(cursorOffset, selectionStartOffset)
                local elapsed = os.clock()

                p298:overrideNativeSelection(p299, function() -- line: 3595
                    -- upvalues: p300 (copy), elapsed (copy), UserInputService (copy)
                    return UserInputService:IsKeyDown(p300) and os.clock() - elapsed < 0.35
                end, v458, v458)

                return true
            end

            if not (v454 or v455 or p300 ~= Enum.KeyCode.Up and p300 ~= Enum.KeyCode.Down and p300 ~= Enum.KeyCode.Home and p300 ~= Enum.KeyCode.End) then
                p298:scheduleStandInCollapse(p299)
            end
        end

        if v454 and p300 == Enum.KeyCode.A then
            p298:overrideNativeSelection(p299, v456, #text, 0)

            return true
        end

        if not v454 or p300 ~= Enum.KeyCode.Home and p300 ~= Enum.KeyCode.End then
            return false
        end

        local v459 = if p300 == Enum.KeyCode.End then #text else 0

        if not v455 then
            selectionStartOffset = v459
        end

        p298:overrideNativeSelection(p299, v456, v459, selectionStartOffset)

        return true
    end
end

do
    function v40.overrideNativeSelection(p301, p302, p303, p304, p305) -- line: 3617
        p301:endHistoryTransaction()

        local t45 = {
            text = p301.state.text,
            cursorOffset = p304,
            selectionStartOffset = p305,
            isHeld = p303
        }

        p301.nativeSelectionOverride = t45
        task.defer(function() -- line: 3626
            -- upvalues: p301 (copy), p302 (copy), p304 (copy), p305 (copy), t45 (copy)
            local nativeSelectionOverride = p301.nativeSelectionOverride

            if not p301.mounted
                or nativeSelectionOverride ~= nil and nativeSelectionOverride ~= t45
                or p301.activeTextBox ~= p302
                or not p302.Parent
                or p301.state.text ~= t45.text
                or p302.Text ~= p301.textBoxText then
                return nil
            end

            p301:syncNativeSelection(p302, p304, p305)
            p301:updateSelectionState(p302)
        end)

        return t45
    end
end

do
    function v40.getNativeSelectionOverride(p306, p307) -- line: 3637
        local nativeSelectionOverride = p306.nativeSelectionOverride

        if nativeSelectionOverride ~= nil and p307.Text == p306.textBoxText then
            if nativeSelectionOverride.isHeld() and nativeSelectionOverride.text == p306.state.text and p306.nativeWindow.windowed then
                local applied = p306.nativeWindow.applied

                if (if applied == nil then applied else applied.cursorOffset) ~= nativeSelectionOverride.cursorOffset or applied.selectionStartOffset ~= nativeSelectionOverride.selectionStartOffset or not p306:isNativeSelectionApplied(p307) then
                    p306:syncNativeSelection(p307, nativeSelectionOverride.cursorOffset, nativeSelectionOverride.selectionStartOffset)
                end

                return nativeSelectionOverride
            end

            p306.nativeSelectionOverride = nil
        end

        return nil
    end
end

do
    function v40.scheduleStandInDeletion(p308, p309) -- line: 3660
        -- upvalues: RunService (copy)
        local state = p308.state
        local text, cursorOffset, selectionStartOffset = state.text, state.cursorOffset, state.selectionStartOffset

        task.spawn(function() -- line: 3665
            -- upvalues: p308 (copy), p309 (copy), text (copy), cursorOffset (copy), selectionStartOffset (copy), RunService (copy)
            RunService.Heartbeat:Wait()

            if p308.mounted and p308.activeTextBox == p309 and p308.state.text == text and p308.state.cursorOffset == cursorOffset and p308.state.selectionStartOffset == selectionStartOffset and p309.Text == p308.textBoxText then
                p308:deleteSelection()
            end
        end)
    end
end

do
    function v40.scheduleStandInCollapse(p310, p311) -- line: 3672
        -- upvalues: RunService (copy)
        local state = p310.state
        local text, cursorOffset, selectionStartOffset = state.text, state.cursorOffset, state.selectionStartOffset

        task.spawn(function() -- line: 3677
            -- upvalues: p310 (copy), p311 (copy), text (copy), cursorOffset (copy), selectionStartOffset (copy), RunService (copy)
            RunService.Heartbeat:Wait()

            local applied = p310.nativeWindow.applied
            local mounted = p310.mounted and p310.activeTextBox == p311 and p310.state.text == text and p310.state.cursorOffset == cursorOffset and p310.state.selectionStartOffset == selectionStartOffset
            local v460

            if mounted then
                local v461 = (if applied == nil then applied else applied.cursorOffset) == cursorOffset

                v460 = v461 and applied.selectionStartOffset == selectionStartOffset and p310:isNativeSelectionApplied(p311)
            else
                v460 = mounted
            end

            if v460 then
                p310:syncNativeSelection(p311, cursorOffset)
                p310:updateSelectionState(p311)
            end
        end)
    end
end

do
    function v40.registerPopupDismissal(p312) -- line: 3697
        -- upvalues: UserInputService (copy)
        p312.maid:GiveTask(UserInputService.InputBegan:Connect(function(p313) -- line: 3698
            -- upvalues: p312 (copy), UserInputService (copy)
            if not (p312.state.fontSizeMenuOpen and (p313.UserInputType == Enum.UserInputType.MouseButton1 or p313.UserInputType == Enum.UserInputType.MouseButton2 or p313.UserInputType == Enum.UserInputType.Touch)) then
                return nil
            end

            local v462 = if p313.UserInputType == Enum.UserInputType.Touch then Vector2.new(p313.Position.X, p313.Position.Y) else UserInputService:GetMouseLocation()
            local v463 = p312.fontSizeButtonRef:getValue()
            local v464

            if v463 == nil or not v463.Visible then
                v464 = false
            else
                local AbsolutePosition, AbsoluteSize = v463.AbsolutePosition, v463.AbsoluteSize

                v464 = v462.X >= AbsolutePosition.X and v462.X <= AbsolutePosition.X + AbsoluteSize.X and v462.Y >= AbsolutePosition.Y and v462.Y <= AbsolutePosition.Y + AbsoluteSize.Y
            end

            if not v464 then
                local v465 = p312.fontSizeMenuRef:getValue()
                local v466 = false

                if v465 ~= nil then
                    if v465.Visible then
                        local AbsolutePosition, AbsoluteSize = v465.AbsolutePosition, v465.AbsoluteSize

                        if v462.X >= AbsolutePosition.X and v462.X <= AbsolutePosition.X + AbsoluteSize.X and v462.Y >= AbsolutePosition.Y then
                            v466 = v462.Y <= AbsolutePosition.Y + AbsoluteSize.Y
                        end
                    end
                end

                if not v466 then
                    p312:setState({
                        fontSizeMenuOpen = false
                    })

                    return
                end
            end

            return nil
        end))
    end
end

do
    function v40.registerKeyboardShortcuts(p314) -- line: 3711
        -- upvalues: ContextActionService (copy), UserInputService (copy), SCRIPT_EDITOR_DEFAULT_FONT_SIZE (copy), isScriptEditorContextMenuEscapeClaimed (copy), v14 (copy), t8 (copy), v33 (copy)
        for _, v467 in UserInputService:GetKeysPressed() do
            p314.reportedKeys[v467.KeyCode] = true
        end

        local v468 = "ScriptEditorInput-" .. tostring(p314.props.scriptId)

        ContextActionService:BindActionAtPriority(v468, function(_, p316, p317) -- line: 3719
            -- upvalues: p314 (copy), v14 (copy)
            if p317.KeyCode == Enum.KeyCode.F5 then
                if p316 == Enum.UserInputState.Begin then
                    p314:handleRunShortcut(p317)
                elseif p316 == Enum.UserInputState.End or p316 == Enum.UserInputState.Cancel then
                    p314.runShortcutActive = false
                end
            else
                if p317.KeyCode == Enum.KeyCode.Tab and p316 ~= Enum.UserInputState.Begin then
                    local tabShortcutActive = p314.tabShortcutActive

                    if p316 == Enum.UserInputState.End or p316 == Enum.UserInputState.Cancel then
                        p314.tabShortcutActive = false
                    end

                    if tabShortcutActive then
                        return Enum.ContextActionResult.Sink
                    end

                    return Enum.ContextActionResult.Pass
                end

                if not (p317.KeyCode == Enum.KeyCode.Left or p317.KeyCode == Enum.KeyCode.Right or p317.KeyCode == Enum.KeyCode.Up or p317.KeyCode == Enum.KeyCode.Down) or p316 == Enum.UserInputState.Begin then
                    local KeyCode = p317.KeyCode

                    if (KeyCode == Enum.KeyCode.Z or KeyCode == Enum.KeyCode.Y) and (p316 == Enum.UserInputState.End or p316 == Enum.UserInputState.Cancel) then
                        local activeHistoryShortcutKeys = p314.activeHistoryShortcutKeys
                        local KeyCode = p317.KeyCode
                        local v469 = activeHistoryShortcutKeys[KeyCode] ~= nil

                        activeHistoryShortcutKeys[KeyCode] = nil

                        if v469 then
                            return Enum.ContextActionResult.Sink
                        end

                        return Enum.ContextActionResult.Pass
                    end

                    local v470 = p314.props.textBoxRef:getValue()

                    if not (if v470 == nil then v470 else v470:IsFocused()) then
                        return Enum.ContextActionResult.Pass
                    end

                    local KeyCode2 = p317.KeyCode

                    if KeyCode2 == Enum.KeyCode.Z or KeyCode2 == Enum.KeyCode.Y then
                        if not v14() then
                            return Enum.ContextActionResult.Pass
                        end

                        if p316 == Enum.UserInputState.Begin then
                            p314:handleHistoryShortcut(p317)
                        end
                    elseif KeyCode2 == Enum.KeyCode.Tab then
                        p314:handleTabShortcut(v470)
                    else
                        local v471 = KeyCode2 == Enum.KeyCode.Left

                        if v471 or KeyCode2 == Enum.KeyCode.Right then
                            v471 = true
                        end

                        if v471 or KeyCode2 == Enum.KeyCode.Up then
                            v471 = true
                        end

                        if not v471 and KeyCode2 ~= Enum.KeyCode.Down or not v14() then
                            return Enum.ContextActionResult.Pass
                        end

                        p314.claimedNavigationInputs[p317] = true
                        p314:startNavigationKey(v470, p317.KeyCode, p317)
                    end
                else
                    if p314.claimedNavigationInputs[p317] == nil then
                        return Enum.ContextActionResult.Pass
                    end

                    if p316 == Enum.UserInputState.End or p316 == Enum.UserInputState.Cancel then
                        p314.claimedNavigationInputs[p317] = nil

                        local navigationKeySession = p314.navigationKeySession

                        if navigationKeySession ~= nil then
                            navigationKeySession = navigationKeySession.input
                        end

                        if navigationKeySession == p317 then
                            p314.navigationKeySession = nil
                        end
                    end
                end
            end

            return Enum.ContextActionResult.Sink
        end, false, Enum.ContextActionPriority.High.Value + 100, Enum.KeyCode.F5, Enum.KeyCode.Z, Enum.KeyCode.Y, Enum.KeyCode.Tab, Enum.KeyCode.Left, Enum.KeyCode.Right, Enum.KeyCode.Up, Enum.KeyCode.Down)
        p314.maid:GiveTask(function() -- line: 3822
            -- upvalues: v468 (copy), ContextActionService (copy)
            return ContextActionService:UnbindAction(v468)
        end)
        p314.maid:GiveTask(UserInputService.InputBegan:Connect(function(p318, p319) -- line: 3825
            -- upvalues: p314 (copy), UserInputService (copy), SCRIPT_EDITOR_DEFAULT_FONT_SIZE (copy), isScriptEditorContextMenuEscapeClaimed (copy), v14 (copy), t8 (copy), v33 (copy)
            if p318.UserInputType == Enum.UserInputType.Keyboard or p318.UserInputType == Enum.UserInputType.MouseButton1 or p318.UserInputType == Enum.UserInputType.MouseButton2 then
                p314.touchCaretHold = nil
            end

            if p318.UserInputType == Enum.UserInputType.Keyboard then
                p314:reportKey(p318.KeyCode)

                local heldCaretKey

                if t8[p318.KeyCode] == nil then
                    heldCaretKey = p314.heldCaretKey

                    if heldCaretKey ~= nil then
                        heldCaretKey = heldCaretKey.input
                    end

                    if heldCaretKey ~= p318 then
                        p314.heldCaretKey = nil
                    end

                    local navigationKeySession = p314.navigationKeySession

                    if navigationKeySession ~= nil then
                        navigationKeySession = navigationKeySession.documentCaret
                    end

                    if navigationKeySession and p314.navigationKeySession.input ~= p318 then
                        p314.navigationKeySession = nil
                    end
                end
            end

            if not p314:handleRunShortcut(p318) then
                local v472 = p314.props.textBoxRef:getValue()
                local FocusedTextBox = UserInputService:GetFocusedTextBox()
                local v473 = v472 ~= nil and FocusedTextBox == v472

                if v473 then
                    p314:resetCaretBlink()
                end

                local v474 = v14()

                if v473 and v472 ~= nil then
                    if v33(p318.KeyCode) then
                        p314:endHistoryTransaction()
                    end

                    if p314:scheduleNavigationFallback(v472, p318) or p314:handleHistoryShortcut(p318) or p314:handleWindowedKey(v472, p318.KeyCode) then
                        return nil
                    end

                    local KeyCode = p318.KeyCode

                    if KeyCode == Enum.KeyCode.Up or KeyCode == Enum.KeyCode.Down then
                        if not v474 then
                            p314:handleCompletionKey(v472, p318.KeyCode)
                        end

                        return nil
                    end

                    if KeyCode == Enum.KeyCode.Tab then
                        p314:handleTabShortcut(v472)

                        return nil
                    end
                end

                if p318.KeyCode == Enum.KeyCode.Escape then
                    if not isScriptEditorContextMenuEscapeClaimed() then
                        local collaboration = p314.props.runtime.collaboration

                        if collaboration ~= nil then
                            collaboration = collaboration.stopFollowing()
                        end

                        if not collaboration then
                            local v475 = p314:getActiveCompletion() ~= nil

                            if not v475 then
                                local v476 = p314:getCachedIntelliSense()

                                if v476 ~= nil then
                                    v476 = v476.signature
                                end

                                v475 = v476 ~= nil
                            end

                            if v475 then
                                p314.completionSnapshot = nil
                                p314:setState({
                                    completionDismissedSource = p314.state.text
                                })
                            elseif p314.state.hoverContext == false then
                                if p314.state.fontSizeMenuOpen then
                                    p314:setState({
                                        fontSizeMenuOpen = false
                                    })
                                    p314:refocusEditor(v472)
                                elseif p314.state.goToLineOpen then
                                    p314:setState({
                                        goToLineOpen = false
                                    })
                                    p314:refocusEditor(v472)
                                elseif p314.state.findCollapsed then
                                    if FocusedTextBox == nil or FocusedTextBox == v472 then
                                        p314.props.runtime.closeEditor()
                                    else
                                        p314:refocusEditor(v472)
                                    end
                                else
                                    p314:updateFindState({
                                        collapsed = true
                                    })
                                    p314:refocusEditor(v472)
                                end
                            else
                                p314:setState({
                                    hoverContext = false
                                })
                            end
                        end
                    end
                elseif v474 and (FocusedTextBox == nil or FocusedTextBox == v472) and (not p319 or FocusedTextBox ~= nil) then
                    local KeyCode = p318.KeyCode

                    if KeyCode == Enum.KeyCode.S then
                        p314:save()
                    elseif KeyCode == Enum.KeyCode.R then
                        p314:toggleRunning()
                    elseif KeyCode == Enum.KeyCode.F then
                        p314:openFind("find")
                    elseif KeyCode == Enum.KeyCode.H then
                        p314:openFind("replace")
                    elseif KeyCode == Enum.KeyCode.G then
                        p314:setState({
                            goToLineOpen = true,
                            goToLineText = ""
                        })
                    else
                        local v477 = KeyCode == Enum.KeyCode.Equals

                        if not v477 and KeyCode ~= Enum.KeyCode.KeypadPlus then
                            local v478 = KeyCode == Enum.KeyCode.Minus or v477

                            if not v478 and KeyCode ~= Enum.KeyCode.KeypadMinus then
                                if KeyCode == Enum.KeyCode.Zero or v478 or KeyCode == Enum.KeyCode.KeypadZero then
                                    p314:setTextSize(SCRIPT_EDITOR_DEFAULT_FONT_SIZE)
                                end

                                return
                            end

                            p314:setTextSize(p314.state.textSize - 1)

                            return
                        end

                        p314:setTextSize(p314.state.textSize + 1)
                    end

                    return
                end
            end

            return nil
        end))
        p314.maid:GiveTask(UserInputService.InputEnded:Connect(function(p320) -- line: 3998
            -- upvalues: p314 (copy)
            if p320.UserInputType == Enum.UserInputType.Keyboard then
                p314.reportedKeys[p320.KeyCode] = nil
            end

            if p320.UserInputType == Enum.UserInputType.MouseButton1 then
                p314:finishPointerCaretPress(Vector2.new(p320.Position.X, p320.Position.Y))
            end

            if p320.UserInputType == Enum.UserInputType.Touch then
                p314:finishTouchTap(p320)
            end

            local nativeSelectionOverride = p314.nativeSelectionOverride

            if nativeSelectionOverride ~= nil then
                nativeSelectionOverride = nativeSelectionOverride.isHeld()
            end

            if nativeSelectionOverride == false then
                p314.nativeSelectionOverride = nil
            end

            if p320.KeyCode == Enum.KeyCode.F5 then
                p314.runShortcutActive = false
            end

            if p320.KeyCode == Enum.KeyCode.Tab then
                p314.tabShortcutActive = false
            end

            local KeyCode = p320.KeyCode

            if KeyCode ~= Enum.KeyCode.Z and KeyCode ~= Enum.KeyCode.Y then
                return
            end

            p314.activeHistoryShortcutKeys[p320.KeyCode] = nil

            local keyboardHistoryRestore = p314.keyboardHistoryRestore

            if (if keyboardHistoryRestore == nil then keyboardHistoryRestore else keyboardHistoryRestore.keyCode) == p320.KeyCode then
                p314:finishKeyboardHistoryShortcut(keyboardHistoryRestore)
            end
        end))
    end
end

do
    function v40.isUnshiftedTabDown(_) -- line: 4039
        -- upvalues: UserInputService (copy)
        return UserInputService:IsKeyDown(Enum.KeyCode.Tab) and not (UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift))
    end
end

do
    function v40.getCompletionInsertionText(_, p323, p324) -- line: 4042
        -- upvalues: sliceByOffset (copy)
        return sliceByOffset(p323.source, 0, p323.cursorOffset) .. p324 .. sliceByOffset(p323.source, p323.cursorOffset)
    end
end

do
    function v40.isCompletionInsertion(p325, p326, p327, p328) -- line: 4045
        -- upvalues: sliceByOffset (copy)
        local v480 = math.clamp(p326.cursorOffset, 0, #p326.source)

        if #p327 == #p326.source + #p328 and sliceByOffset(p327, v480, v480 + #p328) == p328 then
            return p327 == p325:getCompletionInsertionText(p326, p328)
        end

        return false
    end
end

do
    function v40.isNativeCompletionInsertion(p329, p330, p331, p332) -- line: 4049
        local nativeWindow = p329.nativeWindow
        local prefix, suffix = nativeWindow.prefix, nativeWindow.suffix

        if #prefix + #p331 + #suffix == #p330.source + #p332 then
            return (p329:isCompletionInsertion(p330, p329:composeNativeText(p331), p332))
        end

        return false
    end
end

do
    function v40.scheduleSelectionPropertyUpdate(p333, p334) -- line: 4055
        -- upvalues: UserInputService (copy)
        if p333.selectionPropertyUpdateScheduled then
            return nil
        end

        p333.selectionPropertyUpdateScheduled = true
        task.defer(function() -- line: 4060
            -- upvalues: p333 (copy), p334 (copy), UserInputService (copy)
            p333.selectionPropertyUpdateScheduled = false

            if not p333.mounted or p333.activeTextBox ~= p334 or not p334.Parent then
                return nil
            end

            p333:updateSelectionState(p334, not (UserInputService:GetLastInputType() == Enum.UserInputType.Touch))
        end)
    end
end

do
    function v40.updateSelectionState(p335, p336, p337) -- line: 4070
        -- upvalues: UserInputService (copy)
        local v482 = p337
        local v483 = p337

        if p337 == nil then
            v482 = true
            v483 = true
        end

        if p336.CursorPosition == -1
            or p335.applyingText
            or p335.pointerCaretCorrectionPending
            or p335.completionKeySession ~= nil
            or p335.pendingSelectionRestore ~= nil
            or p335.navigationKeySession == nil and p335:isControlArrowDown()
            or p335:isUnreportedCaretKeyDown(p336) then
            return nil
        end

        local completionSnapshot = p335.completionSnapshot

        if completionSnapshot ~= nil then
            local v484 = p335:mirrorsDocument(p336, completionSnapshot.source)
            local v485 = UserInputService:IsKeyDown(Enum.KeyCode.Up) or UserInputService:IsKeyDown(Enum.KeyCode.Down)
            local v486 = p335:isUnshiftedTabDown() and (v484 or p335:isNativeCompletionInsertion(completionSnapshot, p336.Text, "\t"))

            if v484 and v485 or v486 then
                return nil
            end

            if v484 then
                if not p335.selectionUpdateScheduled then
                    p335.selectionUpdateScheduled = true
                    task.defer(function() -- line: 4099
                        -- upvalues: v482 (ref), p335 (copy), p336 (copy), completionSnapshot (copy), UserInputService (copy)
                        p335.selectionUpdateScheduled = false

                        if p335.completionKeySession ~= nil or p335.completionSnapshot ~= completionSnapshot then
                            return nil
                        end

                        p335.completionSnapshot = nil
                        p335:updateSelectionState(p336, v482 or UserInputService:GetLastInputType() ~= Enum.UserInputType.Touch)
                    end)
                end

                return nil
            end

            p335.completionSnapshot = nil
        end

        local v488 = p335:getHeldCaretKeySelection(p336) or p335:getNativeSelectionOverride(p336) or p335:getStandInNavigationCollapse(p336) or p335:readNativeSelection(p336)

        if v488 == nil or p335:reassertTouchCaret(p336, v488) then
            return nil
        end

        local cursorOffset, selectionStartOffset = v488.cursorOffset, v488.selectionStartOffset
        local windowed = p335.nativeWindow.windowed
        local v489 = windowed and p335:isNativeSelectionApplied(p336)
        local pendingCaretReveal = p335.pendingCaretReveal

        if (if pendingCaretReveal == nil then pendingCaretReveal else pendingCaretReveal.scriptId) == p335.props.scriptId and pendingCaretReveal.revision == p335.state.revision and pendingCaretReveal.offset ~= cursorOffset then
            p335.pendingCaretReveal = nil
        end

        if cursorOffset == p335.state.cursorOffset and selectionStartOffset == p335.state.selectionStartOffset then
            p335:rememberStableNavigationSelection(p336)

            if v483 and not v489 and os.clock() > p335.refocusRevealSuppressedUntil then
                p335:revealOffset(cursorOffset)
            end

            return nil
        end

        if p335:mirrorsDocument(p336, p335.state.text) then
            p335:endHistoryTransaction()
        end

        if not p335.suppressCollaborationPresenceActivation then
            p335:activateCollaborationPresence()

            local collaboration = p335.props.runtime.collaboration

            if collaboration ~= nil then
                collaboration.stopFollowing()
            end
        end

        p335:invalidateIntelliSense()
        p335.selectedCompletionIndex = 0
        p335:clearEditorHover()
        p335:setState({
            completionIndex = 0,
            cursorOffset = cursorOffset,
            selectionStartOffset = selectionStartOffset
        })

        if windowed then
            p335:syncNativeSelection(p336, cursorOffset, selectionStartOffset)
        end

        p335:rememberStableNavigationSelection(p336)

        if v483 then
            p335:revealOffset(cursorOffset)
        end

        p335:publishCollaborationPresence(cursorOffset, selectionStartOffset)
    end
end

do
    function v40.setCompletionIndex(p338, p339) -- line: 4172
        p338.selectedCompletionIndex = p339

        local completionSnapshot = p338.completionSnapshot

        if completionSnapshot ~= nil then
            completionSnapshot = completionSnapshot.source
        end

        if completionSnapshot == p338.state.text then
            p338.completionSnapshot.selectedIndex = p339
        end

        p338:setState({
            completionIndex = p339
        })
    end
end

do
    function v40.buildImmediateHighlightLines(p340, p341, p342) -- line: 4185
        -- upvalues: buildSyntaxHighlightCache (copy), getPlainSyntaxHighlightLine (copy), MAX_HIGHLIGHT_SEGMENT_BYTES (copy)
        local t46 = {}
        local t47 = {}
        local v490 = math.max(1, p340.state.renderFirstLine)
        local v492 = math.min(p341:getLineCount(), p340.state.renderLastLine)
        local line = p341:offsetToPosition(p342).line
        local highlightLineSourceCache = p340.highlightLineSourceCache

        if highlightLineSourceCache == nil or highlightLineSourceCache.highlightCache ~= p340.state.highlightCache then
            highlightLineSourceCache = {
                highlightCache = p340.state.highlightCache,
                sources = {}
            }
            p340.highlightLineSourceCache = highlightLineSourceCache
        end

        local sources = highlightLineSourceCache.sources

        local function v493(p343) -- line: 4214
            -- upvalues: p340 (copy), p341 (copy), t46 (copy), t47 (copy), sources (copy), buildSyntaxHighlightCache (copy), getPlainSyntaxHighlightLine (copy), MAX_HIGHLIGHT_SEGMENT_BYTES (copy)
            if not (t46[p343] ~= nil or p343 < 1 or p341:getLineCount() < p343) then
                local v494 = p341:getLine(p343)
                local v495 = p340.state.highlightCache.lines[p343 - 1 + 1]
                local v496 = v495 == nil
                local v497

                if not v496 then
                    local v498 = sources[p343]

                    if v498 == nil then
                        local function v499(p344) -- line: 4229
                            return p344.sourceText
                        end

                        local v501 = table.create(#v495)

                        for v502, v503 in v495 do
                            local _ = v502 - 1

                            v501[v502] = v503.sourceText
                        end

                        v498 = table.concat(v501, "")
                        sources[p343] = v498
                    end

                    v497 = v498 == v494
                end

                if v496 or not v497 then
                    local v504

                    if #v494 > MAX_HIGHLIGHT_SEGMENT_BYTES then
                        v504 = getPlainSyntaxHighlightLine(v494)
                    else
                        v504 = t47[v494]

                        if v504 == nil then
                            v504 = buildSyntaxHighlightCache(v494).lines[1] or getPlainSyntaxHighlightLine(v494)
                            t47[v494] = v504
                        end
                    end

                    t46[p343] = v504

                    return
                end

                t46[p343] = v495
            end

            return nil
        end

        local v505 = false

        while true do
            if v505 then
                v490 += 1
            else
                v505 = true
            end

            if v490 <= v492 then
                v493(v490)
                continue
            end

            break
        end

        v493(line)

        return t46
    end
end

do
    function v40.getHistory(p345, p346) -- line: 4271
        local v506 = if p346 == nil then p345.props.scriptId else p346
        local v507 = p345.histories[v506]

        if v507 == nil then
            v507 = {
                undo = {},
                redo = {}
            }
            p345.histories[v506] = v507
        end

        return v507
    end
end

do
    function v40.endHistoryTransaction(p347, p348) -- line: 4290
        (if p348 == nil then p347:getHistory() else p348).transaction = nil
    end
end

do
    function v40.clearHistory(_, p350) -- line: 4296
        table.clear(p350.undo)
        table.clear(p350.redo)
        p350.pendingRebase = nil
    end
end

do
    function v40.trimHistory(_, p352) -- line: 4301
        local n5 = 0

        for _, v508 in p352.undo do
            n5 += #v508.text
        end

        for _, v510 in p352.redo do
            n5 += #v510.text
        end

        while n5 > 2E+06 do
            local v511 = if #p352.undo == 0 then table.remove(p352.redo, 1) else table.remove(p352.undo, 1)

            if v511 == nil then
                break
            end

            n5 -= #v511.text
        end
    end
end

do
    function v40.recordHistoryEntry(p353, p354, p355, p356) -- line: 4317
        local v512 = if p354 == nil then p353.state.text else p354
        local v513 = if p355 == nil then p353.state.cursorOffset else p355
        local v514 = if p356 == nil then p353.state.selectionStartOffset else p356

        if p353.restoringHistory then
            return nil
        end

        local v515 = p353:getHistory()

        p353:applyPendingRebase(v515)

        local t48 = {
            text = v512,
            cursorOffset = v513,
            selectionStartOffset = v514
        }
        local v516 = v515.undo[#v515.undo - 1 + 1]

        if (if v516 == nil then v516 else v516.text) ~= t48.text or v516.cursorOffset ~= t48.cursorOffset or v516.selectionStartOffset ~= t48.selectionStartOffset then
            table.insert(v515.undo, t48)

            if #v515.undo > 100 then
                table.remove(v515.undo, 1)
            end
        end

        table.clear(v515.redo)
        p353:trimHistory(v515)
    end
end

do
    function v40.resolveTextChange(p357, p358, p359, p360, p361, p362) -- line: 4355
        -- upvalues: isResolvedNativeScriptEditForTexts (copy), resolveNativeScriptEdit (copy)
        if isResolvedNativeScriptEditForTexts(p362, p358, p359) then
            return p362
        end

        return resolveNativeScriptEdit(p358, p359, p357.state.cursorOffset, p357.state.selectionStartOffset, p360, p361)
    end
end

do
    function v40.getHistoryEditKind(p363, p364, p365, p366, p367, p368) -- line: 4361
        -- upvalues: createScriptTextOperation (copy), sliceByOffset (copy)
        if p363.state.cursorOffset ~= p363.state.selectionStartOffset or p366 ~= p367 then
            return nil
        end

        p368 = p368 or createScriptTextOperation(p364, p365)

        local function v518(p369) -- line: 4366
            return p369.kind ~= "retain"
        end

        local t49 = {}
        local n6 = 0

        for v519, v520 in p368 do
            local _ = v519 - 1

            if v520.kind ~= "retain" == true then
                n6 += 1
                t49[n6] = v520
            end
        end

        if #t49 == 1 then
            local n7 = 0

            for _, v521 in p368 do
                if v521.kind ~= "retain" then
                    if v521.kind == "insert" then
                        if utf8.len(v521.text) == 1 and v521.text ~= "\n" and v521.text ~= "\t" and n7 == p363.state.cursorOffset and p366 == n7 + #v521.text then
                            return "insert"
                        end
                    else
                        local v522 = sliceByOffset(p364, n7, n7 + v521.count)

                        if utf8.len(v522) ~= 1 or p366 ~= n7 then
                            return nil
                        end

                        if p363.state.cursorOffset == n7 + v521.count then
                            return "backspace"
                        end

                        if p363.state.cursorOffset == n7 then
                            return "delete"
                        end
                    end

                    return nil
                end

                n7 += v521.count
            end
        end

        return nil
    end
end

do
    function v40.recordTextChangeHistory(p370, p371, p372, p373, p374, p375, p376) -- line: 4411
        if p370.restoringHistory then
            return nil
        end

        local v523 = p370:getHistory()

        if p375 == "isolated" then
            p370:endHistoryTransaction(v523)
            p370:recordHistoryEntry()

            return nil
        end

        local v524 = p370:getHistoryEditKind(p371, p372, p373, p374, p376)
        local transaction = v523.transaction
        local v525 = v524 ~= nil
        local v526

        if v525 then
            local v527 = (if transaction == nil then transaction else transaction.kind) == v524

            v526 = v527 and transaction.nextText == p371 and transaction.nextCursorOffset == p370.state.cursorOffset and transaction.nextSelectionStartOffset == p370.state.selectionStartOffset
        else
            v526 = v525
        end

        if v526 then
            table.clear(v523.redo)
        else
            p370:recordHistoryEntry()
        end

        if v524 ~= nil then
            v523.transaction = {
                kind = v524,
                nextText = p372,
                nextCursorOffset = p373,
                nextSelectionStartOffset = p374
            }
        else
            v523.transaction = nil
        end
    end
end

do
    function v40.restoreHistoryEntry(p377, p378) -- line: 4447
        -- upvalues: DeviceUtil (copy)
        if not p377:canMutateDocument() then
            return nil
        end

        local v528 = p377.props.textBoxRef:getValue()

        if not v528 then
            return nil
        end

        p377:endHistoryTransaction()

        if not v528:IsFocused() and not DeviceUtil.isMobileControls() then
            v528:CaptureFocus()
        end

        p377.restoringHistory = true

        local function v529() -- line: 4461
            -- upvalues: p377 (copy), p378 (copy), v528 (copy)
            p377:setWindow(v528, p378.text, p378.cursorOffset, p378.selectionStartOffset, p377:getNativeWindowHint(p378.text))
            p377:handleTextChanged(p378.text, "native", nil, {
                cursorOffset = p378.cursorOffset,
                selectionStartOffset = p378.selectionStartOffset
            })
        end

        local ok, result = pcall(v529)

        p377.restoringHistory = false

        if not ok then
            error(result, 0)
        end

        p377:setState({
            contextMenuPosition = false
        })
        p377:scheduleSelectionRestore(p378)
        p377:revealOffset(p378.cursorOffset)
    end
end

do
    function v40.undo(p379, p380) -- line: 4478
        local v530 = if p380 == nil then "button" else p380

        if not p379:canMutateDocument() then
            return nil
        end

        local v531 = p379:getHistory()

        p379:applyPendingRebase(v531)

        local undo = v531.undo
        local v532 = #undo
        local v533 = undo[v532]

        undo[v532] = nil

        if v533 == nil then
            return nil
        end

        if v530 == "keyboard" and p379.keyboardHistoryRestore ~= nil and p379.keyboardHistoryRestore.scriptId == p379.props.scriptId then
            p379.keyboardHistoryRestore.entry = v533
        end

        table.insert(v531.redo, {
            text = p379.state.text,
            cursorOffset = p379.state.cursorOffset,
            selectionStartOffset = p379.state.selectionStartOffset
        })
        p379:trimHistory(v531)
        p379:restoreHistoryEntry(v533)
    end
end

do
    function v40.redo(p381, p382) -- line: 4510
        local v534 = if p382 == nil then "button" else p382

        if not p381:canMutateDocument() then
            return nil
        end

        local v535 = p381:getHistory()

        p381:applyPendingRebase(v535)

        local redo = v535.redo
        local v536 = #redo
        local v537 = redo[v536]

        redo[v536] = nil

        if v537 == nil then
            return nil
        end

        if v534 == "keyboard" and p381.keyboardHistoryRestore ~= nil and p381.keyboardHistoryRestore.scriptId == p381.props.scriptId then
            p381.keyboardHistoryRestore.entry = v537
        end

        table.insert(v535.undo, {
            text = p381.state.text,
            cursorOffset = p381.state.cursorOffset,
            selectionStartOffset = p381.state.selectionStartOffset
        })
        p381:trimHistory(v535)
        p381:restoreHistoryEntry(v537)
    end
end

do
    function v40.getSelectionRange(p383) -- line: 4542
        return {
            startOffset = math.min(p383.state.cursorOffset, p383.state.selectionStartOffset),
            endOffset = math.max(p383.state.cursorOffset, p383.state.selectionStartOffset)
        }
    end
end

do
    function v40.requestSystemClipboardShortcut(p384, p385, p386) -- line: 4548
        -- upvalues: UserInputService (copy)
        local v538 = p384.props.textBoxRef:getValue()

        if not v538 then
            return nil
        end

        local v540 = p384:showClipboardPrompt(if UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then p386 else p385)

        task.defer(function() -- line: 4555
            -- upvalues: p384 (copy), v538 (copy), v540 (copy)
            if not p384.mounted or v540 ~= p384.clipboardPromptGeneration then
                return nil
            end

            v538:CaptureFocus()
            p384:syncNativeSelection(v538, p384.state.cursorOffset, p384.state.selectionStartOffset)
        end)
    end
end

do
    function v40.showClipboardPrompt(p387, p388) -- line: 4563
        p387.clipboardPromptGeneration += 1

        local clipboardPromptGeneration = p387.clipboardPromptGeneration

        p387:setState({
            contextMenuPosition = false,
            clipboardPrompt = p388
        })
        task.delay(5, function() -- line: 4570
            -- upvalues: p387 (copy), clipboardPromptGeneration (copy)
            if not p387.mounted or clipboardPromptGeneration ~= p387.clipboardPromptGeneration then
                return nil
            end

            p387:setState({
                clipboardPrompt = false
            })
        end)

        return clipboardPromptGeneration
    end
end

do
    function v40.showNativeClipboardLimitPrompt(p389) -- line: 4580
        -- upvalues: StringUtil (copy), ELASTIC_WINDOW_LIMIT (copy)
        local v541 = p389:getSelectionRange()
        local startOffset, endOffset = v541.startOffset, v541.endOffset

        p389:showClipboardPrompt("This selection is too long to copy (" .. StringUtil.formatNumberWithCommas(endOffset - startOffset) .. " characters; the limit is " .. StringUtil.formatNumberWithCommas(ELASTIC_WINDOW_LIMIT) .. "). Copy a smaller part.")
    end
end

do
    function v40.hasStandInSelection(p390) -- line: 4586
        -- upvalues: isNativeSelectionStandIn (copy)
        return p390.nativeWindow.windowed and isNativeSelectionStandIn(p390.state.cursorOffset, p390.state.selectionStartOffset)
    end
end

do
    function v40.getStandInNavigationCollapse(p391, p392) -- line: 4589
        -- upvalues: UserInputService (copy), v14 (copy), t9 (copy), t10 (copy)
        local state = p391.state
        local cursorOffset, selectionStartOffset = state.cursorOffset, state.selectionStartOffset
        local applied = p391.nativeWindow.applied
        local v542 = not p391:hasStandInSelection() or not p391.nativeWindow.standIn
        local v543

        if v542 then
            v543 = v542
        else
            local v544 = (if applied == nil then applied else applied.cursorOffset) ~= cursorOffset

            if v544 then
                v543 = v544
            else
                local v545

                if applied.selectionStartOffset == selectionStartOffset then
                    v545 = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift)

                    if not v545 then
                        v545 = UserInputService:IsKeyDown(Enum.KeyCode.RightShift)

                        if not v545 then
                            v545 = v14()

                            if not v545 then
                                v545 = p392.Text ~= p391.textBoxText or p391:isNativeSelectionApplied(p392)
                            end
                        end
                    end
                else
                    v545 = true
                end

                v543 = v545
            end
        end

        if v543 then
            return nil
        end

        local function v546(p393) -- line: 4608
            -- upvalues: UserInputService (copy)
            return UserInputService:IsKeyDown(p393)
        end

        local v547 = false

        for v548, v549 in t9 do
            local _ = v548 - 1

            if UserInputService:IsKeyDown(v549) then
                v547 = true
                break
            end
        end

        local function v550(p394) -- line: 4621
            -- upvalues: UserInputService (copy)
            return UserInputService:IsKeyDown(p394)
        end

        local v551 = false

        for v552, v553 in t10 do
            local _ = v552 - 1

            if UserInputService:IsKeyDown(v553) then
                v551 = true
                break
            end
        end

        if v547 == v551 then
            return nil
        end

        local v554 = if v547 then math.min(cursorOffset, selectionStartOffset) else math.max(cursorOffset, selectionStartOffset)

        return {
            cursorOffset = v554,
            selectionStartOffset = v554
        }
    end
end

do
    function v40.dismissClipboardPrompt(p395) -- line: 4643
        p395.clipboardPromptGeneration += 1

        if p395.state.clipboardPrompt ~= false then
            p395:setState({
                clipboardPrompt = false
            })
        end
    end
end

do
    function v40.copySelection(p396) -- line: 4651
        local v555 = p396:getSelectionRange()

        if v555.startOffset == v555.endOffset then
            return nil
        end

        if p396:hasStandInSelection() then
            p396:showNativeClipboardLimitPrompt()

            return nil
        end

        p396:requestSystemClipboardShortcut("Press Ctrl+C to copy to your system clipboard", "Touch and hold your selection, then tap Copy")
    end
end

do
    function v40.cutSelection(p397) -- line: 4662
        if not p397:canMutateDocument() then
            return nil
        end

        local v556 = p397:getSelectionRange()

        if v556.startOffset == v556.endOffset then
            return nil
        end

        if p397:hasStandInSelection() then
            p397:showNativeClipboardLimitPrompt()

            return nil
        end

        p397:requestSystemClipboardShortcut("Press Ctrl+X to cut to your system clipboard", "Touch and hold your selection, then tap Cut")
    end
end

do
    function v40.pasteSystemClipboard(p398) -- line: 4676
        if not p398:canMutateDocument() then
            return nil
        end

        p398:requestSystemClipboardShortcut("Press Ctrl+V to paste from your system clipboard", "Touch and hold the script, then tap Paste")
    end
end

do
    function v40.deleteSelection(p399) -- line: 4682
        -- upvalues: sliceByOffset (copy)
        if not p399:canMutateDocument() then
            return nil
        end

        local v557 = p399:getSelectionRange()

        if v557.startOffset == v557.endOffset then
            return nil
        end

        p399:applyEdit(sliceByOffset(p399.state.text, 0, v557.startOffset) .. sliceByOffset(p399.state.text, v557.endOffset), v557.startOffset)
    end
end

do
    function v40.selectAll(p400) -- line: 4693
        -- upvalues: DeviceUtil (copy)
        local v558 = p400.props.textBoxRef:getValue()

        if not v558 then
            return nil
        end

        p400:endHistoryTransaction()

        local v559 = #p400.state.text

        p400:syncNativeSelection(v558, v559, 0)
        p400:setState({
            selectionStartOffset = 0,
            contextMenuPosition = false,
            cursorOffset = v559
        })
        v558:CaptureFocus()

        if DeviceUtil.isMobileControls() then
            p400:syncNativeSelection(v558, v559, 0)
        end
    end
end

do
    function v40.selectLine(p401) -- line: 4712
        -- upvalues: DeviceUtil (copy)
        local v560 = p401.props.textBoxRef:getValue()

        if not v560 then
            return nil
        end

        p401:endHistoryTransaction()

        local line = p401.document:offsetToPosition(p401.state.cursorOffset).line
        local v561 = p401.document:getLineStartOffset(line)
        local v562 = if line < p401.document:getLineCount() then p401.document:getLineStartOffset(line + 1) else p401.document:getLineEndOffset(line)

        p401:syncNativeSelection(v560, v562, v561)
        p401:setState({
            contextMenuPosition = false,
            cursorOffset = v562,
            selectionStartOffset = v561
        })
        v560:CaptureFocus()

        if DeviceUtil.isMobileControls() then
            p401:syncNativeSelection(v560, v562, v561)
        end
    end
end

do
    function v40.openEditorContextMenu(p402, p403) -- line: 4733
        -- upvalues: getScriptEditorContextMenuSize (copy)
        local v563 = p402.editorRootRef:getValue()

        if not v563 then
            return nil
        end

        p402:clearEditorHover()

        local v564 = Vector2.new(p403.Position.X, p403.Position.Y) - v563.AbsolutePosition
        local v565 = getScriptEditorContextMenuSize(p402:getEditorContextMenuItems(), p402.props.uiScale)

        p402:setState({
            fontSizeMenuOpen = false,
            contextMenuPosition = Vector2.new(math.clamp(v564.X, 0, (math.max(0, v563.AbsoluteSize.X - v565.X))), (math.clamp(v564.Y, 0, (math.max(0, v563.AbsoluteSize.Y - v565.Y)))))
        })
    end
end

do
    function v40.getEditorContextMenuItems(p404) -- line: 4748
        local v571 = p404:getHistory()
        local v572 = p404:getSelectionRange()
        local v573 = v572.startOffset ~= v572.endOffset

        return {
            {
                label = "Undo",
                shortcut = "Ctrl+Z",
                disabled = not p404:canMutateDocument() or #v571.undo == 0,
                onActivated = function() -- onActivated | line: 4756
                    -- upvalues: p404 (copy)
                    return p404:undo()
                end
            },
            {
                label = "Redo",
                shortcut = "Ctrl+Y / Ctrl+Shift+Z",
                disabled = not p404:canMutateDocument() or #v571.redo == 0,
                onActivated = function() -- onActivated | line: 4763
                    -- upvalues: p404 (copy)
                    return p404:redo()
                end
            },
            {
                label = "Cut to Clipboard...",
                shortcut = "Ctrl+X",
                dividerBefore = true,
                disabled = not p404:canMutateDocument() or not v573,
                onActivated = function() -- onActivated | line: 4771
                    -- upvalues: p404 (copy)
                    return p404:cutSelection()
                end
            },
            {
                label = "Copy to Clipboard...",
                shortcut = "Ctrl+C",
                disabled = not v573,
                onActivated = function() -- onActivated | line: 4778
                    -- upvalues: p404 (copy)
                    return p404:copySelection()
                end
            },
            {
                label = "Paste from Clipboard...",
                shortcut = "Ctrl+V",
                disabled = not p404:canMutateDocument(),
                onActivated = function() -- onActivated | line: 4785
                    -- upvalues: p404 (copy)
                    return p404:pasteSystemClipboard()
                end
            },
            {
                label = "Delete",
                disabled = not p404:canMutateDocument() or not v573,
                onActivated = function() -- onActivated | line: 4791
                    -- upvalues: p404 (copy)
                    return p404:deleteSelection()
                end
            },
            {
                label = "Select Line",
                onActivated = function() -- onActivated | line: 4796
                    -- upvalues: p404 (copy)
                    return p404:selectLine()
                end
            },
            {
                label = "Select All",
                shortcut = "Ctrl+A",
                onActivated = function() -- onActivated | line: 4802
                    -- upvalues: p404 (copy)
                    return p404:selectAll()
                end
            },
            {
                label = "Format Document",
                shortcut = "Shift+Alt+F",
                dividerBefore = true,
                disabled = not p404:canMutateDocument(),
                onActivated = function() -- onActivated | line: 4810
                    -- upvalues: p404 (copy)
                    return p404:formatDocumentIndentation()
                end
            },
            {
                label = "Save",
                shortcut = "Ctrl+S",
                disabled = not p404:canMutateDocument(),
                onActivated = function() -- onActivated | line: 4817
                    -- upvalues: p404 (copy)
                    return p404:save()
                end
            }
        }
    end
end

do
    function v40.handleTextChanged(p405, p406, p407, p408, p409) -- line: 4822
        -- upvalues: createScriptTextOperation (copy), transformScriptTextOffset (copy), ScriptDocument (copy)
        local v574 = if p407 == nil then "native" else p407

        if p406 ~= p405.state.text then
            local text = p405.state.text

            if p405:canMutateDocument() and not p405:isLeakedNativeWindowText(p406) then
                p405:activateCollaborationPresence()

                local collaboration = p405.props.runtime.collaboration

                if collaboration ~= nil then
                    collaboration.stopFollowing()
                end

                local v575 = p405.props.textBoxRef:getValue()
                local nativeWindow = p405.nativeWindow
                local prefix, suffix, standIn = nativeWindow.prefix, nativeWindow.suffix, nativeWindow.standIn
                local v576 = v575 == nil or v575.CursorPosition == -1
                local applied = p405.nativeWindow.applied
                local v577 = p409 ~= nil and applied ~= nil and applied.cursorOffset == p409.cursorOffset and applied.selectionStartOffset == p409.selectionStartOffset
                local v578 = if not standIn and prefix == "" and suffix == "" and (not v576 or not v577) then nil else p409
                local v579 = if v578 ~= nil then v578.cursorOffset elseif (if v575 == nil then v575 else v575.CursorPosition) ~= nil and v575.CursorPosition ~= -1 then p405:toDocumentOffset(v575.CursorPosition - 1) else math.min(p405.state.cursorOffset, #p406)
                local v581 = if v578 ~= nil then v578.selectionStartOffset elseif (if v575 == nil then v575 else v575.SelectionStart) ~= nil and v575.SelectionStart ~= -1 then p405:toDocumentOffset(v575.SelectionStart - 1) else v579
                local v582 = p405:resolveTextChange(text, p406, v579, v581, p408)
                local collaboration2 = p405.props.runtime.collaboration

                if collaboration2 ~= nil then
                    collaboration2 = collaboration2.localTextChanged(p405.props.scriptId, text, p406, v582)
                end

                if p405.props.runtime.collaboration ~= nil and collaboration2 == nil then
                    p405:loadTextBox(text, p405.state.cursorOffset, p405.state.selectionStartOffset, p405:getNativeWindowHint(text))

                    return p405.state.revision
                end

                local v583 = if collaboration2 == nil then collaboration2 else collaboration2.text

                if v583 == nil then
                    v583 = p406
                end

                local v584 = if v583 ~= p406 then nil elseif v582 == nil then v582 else v582.operation
                local v585, v586

                if v583 == p406 then
                    v586 = v581
                    v585 = v579
                else
                    local v587 = if collaboration2 == nil then collaboration2 else collaboration2.submittedToMergedOperation

                    if v587 == nil then
                        v587 = createScriptTextOperation(p406, v583)
                    end

                    v585 = transformScriptTextOffset(v579, v587)
                    v586 = transformScriptTextOffset(v581, v587)
                    p405:loadTextBox(v583, v585, v586, p405:transformNativeWindow(p406, v587))
                end

                local v588 = if collaboration2 == nil then collaboration2 else collaboration2.interveningOperation

                if collaboration2 ~= nil then
                    collaboration2 = collaboration2.currentTextBeforeLocal
                end

                if not v588 or collaboration2 == nil then
                    p405:recordTextChangeHistory(text, v583, v585, v586, v574, v584)
                else
                    p405:rebaseHistoryForRemoteText(text, collaboration2, v588)
                    p405:recordHistoryEntry(collaboration2, transformScriptTextOffset(p405.state.cursorOffset, v588), transformScriptTextOffset(p405.state.selectionStartOffset, v588))
                end

                p405:invalidateIntelliSense()
                p405.hoverLineCache = nil
                p405:clearEditorHover()

                local v589 = p405:nextDocumentRevision(p405.props.scriptId)
                local document = p405.document
                local v590 = if v584 == nil then ScriptDocument.new(v583) else document:withTextOperation(v583, v584)
                local v591 = p405:rebaseLintDiagnostics(document, v590, v589, v584)

                p405.document = v590
                p405:updateNativeWindowGeometry()

                local v592 = p405:buildImmediateHighlightLines(v590, v585)
                local v593 = p405:measureMaxLineWidth(v590, p405.state.textSize)

                p405.selectedCompletionIndex = 0
                p405:setState({
                    completionIndex = 0,
                    completionDismissedSource = false,
                    hoverContext = false,
                    text = v583,
                    revision = v589,
                    cursorOffset = v585,
                    selectionStartOffset = v586,
                    maxLineWidth = v593,
                    immediateHighlightSource = v583,
                    immediateHighlightLines = v592,
                    bracketPairIndex = {},
                    lintDiagnostics = v591
                })
                p405:scheduleCaretReveal(p405.props.scriptId, v589, v585)

                if not p405.props.editInProgress then
                    p405:setEditInProgress(p405.props.scriptId, true)
                end

                p405:publishCollaborationPresence(v585, v586)
                p405:scheduleAnalysis(v583, v589)
                p405:scheduleValidation(v583, v589)
                p405:updateVisibleRange(v590)
                p405:requestNativeWindowReslice(v585, v586)

                return v589
            end

            p405:loadTextBox(text, p405.state.cursorOffset, p405.state.selectionStartOffset, p405:getNativeWindowHint(text))
        end

        return p405.state.revision
    end
end

do
    function v40.rebaseLintDiagnostics(p410, p411, p412, p413, p414) -- line: 4980
        -- upvalues: createScriptTextOperation (copy), transformScriptTextOffset (copy)
        p414 = p414 or createScriptTextOperation(p411.source, p412.source)

        local t65 = {}

        for _, v595 in p410.state.lintDiagnostics do
            if v595.scriptId == p410.props.scriptId and v595.revision == p410.state.revision then
                local v596 = p411:positionToOffset(v595.startLine, v595.startColumn)
                local v597 = p411:positionToOffset(v595.endLine, v595.endColumn + 1)
                local before = transformScriptTextOffset(v596, p414, "before")
                local after = transformScriptTextOffset(v597, p414, "after")
                local v598 = p412:offsetToPosition(before)
                local v600 = p412:offsetToPosition((math.max(before, after - 1)))
                local t66 = {}

                for v601, v602 in v595 do
                    t66[v601] = v602
                end

                t66.revision = p413
                t66.startLine = v598.line
                t66.startColumn = v598.column
                t66.endLine = v600.line
                t66.endColumn = v600.column
                table.insert(t65, t66)
            end
        end

        return t65
    end
end

do
    function v40.publishLintDiagnostics(p415, p416, p417, p418) -- line: 5006
        local scriptId = p415.props.scriptId

        task.defer(function() -- line: 5008
            -- upvalues: p415 (copy), p416 (copy), p417 (copy), p418 (copy), scriptId (copy)
            if not p415.mounted or p415.props.scriptId ~= scriptId or p415.state.revision ~= p417 or p415.state.text ~= p416 then
                return nil
            end

            p415.props.onLintDiagnosticsChanged(scriptId, p416, p418)
        end)
    end
end

do
    function v40.scheduleAnalysis(p419, p420, p421) -- line: 5015
        -- upvalues: getScriptLanguageVersion (copy)
        p419.analysisGeneration += 1

        local analysisGeneration = p419.analysisGeneration
        local t67 = {
            text = p420,
            revision = p421,
            generation = analysisGeneration,
            languageVersion = getScriptLanguageVersion()
        }

        p419.preparedAnalysis = nil
        p419.pendingSemanticAnalysis = nil
        p419.semanticRequestedGeneration = nil
        task.delay(0.05, function() -- line: 5028
            -- upvalues: p419 (copy), t67 (copy)
            if not p419:isAnalysisCurrent(t67) then
                return nil
            end

            p419.pendingAnalysis = t67

            if p419.fastAnalysisRunning then
                return nil
            end

            p419.fastAnalysisRunning = true
            task.spawn(function() -- line: 5037
                -- upvalues: p419 (copy)
                return p419:runPendingAnalysis()
            end)
        end)
        task.delay(0.25, function() -- line: 5041
            -- upvalues: p419 (copy), analysisGeneration (copy), t67 (copy)
            if not p419:isAnalysisCurrent(t67) then
                return nil
            end

            p419.semanticRequestedGeneration = analysisGeneration

            local preparedAnalysis = p419.preparedAnalysis

            if (if preparedAnalysis == nil then preparedAnalysis else preparedAnalysis.generation) == analysisGeneration then
                p419:queueSemanticAnalysis(preparedAnalysis)
            end
        end)
    end
end

do
    function v40.isAnalysisCurrent(p422, p423) -- line: 5056
        -- upvalues: getScriptLanguageVersion (copy)
        return p422.mounted and p423.generation == p422.analysisGeneration and p423.languageVersion == getScriptLanguageVersion() and p423.revision == p422.state.revision and p423.text == p422.state.text
    end
end

do
    function v40.runPendingAnalysis(p424) -- line: 5059
        -- upvalues: ScriptDiagnosticSeverity (copy), buildSyntaxHighlightCacheFrameBudgeted (copy), createScriptLintAnalysisContextFrameBudgeted (copy), lintScriptFastFrameBudgeted (copy)
        while p424.pendingAnalysis ~= nil and p424.mounted do
            local pendingAnalysis = p424.pendingAnalysis

            p424.pendingAnalysis = nil

            local text, revision, languageVersion = pendingAnalysis.text, pendingAnalysis.revision, pendingAnalysis.languageVersion

            local function v603() -- line: 5067
                -- upvalues: p424 (copy), pendingAnalysis (copy)
                return not p424:isAnalysisCurrent(pendingAnalysis)
            end

            local highlightCache = p424.state.highlightCache
            local v604 = highlightCache.source ~= text or highlightCache.languageVersion ~= languageVersion
            local v605, v606

            if v604 then
                local v607 = buildSyntaxHighlightCacheFrameBudgeted(text, v603)

                if not v607 or not p424:isAnalysisCurrent(pendingAnalysis) then
                    v606 = true
                else
                    p424:setState({
                        highlightCache = v607
                    })
                    v605 = v607
                    v606 = false
                end
            else
                v605 = highlightCache
                v606 = false
            end

            if not v606 then
                local v608 = false

                for v609, v610 in p424.props.diagnostics do
                    local _ = v609 - 1

                    if v610.scriptId == p424.props.scriptId and v610.revision == revision and v610.severity == ScriptDiagnosticSeverity.ERROR then
                        v608 = true
                        break
                    end
                end

                local v611 = createScriptLintAnalysisContextFrameBudgeted(text, {
                    scriptId = p424.props.scriptId,
                    revision = revision,
                    tokens = v605.tokens,
                    document = p424.document,
                    hasSyntaxError = v608,
                    autocompleteWorkspace = p424.props.autocompleteWorkspace
                }, v603)

                if v611 and p424:isAnalysisCurrent(pendingAnalysis) then
                    local v612 = lintScriptFastFrameBudgeted(v611, v603)

                    if v612 and p424:isAnalysisCurrent(pendingAnalysis) then
                        local v613 = p424:mergeFastLintDiagnostics(v612, v608)
                        local t68 = {}

                        for v614, v615 in pendingAnalysis do
                            t68[v614] = v615
                        end

                        t68.highlightCache = v605
                        t68.lintContext = v611
                        p424.preparedAnalysis = t68
                        p424:setState({
                            lintDiagnostics = v613
                        })
                        p424:publishLintDiagnostics(text, revision, v613)

                        if v604 then
                            p424:scheduleBracketPairGeneration(t68)
                        end

                        if p424.semanticRequestedGeneration == pendingAnalysis.generation then
                            p424:queueSemanticAnalysis(t68)
                        end
                    end
                end
            end
        end

        p424.fastAnalysisRunning = false

        if p424.pendingAnalysis ~= nil and p424.mounted then
            p424.fastAnalysisRunning = true
            task.spawn(function() -- line: 5134
                -- upvalues: p424 (copy)
                return p424:runPendingAnalysis()
            end)
        end
    end
end

do
    function v40.mergeFastLintDiagnostics(p425, p426, p427) -- line: 5139
        -- upvalues: ScriptDiagnosticCode (copy), ScriptDiagnosticSeverity (copy), t1 (copy)
        local v616

        if p427 then
            v616 = p427
        else
            local function v617(p428) -- line: 5143
                -- upvalues: ScriptDiagnosticCode (copy), ScriptDiagnosticSeverity (copy)
                if p428.severity == ScriptDiagnosticSeverity.ERROR then
                    return p428.code == ScriptDiagnosticCode.INVALID_LUA_SYNTAX
                end

                return false
            end

            v616 = false

            for v618, v619 in p426 do
                local _ = v618 - 1

                if v619.severity == ScriptDiagnosticSeverity.ERROR and v619.code == ScriptDiagnosticCode.INVALID_LUA_SYNTAX then
                    v616 = true
                    break
                end

                v616 = false
            end
        end

        if v616 then
            return p426
        end

        local t69 = {}
        local v620 = #t69

        table.move(p426, 1, #p426, v620 + 1, t69)

        for _, v621 in p425.state.lintDiagnostics do
            local v622 = v621.scriptId == p425.props.scriptId and v621.revision == p425.state.revision

            v622 = v622 and t1[v621.code] ~= nil

            if v622 then
                table.insert(t69, v621)
            end
        end

        local function v623(p429, p430) -- line: 5174
            if p429.startLine < p430.startLine then
                return true
            end

            if p429.startLine == p430.startLine then
                return p429.startColumn < p430.startColumn
            end

            return false
        end

        table.sort(t69, v623)

        return t69
    end
end

do
    function v40.scheduleBracketPairGeneration(p431, p432) -- line: 5180
        -- upvalues: buildBracketPairIndexFrameBudgeted (copy)
        task.delay(0, function() -- line: 5181
            -- upvalues: p431 (copy), p432 (copy), buildBracketPairIndexFrameBudgeted (copy)
            local function v624() -- line: 5182
                -- upvalues: p431 (copy), p432 (copy)
                return not p431:isAnalysisCurrent(p432)
            end

            if not p431:isAnalysisCurrent(p432) then
                return nil
            end

            local v625 = buildBracketPairIndexFrameBudgeted(p432.highlightCache.tokens, v624)

            if not v625 or not p431:isAnalysisCurrent(p432) then
                return nil
            end

            p431:setState({
                bracketPairIndex = v625
            })
        end)
    end
end

do
    function v40.queueSemanticAnalysis(p433, p434) -- line: 5197
        if not p433:isAnalysisCurrent(p434) then
            return nil
        end

        p433.pendingSemanticAnalysis = p434

        if p433.semanticAnalysisRunning then
            return nil
        end

        p433.semanticAnalysisRunning = true
        task.spawn(function() -- line: 5206
            -- upvalues: p433 (copy)
            return p433:runPendingSemanticAnalysis()
        end)
    end
end

do
    function v40.runPendingSemanticAnalysis(p435) -- line: 5210
        -- upvalues: lintScriptCompleteFrameBudgeted (copy)
        while p435.pendingSemanticAnalysis ~= nil and p435.mounted do
            local pendingSemanticAnalysis = p435.pendingSemanticAnalysis

            p435.pendingSemanticAnalysis = nil

            local function v626() -- line: 5214
                -- upvalues: p435 (copy), pendingSemanticAnalysis (copy)
                return not p435:isAnalysisCurrent(pendingSemanticAnalysis)
            end

            local v627 = lintScriptCompleteFrameBudgeted(pendingSemanticAnalysis.lintContext, v626)

            if v627 and p435:isAnalysisCurrent(pendingSemanticAnalysis) then
                p435:setState({
                    lintDiagnostics = v627
                })
                p435:publishLintDiagnostics(pendingSemanticAnalysis.text, pendingSemanticAnalysis.revision, v627)

                if p435.lastHoverPosition ~= nil and p435.state.hoverContext == false then
                    p435:scheduleEditorHover(p435.lastHoverPosition)
                end
            end
        end

        p435.semanticAnalysisRunning = false

        if p435.pendingSemanticAnalysis ~= nil and p435.mounted then
            p435.semanticAnalysisRunning = true
            task.spawn(function() -- line: 5232
                -- upvalues: p435 (copy)
                return p435:runPendingSemanticAnalysis()
            end)
        end
    end
end

do
    function v40.scheduleValidation(p436, p437, p438, p439) -- line: 5237
        local v628 = p439 ~= nil and p439

        p436.validationGeneration += 1

        local validationGeneration = p436.validationGeneration

        task.delay(v628 and 0 or 0.5, function() -- line: 5243
            -- upvalues: p436 (copy), p437 (copy), p438 (copy), validationGeneration (copy)
            if validationGeneration ~= p436.validationGeneration or p438 ~= p436.state.revision or p437 ~= p436.state.text then
                return nil
            end

            p436.props.runtime.requestValidation(p436.props.scriptId, p437, p438)
        end)
    end
end

do
    function v40.getRenderLineRange(p440, p441, p442, p443) -- line: 5250
        local v629 = p441:getLineCount()
        local v630 = math.max(1, p440:getLineHeight())
        local v633 = math.max(1, (math.ceil(math.max(0, p443) / v630)))
        local v635 = math.ceil(v633 * 1)
        local v637 = math.min(v629, v633 + v635 * 2)
        local v642 = math.clamp(math.floor(math.max(0, p442) / v630) + 1 - v635, 1, (math.max(1, v629 - v637 + 1)))

        return {
            firstLine = v642,
            lastLine = v642 + v637 - 1
        }
    end
end

do
    function v40.updateVisibleRange(p444, p445) -- line: 5263
        local v643 = if p445 == nil then p444.document else p445
        local v644 = p444.scrollingFrameRef:getValue()
        local v645 = if v644 == nil then v644 else v644.AbsoluteSize.Y

        if v645 == nil then
            v645 = p444.state.viewportSize.Y
        end

        if v644 ~= nil then
            v644 = v644.CanvasPosition.Y
        end

        if v644 == nil then
            v644 = p444.state.canvasPosition.Y
        end

        local v646 = p444:getRenderLineRange(v643, v644, v645)

        if v646.firstLine ~= p444.state.renderFirstLine or v646.lastLine ~= p444.state.renderLastLine then
            p444:setState({
                renderFirstLine = v646.firstLine,
                renderLastLine = v646.lastLine
            })
        end
    end
end

do
    function v40.scheduleCaretReveal(p446, p447, p448, p449) -- line: 5294
        -- upvalues: RunService (copy)
        p446.pendingCaretReveal = {
            scriptId = p447,
            revision = p448,
            offset = p449
        }

        if p446.pendingCaretRevealScheduled then
            return nil
        end

        p446.pendingCaretRevealScheduled = true
        task.spawn(function() -- line: 5304
            -- upvalues: p446 (copy), RunService (copy)
            RunService.Heartbeat:Wait()
            p446.pendingCaretRevealScheduled = false
            p446:flushPendingCaretReveal()
        end)
    end
end

do
    function v40.flushPendingCaretReveal(p450) -- line: 5310
        local pendingCaretReveal = p450.pendingCaretReveal

        if pendingCaretReveal ~= nil then
            if not p450.mounted or pendingCaretReveal.scriptId ~= p450.props.scriptId then
                p450.pendingCaretReveal = nil
            else
                if pendingCaretReveal.revision == p450.state.revision then
                    local v647 = p450.scrollingFrameRef:getValue()

                    if not v647 or v647.AbsoluteSize.X <= 0 or v647.AbsoluteSize.Y <= 0 then
                        return nil
                    end

                    local v648 = p450.document:clampOffset(pendingCaretReveal.offset)
                    local v649 = p450.document:offsetToPosition(v648)
                    local v650 = 8 + p450:measureSourceWidth(p450.document:getLineStartOffset(v649.line), v648) + p450:getCharacterWidth()
                    local v651 = v649.line * p450:getLineHeight()

                    if v647.AbsoluteCanvasSize.X + 0.5 < v650 or v647.AbsoluteCanvasSize.Y + 0.5 < v651 then
                        return nil
                    end

                    p450.pendingCaretReveal = nil
                    p450:revealOffset(v648)

                    return
                end

                if pendingCaretReveal.revision < p450.state.revision then
                    p450.pendingCaretReveal = nil
                end
            end
        end

        return nil
    end
end

do
    function v40.getRevealOffsetTarget(p451, p452) -- line: 5340
        local v652 = p451.scrollingFrameRef:getValue()
        local v653, v654, v655, v656, v657, X, Y

        if not v652 or v652.AbsoluteSize.X <= 0 or v652.AbsoluteSize.Y <= 0 then
            return nil
        else
            local v659 = p451.document:offsetToPosition(p452)
            local v660 = p451.document:getLineStartOffset(v659.line)

            v653 = p451:getLineHeight()
            v654 = 8 + p451:measureSourceWidth(v660, p452)
            v655 = (v659.line - 1) * v653
            v656 = math.min(48, v652.AbsoluteSize.X / 4)
            v657 = p451:getCaretRevealVerticalPadding(v652.AbsoluteSize.Y)
            X = v652.CanvasPosition.X
            Y = v652.CanvasPosition.Y

            if v654 < X + v656 then
                X = math.max(0, v654 - v656)
            end
        end

        if X + v652.AbsoluteSize.X - v656 < v654 then
            X = v654 - v652.AbsoluteSize.X + v656
        end

        if v655 < Y + v657 then
            Y = math.max(0, v655 - v657)
        end

        if v655 + v653 > Y + v652.AbsoluteSize.Y - v657 then
            Y = v655 + v653 - v652.AbsoluteSize.Y + v657
        end

        local v665 = math.max(0, v652.AbsoluteCanvasSize.X - v652.AbsoluteSize.X)
        local v667 = math.max(0, v652.AbsoluteCanvasSize.Y - v652.AbsoluteSize.Y)

        return Vector2.new(math.clamp(X, 0, v665), (math.clamp(Y, 0, v667)))
    end
end

do
    function v40.revealOffset(p453, p454) -- line: 5370
        p453:cancelCollaborationScroll()

        local v668 = p453.scrollingFrameRef:getValue()
        local v669 = p453:getRevealOffsetTarget(p454)

        if not (v668 and v669) then
            return nil
        end

        if v669 ~= v668.CanvasPosition then
            v668.CanvasPosition = v669
        end
    end
end

do
    function v40.cancelCollaborationScroll(p455) -- line: 5381
        p455.collaborationScrollTarget = nil
        p455.collaborationScrollPresenceSuppressedUntil = 0
    end
end

do
    function v40.setCollaborationScrollTarget(p456, p457) -- line: 5385
        local v670 = p456.scrollingFrameRef:getValue()

        if not v670 then
            return nil
        end

        p456.scrollingFramePresenceUpdatePending = false

        if (p457 - v670.CanvasPosition).Magnitude <= 0.5 then
            p456.collaborationScrollTarget = nil
            p456.collaborationScrollPresenceSuppressedUntil = os.clock() + 0.1
            p456.applyingCollaborationScroll = true
            v670.CanvasPosition = p457
            p456.applyingCollaborationScroll = false

            return nil
        end

        p456.collaborationScrollTarget = p457
    end
end

do
    function v40.updateCollaborationScroll(p458, p459) -- line: 5403
        local v671 = p458.scrollingFrameRef:getValue()
        local collaborationScrollTarget = p458.collaborationScrollTarget
        local v672

        if not v671 or not collaborationScrollTarget or v671.AbsoluteSize.X <= 0 or v671.AbsoluteSize.Y <= 0 then
            return nil
        else
            local v675 = math.max(0, v671.AbsoluteCanvasSize.X - v671.AbsoluteSize.X)
            local v677 = math.max(0, v671.AbsoluteCanvasSize.Y - v671.AbsoluteSize.Y)

            v672 = Vector2.new(math.clamp(collaborationScrollTarget.X, 0, v675), (math.clamp(collaborationScrollTarget.Y, 0, v677)))

            local CanvasPosition = v671.CanvasPosition

            if (v672 - CanvasPosition).Magnitude > 0.5 then
                v672 = CanvasPosition:Lerp(v672, 1 - math.exp(math.min(p459, 0.1) * -18))
            else
                p458.collaborationScrollTarget = nil
            end
        end

        p458.collaborationScrollPresenceSuppressedUntil = os.clock() + 0.1
        p458.applyingCollaborationScroll = true
        v671.CanvasPosition = v672
        p458.applyingCollaborationScroll = false
    end
end

do
    function v40.revealCollaborationPosition(p460, p461, p462, p463) -- line: 5426
        if not p460.collaborationRevealReady then
            return false
        end

        local v680 = p460.document:offsetToPosition(p461)
        local v681 = v680.line * p460:getLineHeight()

        if p462 then
            local v682 = p460.scrollingFrameRef:getValue()

            if not v682 or v682.AbsoluteSize.Y <= 0 or v682.AbsoluteCanvasSize.Y + 1 < v681 then
                return false
            end

            local line = v680.line
            local v684 = math.max(0, v682.AbsoluteCanvasSize.Y - v682.AbsoluteSize.Y)
            local v686 = math.clamp((line - 1 + math.clamp(p463, 0, 0.999999)) * p460:getLineHeight(), 0, v684)

            p460:setCollaborationScrollTarget((Vector2.new(v682.CanvasPosition.X, v686)))
        else
            local v687 = p460.scrollingFrameRef:getValue()

            if not v687 or v687.AbsoluteSize.X <= 0 or v687.AbsoluteSize.Y <= 0 then
                return false
            end

            local v688 = 8 + p460:measureSourceWidth(p460.document:getLineStartOffset(v680.line), p461)

            if v687.AbsoluteCanvasSize.Y + 1 < v681 or v687.AbsoluteCanvasSize.X + 1 < v688 then
                return false
            end

            local v689 = p460:getRevealOffsetTarget(p461)

            if not v689 then
                return false
            end

            p460:setCollaborationScrollTarget(v689)
        end

        return true
    end
end

do
    function v40.measureMaxLineWidth(p464, p465, p466) -- line: 5463
        -- upvalues: MAX_HIGHLIGHT_SEGMENT_BYTES (copy), sliceByOffset (copy)
        return (math.ceil(math.max(if p465.widestLineEndOffset - p465.widestLineStartOffset <= MAX_HIGHLIGHT_SEGMENT_BYTES then p464:measureTextWidth(sliceByOffset(p465.source, p465.widestLineStartOffset, p465.widestLineEndOffset), p466) else 0, p465.maxLineCharacterCount * p464:getCharacterAdvance(p466)) + 48))
    end
end

do
    function v40.getCharacterWidth(p467, p468) -- line: 5470
        -- upvalues: TextService (copy)
        local v693 = if p468 == nil then p467.state.textSize else p468
        local v694 = p467.characterWidthCache[v693]

        if v694 ~= nil then
            return v694
        end

        local X = TextService:GetTextSize("M", v693, Enum.Font.RobotoMono, Vector2.new(100, p467:getLineHeight(v693))).X

        p467.characterWidthCache[v693] = X

        return X
    end
end

do
    function v40.getCharacterAdvance(p469, p470) -- line: 5486
        -- upvalues: TextService (copy)
        local v695 = if p470 == nil then p469.state.textSize else p470
        local v696 = p469.characterAdvanceCache[v695]

        if v696 ~= nil then
            return v696
        end

        local v697 = TextService:GetTextSize(string.rep("M", 256), v695, Enum.Font.RobotoMono, Vector2.new(1E+05, p469:getLineHeight(v695))).X / 256

        p469.characterAdvanceCache[v695] = v697

        return v697
    end
end

do
    function v40.getCaretRevealVerticalPadding(p471, p472) -- line: 5503
        local v698 = p471:getLineHeight()
        local v699 = v698 * 3

        if v699 * 2 + v698 <= p472 then
            return v699
        end

        return (math.max(0, (p472 - v698 * 3) / 2))
    end
end

do
    function v40.getGutterWidth(p473) -- line: 5513
        return (math.max(52, #tostring(p473.document:getLineCount()) * p473:getCharacterWidth() + 22))
    end
end

do
    function v40.measureUiTextWidth(p474, p475, p476, p477, p478) -- line: 5517
        -- upvalues: TextService (copy)
        local v705 = tostring(p477.Value) .. ":" .. tostring(p476) .. ":" .. tostring(p478.X) .. ":" .. tostring(p478.Y) .. ":" .. p475
        local v706 = p474.uiTextWidthCache[v705]

        if v706 ~= nil then
            return v706
        end

        local X2 = TextService:GetTextSize(p475, p476, p477, p478).X
        local n8 = 0

        for _ in p474.uiTextWidthCache do
            n8 += 1
        end

        if n8 >= 128 then
            for v707 in p474.uiTextWidthCache do
                p474.uiTextWidthCache[v707] = nil
                break
            end
        end

        p474.uiTextWidthCache[v705] = X2

        return X2
    end
end

do
    function v40.measureTextWidth(p479, p480, p481, p482) -- line: 5539
        -- upvalues: TextService (copy), MAX_HIGHLIGHT_SEGMENT_BYTES (copy)
        local v708 = if p481 == nil then p479.state.textSize else p481
        local v709 = (p482 == nil or p482) and #p480 <= MAX_HIGHLIGHT_SEGMENT_BYTES and #p480 <= 512000
        local v710 = if v709 then p479.textWidthCache[v708] else nil
        local v711 = if v710 == nil then v710 else v710[p480]

        if v711 ~= nil then
            return v711
        end

        local v712 = string.gsub(p480, "\t", "    ")
        local v713

        if #v712 <= MAX_HIGHLIGHT_SEGMENT_BYTES then
            v713 = TextService:GetTextSize(v712, v708, Enum.Font.RobotoMono, Vector2.new(1E+05, p479:getLineHeight(v708))).X
        else
            local v714 = utf8.len(v712)

            if type(v714) ~= "number" then
                v714 = #v712
            end

            v713 = v714 * p479:getCharacterAdvance(v708)
        end

        if v709 then
            while true do
                if p479.textWidthCacheEntryCount >= 4096 or p479.textWidthCacheByteCount + #p480 > 512000 then
                    local v715 = false
                    local v716 = false

                    for v717, v718 in p479.textWidthCache do
                        for v719 in v718 do
                            v718[v719] = nil
                            p479.textWidthCacheEntryCount -= 1
                            p479.textWidthCacheByteCount -= #v719

                            if next(v718) == nil then
                                p479.textWidthCache[v717] = nil
                            end

                            v715 = true
                            break
                        end

                        if v715 then
                            v716 = v715
                            break
                        end

                        v716 = v715
                    end

                    if v716 then
                        continue
                    end
                end

                break
            end

            if v710 == nil or p479.textWidthCache[v708] ~= v710 then
                v710 = {}
                p479.textWidthCache[v708] = v710
            end

            v710[p480] = v713
            p479.textWidthCacheEntryCount += 1
            p479.textWidthCacheByteCount += #p480
        end

        return v713
    end
end

do
    function v40.measureSourceWidth(p483, p484, p485) -- line: 5618
        -- upvalues: sliceByOffset (copy)
        return p483:measureTextWidth(sliceByOffset(p483.state.text, p484, p485), p483.state.textSize)
    end
end

do
    function v40.applyEdit(p486, p487, p488, p489, p490) -- line: 5621
        -- upvalues: DeviceUtil (copy)
        local v720 = if p489 == nil then p488 else p489
        local v721 = p490 == nil or p490

        if not p486:canMutateDocument() then
            return p486.state.revision
        end

        local v722 = p486.props.textBoxRef:getValue()

        if not v722 then
            return p486.state.revision
        end

        if p486:isLeakedNativeWindowText(p487) then
            p486:loadTextBox(p486.state.text, p486.state.cursorOffset, p486.state.selectionStartOffset, p486:getNativeWindowHint(p486.state.text))

            return p486.state.revision
        end

        p486:setWindow(v722, p487, v720, p488, p486:getNativeWindowHint(p487))

        local v723 = p486:handleTextChanged(p487, "isolated", nil, {
            cursorOffset = v720,
            selectionStartOffset = p488
        })

        if v721 and not v722:IsFocused() then
            v722:CaptureFocus()

            if DeviceUtil.isMobileControls() then
                local state = p486.state
                local text, cursorOffset, selectionStartOffset = state.text, state.cursorOffset, state.selectionStartOffset

                p486:syncNativeSelection(v722, cursorOffset, selectionStartOffset)

                if cursorOffset == selectionStartOffset then
                    p486:holdTouchCaret(v722, text, cursorOffset)
                end
            end
        end

        return v723
    end
end

do
    function v40.applyIndent(p491, p492) -- line: 5661
        -- upvalues: indentLines (copy), outdentLines (copy), SCRIPT_INDENT (copy), sliceByOffset (copy)
        if not p491:canMutateDocument() then
            return nil
        end

        local cursorOffset, selectionStartOffset = p491.state.cursorOffset, p491.state.selectionStartOffset

        if p492 or cursorOffset ~= selectionStartOffset then
            local t70 = {
                startOffset = math.min(cursorOffset, selectionStartOffset),
                endOffset = math.max(cursorOffset, selectionStartOffset)
            }
            local v724 = if p492 then outdentLines(p491.state.text, t70) else indentLines(p491.state.text, t70)

            if cursorOffset < selectionStartOffset then
                p491:applyEdit(v724.source, v724.endOffset, v724.startOffset)
            else
                p491:applyEdit(v724.source, v724.startOffset, v724.endOffset)
            end

            return
        end

        local v725 = p491.document:offsetToPosition(cursorOffset)
        local v726 = p491.document:getLineStartOffset(v725.line)
        local v727 = sliceByOffset(p491.state.text, v726, cursorOffset)
        local v728 = string.split(v727, "\t")
        local n9 = 0
        local n10 = 0
        local v729 = false

        while true do
            if v729 then
                n10 += 1
            else
                v729 = true
            end

            if not (n10 < #v728) then
                break
            end

            local v730 = v728[n10 + 1]
            local v731 = utf8.len(v730)

            if type(v731) ~= "number" then
                v731 = #v730
            end

            n9 += v731

            if n10 < #v728 - 1 then
                n9 += #SCRIPT_INDENT - n9 % #SCRIPT_INDENT
            end
        end

        local v732 = #SCRIPT_INDENT - n9 % #SCRIPT_INDENT

        p491:applyEdit(sliceByOffset(p491.state.text, 0, cursorOffset) .. string.rep(" ", v732) .. sliceByOffset(p491.state.text, cursorOffset), cursorOffset + v732)

        return nil
    end
end

do
    function v40.getActiveCompletion(p493, p494, p495, p496) -- line: 5709
        -- upvalues: getScriptCompletionContext (copy)
        local v733 = if p494 == nil then p493.state.text else p494
        local v734 = if p495 == nil then p493.state.cursorOffset else p495
        local v735 = if p496 == nil then p493.state.selectionStartOffset else p496

        if not p493:canShowIntelliSense(v733, v734, v735) then
            return nil
        end

        local intelliSenseSnapshot = p493.intelliSenseSnapshot

        if (if intelliSenseSnapshot == nil then intelliSenseSnapshot else intelliSenseSnapshot.source) == v733 and intelliSenseSnapshot.cursorOffset == v734 and intelliSenseSnapshot.selectionStartOffset == v735 then
            return intelliSenseSnapshot.completion
        end

        if #v733 > 16384 then
            return nil
        end

        return getScriptCompletionContext(v733, v734, if p493.state.highlightCache.source == v733 then p493.state.highlightCache.tokens else nil, p493.props.autocompleteWorkspace, p493:getCurrentTypeAnalysis(v733))
    end
end

do
    function v40.applyCompletion(p497, _, p499, p500, p501, p502) -- line: 5740
        -- upvalues: sliceByOffset (copy)
        if not p497:canMutateDocument() then
            return false
        end

        local v737 = p500.items[math.clamp(p501, 0, #p500.items - 1) + 1]
        local v738, v739

        if v737.useColon == true and p500.replaceStartOffset > 0 and sliceByOffset(p499, p500.replaceStartOffset - 1, p500.replaceStartOffset) == "." then
            v738 = p500.replaceStartOffset - 1
            v739 = ":"
        else
            v738 = p500.replaceStartOffset
            v739 = ""
        end

        local v740 = v737.callable == true and sliceByOffset(p499, p500.replaceEndOffset, p500.replaceEndOffset + 1) == "("
        local v741 = v739 .. (if v737.callable ~= true or v740 then v737.label else v737.label .. "()")
        local v742 = sliceByOffset(p499, 0, v738) .. v741 .. sliceByOffset(p499, p500.replaceEndOffset)
        local v743 = v738 + #v739 + #v737.label + (if v737.callable == true then 1 else 0)

        if p502 ~= nil then
            p497:applyProtectedKeyEdit(p502, v742, v743)
        else
            p497:applyEdit(v742, v743)
        end

        p497.selectedCompletionIndex = 0
        p497:setState({
            completionIndex = 0,
            completionDismissedSource = v742
        })

        return true
    end
end

do
    function v40.applyProtectedKeyEdit(p503, p504, p505, p506) -- line: 5765
        if not p503:canMutateDocument() then
            return nil
        end

        p504.accepted = {
            source = p505,
            cursorOffset = p506
        }
        p503:applyEdit(p505, p506)
        task.spawn(function() -- line: 5774
            -- upvalues: p503 (copy), p504 (copy), p505 (copy), p506 (copy)
            if not p503:waitForCompletionKeyRelease(p504) then
                return nil
            end

            local v744 = p503.props.textBoxRef:getValue()

            if if v744 == nil then v744 else v744.Parent then
                if p503:mirrorsDocument(v744, p505) then
                    if not v744:IsFocused() then
                        v744:CaptureFocus()
                    end

                    p503:syncNativeSelection(v744, p506)
                else
                    p503:applyEdit(p505, p506)
                end
            end

            p503.completionKeySession = nil
        end)
    end
end

do
    function v40.waitForCompletionKeyRelease(p507, p508) -- line: 5796
        -- upvalues: RunService (copy), UserInputService (copy)
        repeat
            if not UserInputService:IsKeyDown(p508.keyCode) then
                RunService.Heartbeat:Wait()

                return p507.mounted and p507.completionKeySession == p508
            end

            RunService.Heartbeat:Wait()
        until not p507.mounted or p507.completionKeySession ~= p508

        return false
    end
end

do
    function v40.moveCompletionSelection(p509, p510, p511, p512, p513) -- line: 5806
        p509:syncNativeSelection(p510, p511.cursorOffset, p511.selectionStartOffset)
        p509:setCompletionIndex((p509.selectedCompletionIndex + p513 + p512) % p512)
    end
end

do
    function v40.repeatCompletionNavigation(p514, p515, p516, p517) -- line: 5810
        -- upvalues: RunService (copy), UserInputService (copy)
        local v745 = os.clock() + 0.35

        while true do
            if UserInputService:IsKeyDown(p515.keyCode) then
                RunService.Heartbeat:Wait()

                if p514.mounted and p514.completionKeySession == p515 then
                    if not (p515.textBox.Parent and p514:mirrorsDocument(p515.textBox, p516.source)) then
                        p514.completionKeySession = nil

                        return nil
                    end

                    if not (os.clock() < v745) then
                        p514:moveCompletionSelection(p515.textBox, p515, #p516.context.items, p517)
                        v745 = os.clock() + 0.06
                    end

                    continue
                end

                break
            end

            RunService.Heartbeat:Wait()

            if not p514.mounted or p514.completionKeySession ~= p515 then
                return nil
            end

            if p515.textBox.Parent and p514:mirrorsDocument(p515.textBox, p516.source) then
                if not p515.textBox:IsFocused() then
                    p515.textBox:CaptureFocus()
                end

                p514:syncNativeSelection(p515.textBox, p515.cursorOffset, p515.selectionStartOffset)
            end

            p514.completionKeySession = nil

            return
        end

        return nil
    end
end

do
    function v40.handleCompletionKey(p518, p519, p520) -- line: 5839
        if p520 ~= Enum.KeyCode.Tab and p520 ~= Enum.KeyCode.Up and p520 ~= Enum.KeyCode.Down then
            return false
        end

        if not p518:canMutateDocument() then
            return true
        end

        local completionKeySession = p518.completionKeySession

        if completionKeySession ~= nil then
            completionKeySession = completionKeySession.keyCode
        end

        if completionKeySession == p520 and p518.completionKeySession.textBox == p519 then
            return true
        end

        local v746 = p520 == Enum.KeyCode.Up or p520 == Enum.KeyCode.Down
        local v747 = p518:readNativeSelection(p519, true)
        local v748 = if v747 == nil then v747 else v747.cursorOffset

        if v748 == nil then
            v748 = p518.nativeWindow.start
        end

        if v747 ~= nil then
            v747 = v747.selectionStartOffset
        end

        if v747 == nil then
            v747 = v748
        end

        local completionSnapshot = p518.completionSnapshot
        local v749, v750

        if completionSnapshot ~= nil then
            local v751 = p518:mirrorsDocument(p519, completionSnapshot.source)

            if v751 then
                v749 = #completionSnapshot.context.items == 0
                v750 = not v749
            else
                v750 = v751
            end
        else
            v750 = false
        end

        local v752, v753

        if v750 then
            v752 = completionSnapshot
            v753 = true
        elseif completionSnapshot ~= nil then
            if not p518:mirrorsDocument(p519, completionSnapshot.source) or completionSnapshot.cursorOffset ~= v748 or completionSnapshot.selectionStartOffset ~= v747 or #completionSnapshot.context.items == 0 then
                v753 = false
            else
                v752 = completionSnapshot
                v753 = true
            end
        else
            v753 = false
        end

        if not v753 then
            v752 = p518:createCompletionSnapshot(p519, v748, v747)
            p518.completionSnapshot = v752
        end

        if v752 == nil then
            return false
        end

        if v746 then
            local v754 = if p520 == Enum.KeyCode.Up then -1 else 1
            local t71 = {
                keyCode = p520,
                textBox = p519,
                cursorOffset = v752.cursorOffset,
                selectionStartOffset = v752.selectionStartOffset
            }

            p518.completionKeySession = t71
            p518:moveCompletionSelection(p519, t71, #v752.context.items, v754)

            local spawn = task.spawn
            local v755 = v752

            spawn(function() -- line: 5897
                -- upvalues: p518 (copy), t71 (copy), v754 (copy), v755 (copy)
                return p518:repeatCompletionNavigation(t71, v755, v754)
            end)

            return true
        end

        local t72 = {
            keyCode = p520,
            textBox = p519,
            cursorOffset = v752.cursorOffset,
            selectionStartOffset = v752.selectionStartOffset
        }

        p518.completionKeySession = t72

        return p518:applyCompletion(p519, v752.source, v752.context, v752.selectedIndex, t72)
    end
end

do
    function v40.createCompletionSnapshot(p521, p522, p523, p524) -- line: 5911
        local Text = p522.Text
        local v756 = if Text == p521.textBoxText then p521.nativeWindow.docText else p521:composeNativeText(Text)
        local v757 = p521:getActiveCompletion(v756, p523, p524)

        return if v757 ~= nil and #v757.items ~= 0 then {
            source = v756,
            cursorOffset = p523,
            selectionStartOffset = p524,
            context = v757,
            selectedIndex = math.clamp(p521.selectedCompletionIndex, 0, #v757.items - 1)
        } else nil
    end
end

do
    function v40.getSingleCharacterReplacement(_, p526) -- line: 5927
        return if p526 ~= nil and #p526.insertedText == 1 then {
            character = p526.insertedText,
            startOffset = p526.oldStartOffset,
            endOffset = p526.oldEndOffset
        } else nil
    end
end

do
    function v40.getNewlyCompletedClosingLineOutdent(p527, p528, p529, p530, p531) -- line: 5937
        -- upvalues: beginsWithScriptClosingToken (copy), outdentClosingLine (copy), sliceByOffset (copy), t7 (copy)
        local v759 = p527:getSingleCharacterReplacement(p531)

        if v759 == nil or v759.startOffset ~= v759.endOffset or t7[v759.character] == nil then
            return nil
        end

        if p528 == p527.document.source then
            local line = p527.document:offsetToPosition(v759.startOffset).line
            local v760 = p527.document:getLineStartOffset(line)
            local v761 = p527.document:getLineEndOffset(line)

            if not beginsWithScriptClosingToken((sliceByOffset(p529, v760, v761 + (#p529 - #p528)))) or beginsWithScriptClosingToken((sliceByOffset(p528, v760, v761))) then
                return nil
            end

            local v765 = outdentClosingLine(p529, p530)

            return if v765 ~= nil and not p527:isInsideLiteral(p528, v759.startOffset) then v765 else nil
        end

        local v766 = outdentClosingLine(p529, p530)

        return if v766 ~= nil and outdentClosingLine(p528, v759.startOffset) == nil and not p527:isInsideLiteral(p528, v759.startOffset) then v766 else nil
    end
end

do
    function v40.isInsideLiteral(p532, p533, p534) -- line: 5971
        -- upvalues: isInsideScriptLiteral (copy)
        local highlightCache = p532.state.highlightCache

        return isInsideScriptLiteral(p533, p534, if highlightCache.source == p533 then highlightCache.tokens else nil)
    end
end

do
    function v40.isEscapedCharacter(_, p536, p537) -- line: 5975
        -- upvalues: sliceByOffset (copy)
        local v767 = 0
        local v768 = p537 - 1
        local v769 = false

        while true do
            if v769 then
                v768 -= 1
            else
                v769 = true
            end

            if v768 >= 0 and sliceByOffset(p536, v768, v768 + 1) == "\\" then
                v767 += 1
                continue
            end

            break
        end

        return v767 % 2 == 1
    end
end

do
    function v40.getAutoClosingPairEdit(p538, p539, p540) -- line: 5994
        -- upvalues: UserInputService (copy), sliceByOffset (copy), t4 (copy), t5 (copy), t6 (copy)
        if UserInputService:IsKeyDown(Enum.KeyCode.Backspace) or UserInputService:IsKeyDown(Enum.KeyCode.Delete) then
            return nil
        end

        local v770 = p538:getSingleCharacterReplacement(p540)

        if v770 == nil then
            return nil
        end

        local character, startOffset, endOffset = v770.character, v770.startOffset, v770.endOffset
        local v771 = t4[character]

        if v771 == nil and t5[character] == nil then
            return nil
        end

        local v772 = p538:isInsideLiteral(p539, startOffset)

        if startOffset == endOffset and t5[character] ~= nil and sliceByOffset(p539, startOffset, startOffset + 1) == character then
            local v773 = if t6[character] ~= nil then v772 and not p538:isEscapedCharacter(p539, startOffset) and not p538:isInsideLiteral(p539, startOffset + 1) else not v772

            if v773 then
                return {
                    source = p539,
                    startOffset = startOffset + 1,
                    endOffset = startOffset + 1
                }
            end
        end

        if v771 == nil or v772 then
            return nil
        end

        local v774 = sliceByOffset(p539, startOffset, startOffset + 1)

        if character == "(" and startOffset == endOffset and v774 ~= "" and v774 ~= "\n" or startOffset == endOffset and t6[character] ~= nil and p538:isEscapedCharacter(p539, startOffset) then
            return nil
        end

        local v775 = sliceByOffset(p539, startOffset, endOffset)
        local v776 = sliceByOffset(p539, 0, startOffset) .. character .. v775 .. v771 .. sliceByOffset(p539, endOffset)
        local v777 = startOffset + 1

        return {
            source = v776,
            startOffset = v777,
            endOffset = v777 + #v775
        }
    end
end

do
    function v40.getAutoClosingPairDeletionEdit(p541, p542, p543, p544) -- line: 6037
        -- upvalues: sliceByOffset (copy), t4 (copy)
        if p544 == nil or p544.insertedText ~= "" or p544.oldEndOffset ~= p544.oldStartOffset + 1 then
            return nil
        end

        local oldStartOffset = p544.oldStartOffset

        if p541.state.cursorOffset == p541.state.selectionStartOffset then
            local v779 = t4[sliceByOffset(p542, oldStartOffset, oldStartOffset + 1)]

            if v779 ~= nil and sliceByOffset(p542, oldStartOffset + 1, oldStartOffset + 2) == v779 and sliceByOffset(p543, oldStartOffset, oldStartOffset + 1) == v779 then
                return if not p541:isInsideLiteral(p542, oldStartOffset) then {
                    source = sliceByOffset(p543, 0, oldStartOffset) .. sliceByOffset(p543, oldStartOffset + 1),
                    startOffset = oldStartOffset,
                    endOffset = oldStartOffset
                } else nil
            end
        end

        return nil
    end
end

do
    function v40.getAutoIndentedNewline(_, p546, p547) -- line: 6059
        -- upvalues: insertAutoIndentedNewline (copy)
        if (if p547 == nil then p547 else p547.insertedText) == "\n" then
            return insertAutoIndentedNewline(p546, p547.oldStartOffset, p547.oldEndOffset)
        end

        return nil
    end
end

do
    function v40.formatDocumentIndentation(p548) -- line: 6069
        -- upvalues: DeviceUtil (copy), formatScriptIndentation (copy)
        local text = p548.state.text

        if not p548:canMutateDocument() then
            return {
                changed = false,
                source = text,
                revision = p548.state.revision
            }
        end

        local v780 = formatScriptIndentation(text, {
            startOffset = math.min(p548.state.cursorOffset, p548.state.selectionStartOffset),
            endOffset = math.max(p548.state.cursorOffset, p548.state.selectionStartOffset)
        }, if p548.state.highlightCache.source == text then p548.state.highlightCache.tokens else nil)

        if v780.source == text then
            return {
                changed = false,
                source = text,
                revision = p548.state.revision
            }
        end

        return {
            changed = true,
            source = v780.source,
            revision = p548:applyEdit(v780.source, v780.startOffset, v780.endOffset, not DeviceUtil.isMobileControls())
        }
    end
end

do
    function v40.save(p549) -- line: 6095
        if not p549:canMutateDocument() then
            return false
        end

        local v781 = p549:formatDocumentIndentation()

        p549:scheduleValidation(v781.source, v781.revision, true)

        return p549.props.runtime.editScriptContents(p549.props.scriptId, v781.source, v781.revision)
    end
end

do
    function v40.toggleRunning(p550) -- line: 6103
        if p550.props.scriptsRunning then
            p550.props.runtime.setScriptsRunning(false)

            return nil
        end

        if p550.props.collaborationReadOnly then
            if p550.props.collaborationActive then
                p550.props.runtime.setScriptsRunning(false)
            end

            return nil
        end

        local v782 = p550:formatDocumentIndentation()

        p550:scheduleValidation(v782.source, v782.revision, true)
        p550.props.runtime.setScriptsRunning(true)
    end
end

do
    function v40.getMatches(p551) -- line: 6118
        -- upvalues: findLiteralMatches (copy)
        local findCache = p551.findCache

        if (if findCache == nil then findCache else findCache.text) == p551.state.text and findCache.query == p551.state.findQuery and findCache.matchCase == p551.state.matchCase and findCache.wholeWord == p551.state.wholeWord then
            return findCache.matches
        end

        local v783 = findLiteralMatches(p551.state.text, p551.state.findQuery, {
            matchCase = p551.state.matchCase,
            wholeWord = p551.state.wholeWord
        })

        p551.findCache = {
            text = p551.state.text,
            query = p551.state.findQuery,
            matchCase = p551.state.matchCase,
            wholeWord = p551.state.wholeWord,
            matches = v783
        }

        return v783
    end
end

do
    function v40.selectMatch(p552, p553) -- line: 6144
        local v784 = p552:getMatches()

        if #v784 == 0 then
            return nil
        end

        local v785 = (p553 % #v784 + #v784) % #v784

        p552:setState({
            activeMatch = v785
        })
        p552:selectOffsets(v784[v785 + 1].startOffset, v784[v785 + 1].endOffset, false)
    end
end

do
    function v40.selectOffsets(p554, p555, p556, p557) -- line: 6155
        -- upvalues: DeviceUtil (copy)
        local v786 = p557 == nil or p557
        local v787 = p554.props.textBoxRef:getValue()

        p554:endHistoryTransaction()

        if v787 then
            if v786 and not DeviceUtil.isMobileControls() then
                v787:CaptureFocus()
            end

            p554:syncNativeSelection(v787, p556, p555)
        end

        p554:setState({
            cursorOffset = p556,
            selectionStartOffset = p555
        })
        p554:scrollToLine(p554.document:offsetToPosition(p555).line)
    end
end

do
    function v40.replaceCurrent(p558) -- line: 6175
        -- upvalues: DeviceUtil (copy), findLiteralMatches (copy), replaceMatch (copy)
        if not p558:canMutateDocument() then
            return nil
        end

        local v788 = p558:getMatches()

        if #v788 == 0 then
            return nil
        end

        local v790 = math.clamp(p558.state.activeMatch, 0, #v788 - 1)
        local v791 = v788[v790 + 1]

        if not v791 then
            return nil
        end

        local v792 = replaceMatch(p558.state.text, v791, p558.state.replacement)

        if not v792.selection then
            return nil
        end

        local v793 = findLiteralMatches(v792.source, p558.state.findQuery, {
            matchCase = p558.state.matchCase,
            wholeWord = p558.state.wholeWord
        })

        p558:applyEdit(v792.source, v792.selection.startOffset, v792.selection.endOffset, not DeviceUtil.isMobileControls())
        p558:setState({
            activeMatch = math.clamp(v790, 0, (math.max(0, #v793 - 1)))
        })
    end
end

do
    function v40.replaceAll(p559) -- line: 6201
        -- upvalues: DeviceUtil (copy), replaceAllLiteral (copy)
        if not p559:canMutateDocument() then
            return nil
        end

        local v796 = replaceAllLiteral(p559.state.text, p559.state.findQuery, p559.state.replacement, {
            matchCase = p559.state.matchCase,
            wholeWord = p559.state.wholeWord
        })

        if v796.replacementCount == 0 then
            return nil
        end

        p559:applyEdit(v796.source, 0, 0, not DeviceUtil.isMobileControls())
        p559:setState({
            activeMatch = 0
        })
    end
end

do
    function v40.scrollToLine(p560, p561) -- line: 6217
        local document = p560.document
        local v798 = math.clamp(math.floor(p561), 1, document:getLineCount())
        local v799 = p560.scrollingFrameRef:getValue()

        if v799 then
            local v803 = math.max(0, (v798 - 1) * p560:getLineHeight() - math.max(0, v799.AbsoluteSize.Y / 2))

            v799.CanvasPosition = Vector2.new(v799.CanvasPosition.X, v803)
        end

        p560:updateVisibleRange(document)
    end
end

do
    function v40.scrollToCanvasPosition(p562, p563) -- line: 6227
        local v804 = p562.scrollingFrameRef:getValue()

        if v804 then
            local v807 = math.clamp(p563, 0, (math.max(0, v804.AbsoluteCanvasSize.Y - v804.AbsoluteSize.Y)))

            v804.CanvasPosition = Vector2.new(v804.CanvasPosition.X, v807)
        end

        p562:updateVisibleRange(p562.document)
    end
end

do
    function v40.selectSourceLine(p564, p565) -- line: 6236
        local v809 = math.clamp(math.floor(p565), 1, p564.document:getLineCount())
        local v810 = p564.document:getLineStartOffset(v809)

        p564:selectOffsets(v810, v810)
    end
end

do
    function v40.goToLine(p566) -- line: 6241
        local v811 = tonumber(p566.state.goToLineText)

        if v811 == nil then
            return nil
        end

        local v812 = p566.document:positionToOffset(v811, 1)

        p566:setState({
            goToLineOpen = false
        })
        task.defer(function() -- line: 6251
            -- upvalues: p566 (copy), v812 (copy)
            return p566:selectOffsets(v812, v812)
        end)
    end
end

do
    function v40.selectDiagnostic(p567, p568) -- line: 6255
        local document = p567.document

        p567:selectOffsets(document:positionToOffset(p568.startLine, p568.startColumn), (document:positionToOffset(p568.endLine, p568.endColumn + 1)))
    end
end

do
    function v40.focusPendingRunDiagnostic(p569) -- line: 6261
        local v813 = p569.props.runtime.consumeRunDiagnostic(p569.props.scriptId)

        if not v813 then
            return nil
        end

        p569.props.onShowProblems()
        p569:selectDiagnostic(v813)
    end
end

do
    function v40.renderHighlightedRows(p570, p571) -- line: 6269
        -- upvalues: src (copy), ScriptEditorHighlightedLine (copy)
        local v814 = p570:getDiagnosticsByLine()
        local v815 = p570:getLineHeight()
        local v816 = math.max(p570.state.maxLineWidth, p570.state.viewportSize.X)
        local textSize, v817, renderLastLine = p570.state.textSize, p570.state.renderFirstLine, p570.state.renderLastLine
        local v819 = math.max(1, renderLastLine - v817 + 1)
        local highlightedRowCache = p570.highlightedRowCache
        local t76 = {}
        local t77 = {}
        local v820 = false

        while true do
            if v820 then
                v817 += 1
            else
                v820 = true
            end

            if not (v817 <= renderLastLine) then
                break
            end

            local v821 = if p570.state.highlightCache.source == p570.state.text then p570.state.highlightCache.lines[v817 - 1 + 1] elseif p570.state.immediateHighlightSource == p570.state.text then p570.state.immediateHighlightLines[v817] else nil
            local v822 = v814[v817]
            local v823 = highlightedRowCache[v817]
            local v824, v825

            if v823 ~= nil then
                if v823.document == p571 and v823.segments == v821 and v823.diagnostics == v822 and v823.textSize == textSize and v823.lineHeight == v815 and v823.rowWidth == v816 then
                    v824 = v823
                    v825 = true
                else
                    v825 = false
                end
            else
                v825 = false
            end

            if not v825 then
                v824 = {
                    document = p571,
                    segments = v821,
                    diagnostics = v822,
                    textSize = textSize,
                    lineHeight = v815,
                    rowWidth = v816
                }

                local createElement = src.createElement
                local t78 = {
                    line = v817
                }
                local v826 = p571:getLine(v817)

                t78.lineText = if string.find(v826, "\r", 1, true) ~= nil then string.gsub(v826, "\r", "") else v826
                t78.segments = if v821 == nil then nil else p570:getDisplaySegments(v821)
                t78.diagnostics = v822
                t78.textSize = textSize
                t78.lineHeight = v815
                t78.rowWidth = v816
                t78.measureTextWidth = p570.measureLineTextWidth
                v824.element = createElement(ScriptEditorHighlightedLine, t78)
            end

            t76[v817] = v824
            t77["Row-" .. tostring(v817 % v819)] = v824.element
        end

        p570.highlightedRowCache = t76

        local t79 = {}
        local _ = #t79

        for v828, v829 in t77 do
            t79[v828] = v829
        end

        return src.createFragment(t79)
    end
end

do
    function v40.getDisplaySegments(p572, p573) -- line: 6347
        local v830 = p572.displaySegmentsCache[p573]

        if v830 == nil then
            local function v831(p574) -- line: 6353
                return string.find(p574.sourceText, "\r", 1, true) ~= nil
            end

            local v832 = false

            for v833, v834 in p573 do
                local _ = v833 - 1

                if v831(v834) then
                    v832 = true
                    break
                end
            end

            if v832 then
                local function v835(p575) -- line: 6368
                    local sourceText = p575.sourceText

                    if string.find(sourceText, "\r", 1, true) ~= nil then
                        sourceText = string.gsub(sourceText, "\r", "")
                    end

                    local t80 = {}

                    t80.sourceText = sourceText

                    local richText = p575.richText

                    t80.richText = if string.find(richText, "\r", 1, true) ~= nil then string.gsub(richText, "\r", "") else richText

                    return t80
                end

                v830 = table.create(#p573)

                for v837, v838 in p573 do
                    local _ = v837 - 1
                    local sourceText = v838.sourceText

                    if string.find(sourceText, "\r", 1, true) ~= nil then
                        sourceText = string.gsub(sourceText, "\r", "")
                    end

                    local t81 = {}

                    t81.sourceText = sourceText

                    local richText = v838.richText

                    t81.richText = if string.find(richText, "\r", 1, true) ~= nil then string.gsub(richText, "\r", "") else richText
                    v830[v837] = t81
                end
            else
                v830 = p573
            end

            p572.displaySegmentsCache[p573] = v830
        end

        return v830
    end
end

do
    function v40.renderGutterRows(p576) -- line: 6392
        -- upvalues: src (copy), ScriptEditorGutterLine (copy)
        local v839 = p576:getDiagnosticsByLine()
        local v840 = p576:getGutterWidth()
        local line = p576.document:offsetToPosition(p576.state.cursorOffset).line
        local v841 = p576:getLineHeight()
        local textSize, v842, renderLastLine = p576.state.textSize, p576.state.renderFirstLine, p576.state.renderLastLine
        local v844 = math.max(1, renderLastLine - v842 + 1)
        local gutterRowCache = p576.gutterRowCache
        local t82 = {}
        local t83 = {}
        local v845 = false

        while true do
            if v845 then
                v842 += 1
            else
                v845 = true
            end

            if not (v842 <= renderLastLine) then
                break
            end

            local v846 = v839[v842]
            local v847 = v842 == line
            local v848 = gutterRowCache[v842]
            local v849, v850

            if v848 ~= nil then
                if v848.diagnostics == v846 and v848.isActive == v847 and v848.gutterWidth == v840 and v848.textSize == textSize and v848.lineHeight == v841 then
                    v849 = v848
                    v850 = true
                else
                    v850 = false
                end
            else
                v850 = false
            end

            if not v850 then
                v849 = {
                    diagnostics = v846,
                    isActive = v847,
                    gutterWidth = v840,
                    textSize = textSize,
                    lineHeight = v841,
                    element = src.createElement(ScriptEditorGutterLine, {
                        line = v842,
                        diagnostics = v846,
                        isActive = v847,
                        gutterWidth = v840,
                        textSize = textSize,
                        lineHeight = v841,
                        onSelect = p576.activateGutterLine
                    })
                }
            end

            t82[v842] = v849
            t83["Gutter-" .. tostring(v842 % v844)] = v849.element
        end

        p576.gutterRowCache = t82

        local t84 = {}
        local _ = #t84

        for v852, v853 in t83 do
            t84[v852] = v853
        end

        return src.createFragment(t84)
    end
end

do
    function v40.renderBracketHighlights(p577, p578) -- line: 6455
        -- upvalues: src (copy), findBracketPairInIndex (copy)
        local t85 = {}

        if p577.state.highlightCache.source == p577.state.text then
            local v854 = findBracketPairInIndex(p577.state.text, p577.state.cursorOffset, p577.state.bracketPairIndex)

            if v854 then
                local t86 = {
                    v854.openOffset,
                    v854.closeOffset
                }

                local function v855(p579, p580) -- line: 6475
                    -- upvalues: p577 (copy), p578 (copy), t85 (copy), src (copy)
                    local v856 = p578:offsetToPosition(p579)
                    local v858 = 8 + p577:measureSourceWidth(p578:getLineStartOffset(v856.line), p579)

                    t85["Bracket-" .. tostring(p580)] = src.createElement("Frame", {
                        BackgroundTransparency = 0.25,
                        BorderSizePixel = 0,
                        ZIndex = 4,
                        Position = UDim2.fromOffset(v858, (v856.line - 1) * p577:getLineHeight()),
                        Size = UDim2.fromOffset(p577:getCharacterWidth(), p577:getLineHeight()),
                        BackgroundColor3 = Color3.fromRGB(78, 89, 135)
                    })
                end

                for v861, v862 in t86 do
                    v855(v862, v861 - 1, t86)
                end

                local t87 = {}
                local _ = #t87

                for v863, v864 in t85 do
                    t87[v863] = v864
                end

                return src.createFragment(t87)
            end

            local t88 = {}
            local _ = #t88

            for v865, v866 in t85 do
                t88[v865] = v866
            end

            return src.createFragment(t88)
        end

        local t89 = {}
        local _ = #t89

        for v867, v868 in t85 do
            t89[v867] = v868
        end

        return src.createFragment(t89)
    end
end

do
    function v40.renderCollaborationOverlays(p581, p582) -- line: 6500
        -- upvalues: src (copy), TextService (copy), getVisibleLineRange (copy), t3 (copy)
        local t90 = {}

        if p581.props.collaborationActive then
            local v869 = getVisibleLineRange(p582:getLineCount(), p581.state.canvasPosition.Y, p581.state.viewportSize.Y, p581:getLineHeight(), 0)

            for v870, v871 in p581.props.collaborationPresences do
                if v870 ~= p581.props.collaborationConnectionId and v871.scriptId == p581.props.scriptId and v871.cursorOffset ~= nil then
                    local v872 = p581.props.collaborationParticipants[v870]

                    if v872 then
                        local v873 = t3[v872.colorIndex % #t3 + 1] or Color3.fromRGB(86, 156, 214)
                        local v874 = p582:clampOffset(v871.cursorOffset)
                        local selectionStartOffset = v871.selectionStartOffset

                        if selectionStartOffset == nil then
                            selectionStartOffset = v874
                        end

                        local v875 = p582:clampOffset(selectionStartOffset)
                        local v876 = math.min(v874, v875)
                        local v877 = math.max(v874, v875)
                        local v878

                        if v876 ~= v877 then
                            local v879 = math.max(p582:offsetToPosition(v876).line, p581.state.renderFirstLine)
                            local line2 = p582:offsetToPosition(v877).line

                            if p582:getLineStartOffset(line2) == v877 then
                                line2 -= 1
                            end

                            local v880 = math.min(line2, p581.state.renderLastLine)
                            local n11 = (-1e999)
                            local v882 = false
                            local v881

                            while true do
                                if v882 then
                                    v879 += 1
                                else
                                    v882 = true
                                end

                                if not (v879 <= v880) then
                                    v878 = v881
                                    break
                                end

                                local v883 = p582:getLineStartOffset(v879)
                                local v884 = p582:getLineEndOffset(v879)
                                local v885 = math.max(v876, v883)
                                local v886 = math.min(v877, v884)
                                local v887 = v884 < v877 and v879 < p582:getLineCount()
                                local v888 = p581:measureSourceWidth(v885, (math.max(v885, v886))) + (if v887 then p581:getCharacterWidth() else 0)
                                local v889 = 8 + p581:measureSourceWidth(v883, v885)

                                t90["CollaboratorSelection-" .. v870 .. "-" .. tostring(v879)] = src.createElement("Frame", {
                                    BackgroundTransparency = 0.72,
                                    BorderSizePixel = 0,
                                    ZIndex = 2,
                                    Position = UDim2.fromOffset(v889, (v879 - 1) * p581:getLineHeight()),
                                    Size = UDim2.fromOffset(math.max(v888, 2), p581:getLineHeight()),
                                    BackgroundColor3 = v873
                                })

                                if v869.firstLine <= v879 and v879 <= v869.lastLine then
                                    local v890 = v889 + math.max(v888, 2)

                                    if n11 <= v890 then
                                        local v891 = 8 + p581:measureSourceWidth(v883, v884)

                                        n11 = v890
                                        v881 = Vector2.new(math.max(v890, v891) + p581:scaleUi(3), (v879 - 1) * p581:getLineHeight())
                                    end
                                end
                            end
                        end

                        local v892 = p582:offsetToPosition(v874)
                        local v893 = v878

                        if v892.line >= p581.state.renderFirstLine and v892.line <= p581.state.renderLastLine then
                            local v894 = p582:getLineStartOffset(v892.line)
                            local v895 = 8 + p581:measureSourceWidth(v894, v874)
                            local v896 = (v892.line - 1) * p581:getLineHeight()

                            t90["CollaboratorCaret-" .. v870] = src.createElement("Frame", {
                                BorderSizePixel = 0,
                                ZIndex = 6,
                                Position = UDim2.fromOffset(v895, v896),
                                Size = UDim2.fromOffset(2, p581:getLineHeight()),
                                BackgroundColor3 = v873
                            })

                            if v876 == v877 and v892.line >= v869.firstLine and v892.line <= v869.lastLine then
                                local v897 = 8 + p581:measureSourceWidth(v894, (p582:getLineEndOffset(v892.line)))

                                v893 = Vector2.new(math.max(v895, v897) + p581:scaleUi(3), v896)
                            end
                        end

                        if v893 ~= nil then
                            local v898 = p581:scaleUiText(10)
                            local v899 = p581:scaleUi(4)
                            local v906 = Vector2.new(math.clamp(math.ceil(TextService:GetTextSize(v872.displayName, v898, Enum.Font.ArialBold, Vector2.new(p581:scaleUi(112), p581:getLineHeight())).X + v899 * 2), p581:scaleUi(32), p581:scaleUi(112)), (math.max(p581:scaleUi(14), v898 + p581:scaleUi(6))))
                            local v908 = v893.Y + math.max(0, (p581:getLineHeight() - v906.Y) / 2)

                            t90["CollaboratorName-" .. v870] = src.createElement("TextLabel", {
                                BackgroundTransparency = 0.08,
                                BorderSizePixel = 0,
                                ZIndex = 7,
                                Position = UDim2.fromOffset(v893.X, v908),
                                Size = UDim2.fromOffset(v906.X, v906.Y),
                                BackgroundColor3 = v873,
                                Text = v872.displayName,
                                TextColor3 = Color3.fromRGB(20, 20, 20),
                                TextSize = v898,
                                Font = Enum.Font.ArialBold,
                                TextXAlignment = Enum.TextXAlignment.Left,
                                TextTruncate = Enum.TextTruncate.AtEnd
                            }, {
                                src.createElement("UIPadding", {
                                    PaddingLeft = UDim.new(0, v899),
                                    PaddingRight = UDim.new(0, v899)
                                })
                            })
                        end
                    end
                end
            end

            local t91 = {}
            local _ = #t91

            for v909, v910 in t90 do
                t91[v909] = v910
            end

            return src.createFragment(t91)
        end

        local t92 = {}
        local _ = #t92

        for v911, v912 in t90 do
            t92[v911] = v912
        end

        return src.createFragment(t92)
    end
end

do
    function v40.hasCollaborationOverlay(p583) -- line: 6633
        if not p583.props.collaborationActive then
            return false
        end

        for v913, v914 in p583.props.collaborationPresences do
            if v913 ~= p583.props.collaborationConnectionId and v914.scriptId == p583.props.scriptId and v914.cursorOffset ~= nil and p583.props.collaborationParticipants[v913] ~= nil then
                return true
            end
        end

        return false
    end
end

do
    function v40.renderSelectionOverlay(p584, p585) -- line: 6644
        -- upvalues: src (copy)
        local t93 = {}

        if p584.state.editorFocused then
            local v915 = math.min(p584.state.cursorOffset, p584.state.selectionStartOffset)
            local v916 = math.max(p584.state.cursorOffset, p584.state.selectionStartOffset)

            if v915 == v916 then
                local v917 = p585:offsetToPosition(v916)

                if v917.line < p584.state.renderFirstLine or v917.line > p584.state.renderLastLine then
                    local t94 = {}
                    local _ = #t94

                    for v918, v919 in t93 do
                        t94[v918] = v919
                    end

                    return src.createFragment(t94)
                end

                local v920 = p585:getLineStartOffset(v917.line)

                t93.Caret = src.createElement("Frame", {
                    BorderSizePixel = 0,
                    ZIndex = 7,
                    Position = UDim2.fromOffset(8 + p584:measureSourceWidth(v920, v916), (v917.line - 1) * p584:getLineHeight()),
                    Size = UDim2.fromOffset(2, p584:getLineHeight()),
                    BackgroundColor3 = Color3.fromRGB(235, 235, 235),
                    BackgroundTransparency = p584.caretTransparency
                })

                local t95 = {}
                local _ = #t95

                for v921, v922 in t93 do
                    t95[v921] = v922
                end

                return src.createFragment(t95)
            end

            local line = p585:offsetToPosition(v915).line
            local line2 = p585:offsetToPosition(v916).line

            if p585:getLineStartOffset(line2) == v916 then
                line2 -= 1
            end

            if not (line2 < p584.state.renderFirstLine) and not (p584.state.renderLastLine < line) then
                local v923 = math.max(line, p584.state.renderFirstLine)
                local v924 = math.min(line2, p584.state.renderLastLine)
                local v925 = false

                while true do
                    if v925 then
                        v923 += 1
                    else
                        v925 = true
                    end

                    if not (v923 <= v924) then
                        break
                    end

                    local v926 = p585:getLineStartOffset(v923)
                    local v927 = p585:getLineEndOffset(v923)
                    local v928 = math.max(v915, v926)
                    local v929 = math.min(v916, v927)
                    local v930 = v927 < v916 and v923 < p585:getLineCount()
                    local v931, v932, v933

                    if v929 < v928 then
                        if v930 then
                            v931 = p584:measureSourceWidth(v928, (math.max(v928, v929)))
                            v932 = p584:getCharacterWidth()
                            v933 = false
                        else
                            v933 = true
                        end
                    else
                        v931 = p584:measureSourceWidth(v928, (math.max(v928, v929)))
                        v932 = if v930 then p584:getCharacterWidth() else 0
                        v933 = false
                    end

                    if not v933 then
                        local v934 = v931 + v932

                        t93["Selection-" .. tostring(v923)] = src.createElement("Frame", {
                            BackgroundTransparency = 0.45,
                            BorderSizePixel = 0,
                            ZIndex = 3,
                            Position = UDim2.fromOffset(8 + p584:measureSourceWidth(v926, v928), (v923 - 1) * p584:getLineHeight()),
                            Size = UDim2.fromOffset(math.max(v934, 2), p584:getLineHeight()),
                            BackgroundColor3 = Color3.fromRGB(65, 105, 180)
                        })
                    end
                end

                local t96 = {}
                local _ = #t96

                for v935, v936 in t93 do
                    t96[v935] = v936
                end

                return src.createFragment(t96)
            end

            local t97 = {}
            local _ = #t97

            for v937, v938 in t93 do
                t97[v937] = v938
            end

            return src.createFragment(t97)
        end

        local t98 = {}
        local _ = #t98

        for v939, v940 in t93 do
            t98[v939] = v940
        end

        return src.createFragment(t98)
    end
end

do
    function v40.renderIdentifierOccurrenceHighlights(p586, p587) -- line: 6738
        -- upvalues: src (copy), getScriptIdentifierOccurrences (copy)
        local t99 = {}

        if p586.state.editorFocused then
            local v941 = p586:getCurrentLintAnalysis()

            if v941 == nil then
                local t100 = {}
                local _ = #t100

                for v942, v943 in t99 do
                    t100[v942] = v943
                end

                return src.createFragment(t100)
            end

            local identifierOccurrenceCache = p586.identifierOccurrenceCache
            local v944 = (if identifierOccurrenceCache == nil then identifierOccurrenceCache else identifierOccurrenceCache.context) == v941 and identifierOccurrenceCache.cursorOffset == p586.state.cursorOffset and identifierOccurrenceCache.selectionStartOffset == p586.state.selectionStartOffset
            local v945

            if v944 then
                if identifierOccurrenceCache.value ~= false then
                    v945 = identifierOccurrenceCache.value
                end
            else
                v945 = getScriptIdentifierOccurrences(v941, p586.state.cursorOffset, p586.state.selectionStartOffset)
                p586.identifierOccurrenceCache = {
                    context = v941,
                    cursorOffset = p586.state.cursorOffset,
                    selectionStartOffset = p586.state.selectionStartOffset,
                    value = v945 ~= nil and v945
                }
            end

            if v945 == nil then
                local t102 = {}
                local _ = #t102

                for v946, v947 in t99 do
                    t102[v946] = v947
                end

                return src.createFragment(t102)
            end

            local v948 = math.min(p586.state.cursorOffset, p586.state.selectionStartOffset)
            local v949 = math.max(p586.state.cursorOffset, p586.state.selectionStartOffset)
            local v950 = p587:getLineStartOffset(p586.state.renderFirstLine)
            local v951 = math.min(p586.state.renderLastLine, p587:getLineCount())
            local v952 = if v951 < p587:getLineCount() then p587:getLineStartOffset(v951 + 1) else #p586.state.text
            local v953 = 0
            local v954 = #v945.ranges

            while v953 < v954 do
                local v956 = math.floor((v953 + v954) / 2)

                if v945.ranges[v956 + 1].endOffset <= v950 then
                    v953 = v956 + 1
                else
                    v954 = v956
                end
            end

            local v957 = false

            repeat
                if v957 then
                    v953 += 1
                else
                    v957 = true
                end

                local v958 = false
                local v959 = false
                local v960 = false
                local v961 = false
                local v962 = false

                if v953 < #v945.ranges then
                    v958 = true
                else
                    v962 = true
                end

                local v963

                if v958 then
                    v963 = v945.ranges[v953 + 1]

                    if v952 <= v963.startOffset then
                        v962 = true
                    else
                        v959 = true
                    end
                end

                v958 = false

                if v959 then
                    if v948 == v949 then
                        v960 = true
                    else
                        v958 = true
                    end
                end

                v959 = false

                if v958 then
                    if v963.startOffset == v948 then
                        v959 = true
                    else
                        v960 = true
                    end
                end

                v958 = false

                if v959 then
                    if v963.endOffset == v949 then
                        v962 = false
                    else
                        v960 = true
                    end
                end

                v959 = false

                local v964, v965, v966

                if v960 then
                    v964 = p587:offsetToPosition(v963.startOffset)
                    v965 = p587:getLineStartOffset(v964.line)

                    if v948 == v949 then
                        v959 = true
                    else
                        v966 = false
                        v958 = true
                    end
                end

                v960 = false

                if v959 then
                    if v963.startOffset <= v948 then
                        v960 = true
                    else
                        v966 = false
                        v958 = true
                    end
                end

                v959 = false

                if v960 then
                    if v948 <= v963.endOffset then
                        v961 = true
                    else
                        v959 = true
                    end
                end

                if v959 then
                    v966 = false
                    v958 = true
                end

                v959 = false

                if v961 then
                    v966 = true
                    v958 = true
                end

                v961 = false

                local v967, createElement, t103

                if v958 then
                    v967 = "IdentifierOccurrence-" .. tostring(v963.startOffset)
                    createElement = src.createElement
                    t103 = {
                        BorderSizePixel = 0,
                        ZIndex = 2,
                        Position = UDim2.fromOffset(8 + p586:measureSourceWidth(v965, v963.startOffset), (v964.line - 1) * p586:getLineHeight())
                    }
                    t103.Size = UDim2.fromOffset(math.max(p586:measureSourceWidth(v963.startOffset, v963.endOffset), 2), p586:getLineHeight())
                    t103.BackgroundColor3 = Color3.fromRGB(82, 98, 140)

                    if v966 then
                        v959 = true
                    else
                        v961 = true
                    end
                end

                v958 = false

                local v969

                if v961 then
                    v969 = 0.68
                    v958 = true
                end

                if v959 then
                    v969 = 0.52
                    v958 = true
                end

                if v958 then
                    t103.BackgroundTransparency = v969
                    v962 = false
                    t99[v967] = createElement("Frame", t103)
                end
            until v962

            local t104 = {}
            local _ = #t104

            for v970, v971 in t99 do
                t104[v970] = v971
            end

            return src.createFragment(t104)
        end

        local t105 = {}
        local _ = #t105

        for v972, v973 in t99 do
            t105[v972] = v973
        end

        return src.createFragment(t105)
    end
end

do
    function v40.renderFindHighlights(p588, p589, p590) -- line: 6848
        -- upvalues: src (copy)
        local t106 = {}

        if p588.state.findQuery ~= "" and #p590 ~= 0 then
            local v974 = p589:getLineStartOffset(p588.state.renderFirstLine)
            local v975 = math.min(p588.state.renderLastLine, p589:getLineCount())
            local v976 = if v975 < p589:getLineCount() then p589:getLineStartOffset(v975 + 1) else #p588.state.text
            local v977 = 0
            local v978 = #p590

            while v977 < v978 do
                local v980 = math.floor((v977 + v978) / 2)

                if p590[v980 + 1].endOffset <= v974 then
                    v977 = v980 + 1
                else
                    v978 = v980
                end
            end

            local v981 = false

            while true do
                if v981 then
                    v977 += 1
                else
                    v981 = true
                end

                local v982, v983, line, v984

                if v977 < #p590 then
                    v982 = p590[v977 + 1]

                    if v976 <= v982.startOffset then
                        v984 = true
                    else
                        v983 = math.max(p589:offsetToPosition(v982.startOffset).line, p588.state.renderFirstLine)
                        line = p589:offsetToPosition(v982.endOffset).line

                        if p589:getLineStartOffset(line) == v982.endOffset then
                            line -= 1
                        end

                        v984 = false
                    end
                else
                    v984 = true
                end

                if v984 then
                    break
                end

                local v985 = math.min(line, v975)
                local v987 = v977 == math.clamp(p588.state.activeMatch, 0, #p590 - 1)
                local v988 = v983
                local v989 = false

                while true do
                    if v989 then
                        v988 += 1
                    else
                        v989 = true
                    end

                    if not (v988 <= v985) then
                        break
                    end

                    local v990 = p589:getLineStartOffset(v988)
                    local v991 = p589:getLineEndOffset(v988)
                    local v992 = math.max(v982.startOffset, v990)
                    local v993 = math.min(v982.endOffset, v991)
                    local v994 = v991 < v982.endOffset and v988 < p589:getLineCount()
                    local v995 = p588:measureSourceWidth(v992, (math.max(v992, v993))) + (if v994 then p588:getCharacterWidth() else 0)

                    t106["Find-" .. tostring(v977) .. "-" .. tostring(v988)] = src.createElement("Frame", {
                        BorderSizePixel = 0,
                        ZIndex = 2,
                        Position = UDim2.fromOffset(8 + p588:measureSourceWidth(v990, v992), (v988 - 1) * p588:getLineHeight()),
                        Size = UDim2.fromOffset(math.max(v995, 2), p588:getLineHeight()),
                        BackgroundColor3 = if v987 then Color3.fromRGB(245, 166, 35) else Color3.fromRGB(201, 172, 70),
                        BackgroundTransparency = v987 and 0.3 or 0.58
                    })
                end
            end

            local t108 = {}
            local _ = #t108

            for v997, v998 in t106 do
                t108[v997] = v998
            end

            return src.createFragment(t108)
        end

        local t109 = {}
        local _ = #t109

        for v999, v1000 in t106 do
            t109[v999] = v1000
        end

        return src.createFragment(t109)
    end
end

do
    function v40.render(p591) -- line: 6933
        -- upvalues: AutoSizedText (copy), Button (copy), CircularSpinner (copy), ColorUtil (copy), TooltipContainer (copy), src (copy), ScriptEditorUtil (copy), Theme (copy), ScriptEditorContextMenu (copy), ScriptEditorDisclosureIcon (copy), getScriptEditorAutocompleteRowHeight (copy), getScriptEditorAutocompleteWidth (copy), SCRIPT_EDITOR_AUTOCOMPLETE_MAX_ITEMS (copy), SCRIPT_EDITOR_AUTOCOMPLETE_ROW_HEIGHT (copy), SCRIPT_EDITOR_AUTOCOMPLETE_WIDTH (copy), ScriptEditorAutocomplete (copy), getScriptEditorDiagnosticTooltipHeight (copy), getScriptEditorDiagnosticTooltipWidth (copy), SCRIPT_EDITOR_DIAGNOSTIC_TOOLTIP_HEIGHT (copy), SCRIPT_EDITOR_DIAGNOSTIC_TOOLTIP_WIDTH (copy), ScriptEditorDiagnosticTooltip (copy), ScriptEditorFindBar (copy), ScriptEditorMinimap (copy), getScriptEditorHoverHeight (copy), getScriptEditorHoverWidth (copy), SCRIPT_EDITOR_HOVER_HEIGHT (copy), SCRIPT_EDITOR_HOVER_WIDTH (copy), ScriptEditorHoverTooltip (copy), getScriptEditorSignatureHeight (copy), getScriptEditorSignatureWidth (copy), SCRIPT_EDITOR_SIGNATURE_HEIGHT (copy), SCRIPT_EDITOR_SIGNATURE_WIDTH (copy), ScriptEditorSignatureHelp (copy), t2 (copy), v14 (copy)
        local document = p591.document
        local uiScale = p591.props.uiScale

        local function v1001(p592) -- line: 6936
            -- upvalues: p591 (copy)
            return p591:scaleUi(p592)
        end

        local v1002 = p591:scaleUi(24)
        local v1003 = p591:scaleUi(24)
        local v1004 = document:offsetToPosition(p591.state.cursorOffset)
        local v1006 = math.abs(p591.state.cursorOffset - p591.state.selectionStartOffset)
        local v1005 = p591:getDiagnosticsData()
        local errorCount, warningCount = v1005.errorCount, v1005.warningCount
        local v1007 = p591:getMatches()
        local collaborationActive = p591.props.collaborationActive and p591.props.collaborationReadOnly and not p591.props.collaborationRecoveryConflict and not p591.props.scriptsRunning
        local bottomPanelHeight = p591.props.bottomPanelHeight
        local v1008 = p591:getGutterWidth()
        local v1009 = p591:scaleUi(104)
        local v1010 = p591:getLineHeight()
        local v1011 = v1010 * 3
        local v1014 = math.max(document:getLineCount() * v1010 + v1011, p591.state.viewportSize.Y)

        v1011 = if p591:hasCollaborationOverlay() then p591:scaleUi(115) else 0

        local v1016 = math.max(p591.state.maxLineWidth + v1011, p591.state.viewportSize.X)

        v1011 = v1002 + (v1004.line - 1) * p591:getLineHeight() - p591.state.canvasPosition.Y

        local v1012 = v1011 + p591:getLineHeight()
        local v1013 = v1002 + p591.state.viewportSize.Y

        v1011 = if v1002 < v1012 and v1011 < v1013 then p591:getCachedIntelliSense() else nil

        local v1015 = if v1011 ~= nil then v1011.completion else v1011

        if v1011 ~= nil then
            v1011 = v1011.signature
        end

        local v1018 = math.max(1, p591.state.viewportSize.X - p591:scaleUi(16))
        local v1019 = math.max(1, p591.state.viewportSize.Y - p591:scaleUi(8))
        local v1020 = p591:scaleUi(4)

        if not (SCRIPT_EDITOR_SIGNATURE_HEIGHT <= v1019 and (v1015 == nil or SCRIPT_EDITOR_AUTOCOMPLETE_ROW_HEIGHT + SCRIPT_EDITOR_SIGNATURE_HEIGHT + v1020 <= v1019)) then
            v1011 = nil
        end

        local v1023 = math.max(0.01, (math.min(uiScale, v1018 / SCRIPT_EDITOR_AUTOCOMPLETE_WIDTH)))
        local v1021 = math.min(uiScale, v1018 / SCRIPT_EDITOR_SIGNATURE_WIDTH)
        local v1025

        if SCRIPT_EDITOR_SIGNATURE_HEIGHT ~= nil then
            v1025 = v1019 / SCRIPT_EDITOR_SIGNATURE_HEIGHT
            v1021 = math.min(v1021, v1025)
        end

        local v1026 = math.max(0.01, v1021)
        local v1027

        if v1015 ~= nil and v1011 ~= nil then
            v1027 = v1019 - v1020
            v1025 = math.max(0, v1027) / (SCRIPT_EDITOR_AUTOCOMPLETE_ROW_HEIGHT + SCRIPT_EDITOR_SIGNATURE_HEIGHT)
            v1021 = math.min(v1023, v1026, v1025)
            v1023 = math.max(0.01, v1021)
            v1026 = v1023
        end

        local v1022 = getScriptEditorAutocompleteRowHeight(v1023)
        local v1028 = getScriptEditorAutocompleteWidth(v1023)

        v1021 = getScriptEditorSignatureWidth(v1026)

        local v1029 = getScriptEditorSignatureHeight(v1026)
        local v1030
        local v1024

        if v1015 == nil or v1011 == nil then
            v1024 = v1019
        else
            v1030 = v1019 - v1029 - v1020
            v1024 = math.max(v1022, v1030)
        end

        local v1033 = math.min(SCRIPT_EDITOR_AUTOCOMPLETE_MAX_ITEMS, (math.floor(v1024 / v1022)))

        v1025 = math.max(1, v1033)

        if v1015 ~= nil then
            v1033 = #v1015.items
            v1024 = math.min(v1033, v1025) * v1022
        else
            v1024 = 0
        end

        v1030 = document:getLineStartOffset(v1004.line)
        v1030 = v1008 + 8 + p591:measureSourceWidth(v1030, p591.state.cursorOffset) - p591.state.canvasPosition.X

        local v1032 = v1008 + 4
        local v1036 = math.clamp(v1030, v1032, (math.max(v1008 + 4, v1008 + p591.state.viewportSize.X - v1028 - p591:scaleUi(12))))

        if v1012 + v1024 <= v1013 then
            v1028 = v1012
        else
            v1032 = v1012 - p591:getLineHeight() - v1024
            v1028 = math.max(v1002, v1032)
        end

        v1032 = v1008 + 4

        local v1034 = v1008 + 4
        local v1035 = v1008 + p591.state.viewportSize.X - v1021 - p591:scaleUi(12)
        local v1031 = math.max(v1034, v1035)

        v1033 = math.clamp(v1030, v1032, v1031)

        if not (v1012 + v1029 <= v1013) then
            v1031 = v1012 - p591:getLineHeight() - v1029
            v1012 = math.max(v1002, v1031)
        end

        local v1037

        if v1015 ~= nil and v1011 ~= nil then
            if v1002 <= v1028 - v1029 - v1020 then
                v1012 = v1028 - v1029 - v1020
            else
                if not (v1028 + v1024 + v1020 + v1029 <= v1013) then
                    v1037 = v1013 - (v1024 + v1020 + v1029)
                    v1034 = math.max(v1002, v1037)
                    v1028 = math.clamp(v1028, v1002, v1034)
                end

                v1012 = v1028 + v1024 + v1020
            end
        end

        v1024 = if p591.state.hoverContext ~= false and (p591.state.hoverContext.type == "diagnostic" or v1015 == nil and v1011 == nil) and p591.state.contextMenuPosition == false and not p591.state.goToLineOpen and not p591.state.fontSizeMenuOpen then p591.state.hoverContext else nil
        v1029 = if v1024 ~= nil then v1024.type else v1024
        v1020 = if v1029 == "symbol" then getScriptEditorHoverHeight(1, v1024.symbol) else SCRIPT_EDITOR_HOVER_HEIGHT

        local v1038 = false

        if v1024 ~= nil then
            v1027 = if v1024.type == "diagnostic" then SCRIPT_EDITOR_DIAGNOSTIC_TOOLTIP_HEIGHT else v1020
            v1038 = v1027 <= v1019
        end

        if not v1038 then
            v1024 = nil
        end

        local v1039, v1040, v1041

        if (if v1024 == nil then v1024 else v1024.type) == "diagnostic" then
            v1035 = v1018 / SCRIPT_EDITOR_DIAGNOSTIC_TOOLTIP_WIDTH
            v1040 = math.min(uiScale, v1035)

            if SCRIPT_EDITOR_DIAGNOSTIC_TOOLTIP_HEIGHT ~= nil then
                v1037 = v1019 / SCRIPT_EDITOR_DIAGNOSTIC_TOOLTIP_HEIGHT
                v1040 = math.min(v1040, v1037)
            end

            v1041 = math.max(0.01, v1040)
        else
            v1034 = v1018 / SCRIPT_EDITOR_HOVER_WIDTH
            v1032 = math.min(uiScale, v1034)

            if v1020 ~= nil then
                v1035 = v1019 / v1020
                v1032 = math.min(v1032, v1035)
            end

            v1041 = math.max(0.01, v1032)
        end

        v1039 = if v1024 ~= nil then v1024.type else v1024

        local v1017 = if v1039 == "diagnostic" then getScriptEditorDiagnosticTooltipWidth(v1041) else getScriptEditorHoverWidth(v1041)

        v1039 = if v1024 ~= nil then v1024.type else v1024

        local v1042

        if v1039 == "diagnostic" then
            v1042 = getScriptEditorDiagnosticTooltipHeight(v1041)
        else
            v1034 = if (if v1024 == nil then v1024 else v1024.type) == "symbol" then v1024.symbol else nil
            v1042 = getScriptEditorHoverHeight(v1041, v1034)
        end

        v1027 = math.clamp(p591.state.hoverAnchor.X, v1008 + 4, (math.max(v1008 + 4, v1008 + p591.state.viewportSize.X - v1017 - p591:scaleUi(12))))
        v1040 = if p591.state.hoverAnchor.Y + v1042 <= v1013 then p591.state.hoverAnchor.Y else p591.state.hoverAnchor.Y - p591:getLineHeight() - v1042

        local v1044 = math.clamp(v1040, v1002, (math.max(v1002, v1013 - v1042)))
        local v1045 = math.max(p591:scaleUi(20), p591:scaleUiText(11) + p591:scaleUi(8))

        v1032 = p591:scaleUi(4)

        local v1046 = p591:scaleUi(4)
        local v1048 = math.max(96, p591:measureUiTextWidth("STARTING", p591:scaleUiText(10), Enum.Font.ArialBold, Vector2.new(500, v1045)) + p591:scaleUi(38))
        local v1050 = math.max(44, p591:measureUiTextWidth("UNDO", p591:scaleUiText(10), Enum.Font.ArialBold, Vector2.new(500, v1045)) + p591:scaleUi(14))
        local v1049 = math.max(54, p591:measureUiTextWidth(tostring(p591.state.textSize) .. "px", p591:scaleUiText(11), Enum.Font.RobotoMono, Vector2.new(500, v1045)) + p591:scaleUi(24))
        local v1043 = math.max(math.max(72, p591:measureUiTextWidth("SAVE", p591:scaleUiText(11), Enum.Font.SourceSans, Vector2.new(500, v1045)) + p591:scaleUi(18)), (math.max(72, p591:measureUiTextWidth("RESOLVE", p591:scaleUiText(11), Enum.Font.SourceSans, Vector2.new(500, v1045)) + p591:scaleUi(18))))

        v1040 = v1043 * 2 + v1032

        local v1055 = v1008 + p591.state.viewportSize.X + v1009
        local v1056 = v1055 < v1046 + v1040 + v1049 + v1050 * 2 + v1032 * 4 + v1048 + p591:scaleUi(48)

        if v1056 then
            v1048 = v1045
        end

        local v1047 = v1046 + v1040 + v1032
        local v1053 = v1047 + v1049 + v1032
        local v1051 = v1053 + v1050 + v1032
        local v1052 = v1051 + v1050 + v1032
        local v1059 = math.min(v1052 + v1048 + p591:scaleUi(8), (math.max(0, v1055 - p591:scaleUi(8))))
        local v1061 = math.max(p591:scaleUi(24), p591:scaleUiText(12) + p591:scaleUi(8))
        local v1062 = p591:scaleUi(4)
        local v1063 = math.max(p591:scaleUi(76), p591:measureUiTextWidth("28px", p591:scaleUiText(12), Enum.Font.RobotoMono, Vector2.new(200, v1061)) + p591:scaleUi(24))
        local v1058 = {
            [src.Ref] = p591.editorRootRef,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Color3.fromRGB(30, 30, 30),
            BorderSizePixel = 0
        }
        local v1060 = {}
        local v1057 = #v1060
        local t110 = {
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, v1002),
            BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        }
        local t111 = {
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.new(p591.props.collaborationRecoveryConflict and 0.34 or 1, -p591:scaleUi(16), 1, 0),
                Position = UDim2.fromOffset(p591:scaleUi(12), 0),
                Text = "Scripts  >  " .. p591.props.scriptName,
                TextColor3 = Color3.fromRGB(150, 150, 150),
                TextSize = p591:scaleUiText(12),
                Font = Enum.Font.Arial,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd
            })
        }
        local v1064 = #t111
        local v1066 = p591.props.collaborationRecoveryConflict
        local createElement, v1067, fromOffset, v1068, v1069, v1070, createElement2, v1071

        if v1066 then
            v1066 = src.createFragment
            createElement2 = src.createElement
            v1071 = {
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.61, 0.5),
                Size = UDim2.new(0.48, -p591:scaleUi(150), 1, 0)
            }
            v1071.Text = p591.props.collaborationDeletedDraft and "DELETED REMOTELY — local draft is read-only; copy it or discard" or "RECOVERY CONFLICT — local draft is read-only; copy it or reload canonical"
            v1071.TextColor3 = Theme.mcRed
            v1071.TextSize = p591:scaleUiText(11)
            v1071.Font = Enum.Font.ArialBold
            v1071.TextXAlignment = Enum.TextXAlignment.Right
            v1071.TextTruncate = Enum.TextTruncate.AtEnd
            createElement2 = createElement2("TextLabel", v1071)
            createElement = src.createElement
            v1067 = {
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -p591:scaleUi(8), 0.5, 0)
            }
            fromOffset = UDim2.fromOffset
            v1068 = p591:scaleUi(136)
            v1069 = p591:scaleUi(20)
            v1070 = v1002 - p591:scaleUi(8)
            v1067.Size = fromOffset(v1068, (math.max(v1069, v1070)))
            v1067.BackgroundColor3 = Color3.fromRGB(110, 52, 52)
            v1067.BorderSizePixel = 0
            v1067.Text = p591.props.collaborationDeletedDraft and "DISCARD LOCAL" or "RELOAD CANONICAL"
            v1067.TextColor3 = Color3.fromRGB(245, 245, 245)
            v1067.TextSize = p591:scaleUiText(10)
            v1067.Font = Enum.Font.ArialBold
            v1067.AutoButtonColor = true

            v1067[src.Event.Activated] = function() -- line: 7130
                -- upvalues: p591 (copy)
                local collaboration = p591.props.runtime.collaboration

                if collaboration ~= nil then
                    collaboration = collaboration.discardRecoveryConflict(p591.props.scriptId)
                end

                return collaboration
            end

            v1066 = v1066({
                createElement2,
                createElement("TextButton", v1067)
            })
        end

        if v1066 then
            t111[v1064 + 1] = v1066
        end

        v1060.Breadcrumbs = src.createElement("Frame", t110, t111)
        v1060[v1057 + 1] = src.createElement("Frame", {
            BorderSizePixel = 0,
            ClipsDescendants = true,
            ZIndex = 6,
            Position = UDim2.fromOffset(0, v1002),
            Size = UDim2.new(0, v1008, 1, -(v1002 + v1003 + bottomPanelHeight)),
            BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        }, {
            src.createElement("Frame", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Position = p591.gutterCanvasPosition,
                Size = UDim2.fromScale(1, 1)
            }, { p591:renderGutterRows() })
        })

        local v1065 = v1057 + 2

        createElement2 = src.createElement
        v1071 = {
            [src.Ref] = p591.scrollingFrameRef,
            Position = UDim2.fromOffset(v1008, v1002),
            Size = UDim2.new(1, -(v1008 + v1009), 1, -(v1002 + v1003 + bottomPanelHeight)),
            ClipsDescendants = true,
            CanvasSize = UDim2.fromOffset(v1016, v1014),
            AutomaticCanvasSize = Enum.AutomaticSize.None,
            ScrollingDirection = Enum.ScrollingDirection.XY,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollBarThickness = p591:scaleUi(10),
            ScrollBarImageTransparency = 0.25
        }

        v1071[src.Event.InputBegan] = function(_, p594) -- line: 7172
            -- upvalues: p591 (copy)
            if p594.UserInputType == Enum.UserInputType.MouseButton1 then
                if p591.state.fontSizeMenuOpen then
                    p591:setState({
                        fontSizeMenuOpen = false
                    })
                end

                if p591.state.contextMenuPosition ~= false then
                    p591:setState({
                        contextMenuPosition = false
                    })
                end

                local v1072 = p591.props.textBoxRef:getValue()

                if v1072 ~= nil then
                    v1072:CaptureFocus()
                end

                p591:activateCollaborationPresence(v1072)
                p591:correctPointerCaret(p594)
            elseif p594.UserInputType == Enum.UserInputType.Touch then
                p591:beginTouchTap(p591.props.textBoxRef:getValue(), p594)
            elseif p594.UserInputType == Enum.UserInputType.MouseButton2 then
                p591:openEditorContextMenu(p594)
            end
        end

        local createElement3 = src.createElement
        local v1073 = {}

        v1073[src.Ref] = p591.props.textBoxRef
        v1073.Position = UDim2.fromOffset(8, 0)

        local fromOffset2

        v1073.Size = UDim2.fromOffset(math.max(1, v1016 - 8), v1014)
        v1073.BackgroundTransparency = 1
        v1073.TextTransparency = 1
        v1073.TextStrokeTransparency = 1
        v1073.MaxVisibleGraphemes = 0
        v1073.TextSize = p591.state.textSize
        v1073.LineHeight = 1.35
        v1073.Font = Enum.Font.RobotoMono
        v1073.TextXAlignment = Enum.TextXAlignment.Left
        v1073.TextYAlignment = Enum.TextYAlignment.Top
        v1073.ClearTextOnFocus = false
        v1073.ShowNativeInput = true
        v1073.MultiLine = true
        v1073.TextEditable = not p591.props.collaborationReadOnly
        v1073.ZIndex = 5

        v1073[src.Event.Focused] = function() -- line: 7216
            -- upvalues: p591 (copy)
            p591:scheduleEditorFocusUpdate()

            local touchCaretHold = p591.touchCaretHold

            if touchCaretHold ~= nil and os.clock() <= touchCaretHold.expiresAt then
                touchCaretHold.expiresAt = math.max(touchCaretHold.expiresAt, os.clock() + 1)
            end
        end

        v1073[src.Event.FocusLost] = function(p595, p596) -- line: 7224
            -- upvalues: p591 (copy)
            p591:endHistoryTransaction()
            p591:scheduleEditorFocusUpdate()

            if p596 then
                p591:handleTouchReturn(p595)
            end
        end

        v1073[src.Event.ReturnPressedFromOnScreenKeyboard] = function(p597) -- line: 7231
            -- upvalues: p591 (copy)
            return p591:handleTouchReturn(p597)
        end

        v1073[src.Event.InputBegan] = function(p598, p599) -- line: 7234
            -- upvalues: p591 (copy), v14 (copy)
            if p599.UserInputType == Enum.UserInputType.MouseButton1 then
                p591:endHistoryTransaction()
                p591:activateCollaborationPresence(p598)
                p591:correctPointerCaret(p599)
            elseif p599.UserInputType == Enum.UserInputType.Touch then
                p591:endHistoryTransaction()
                p591:beginTouchTap(p598, p599)
            end

            p591:scheduleNavigationFallback(p598, p599)

            if v14() and (p599.KeyCode == Enum.KeyCode.C or p599.KeyCode == Enum.KeyCode.X or p599.KeyCode == Enum.KeyCode.V) or p599.KeyCode == Enum.KeyCode.Escape then
                p591:dismissClipboardPrompt()
            end

            if p599.UserInputType == Enum.UserInputType.MouseButton2 then
                p591:openEditorContextMenu(p599)
            end
        end

        v1060[v1065] = createElement2("ScrollingFrame", v1071, {
            EditorInput = createElement3("TextBox", v1073, {
                src.createElement("UIPadding", {
                    PaddingTop = p591.nativeWindowPaddingTop,
                    PaddingLeft = p591.nativeWindowPaddingLeft
                })
            }),
            p591:renderHighlightedRows(document),
            p591:renderIdentifierOccurrenceHighlights(document),
            p591:renderFindHighlights(document, v1007),
            p591:renderCollaborationOverlays(document),
            p591:renderSelectionOverlay(document),
            p591:renderBracketHighlights(document)
        })
        v1065 = v1057 + 3
        createElement2 = src.createElement
        v1071 = {
            scriptId = p591.props.scriptId,
            position = UDim2.new(1, -v1009, 0, v1002),
            size = UDim2.new(0, v1009, 1, -(v1002 + v1003 + bottomPanelHeight)),
            viewportHeight = p591.state.viewportSize.Y,
            canvasHeight = v1014,
            canvasPositionY = p591.state.canvasPosition.Y,
            document = document,
            highlightCache = p591.state.highlightCache,
            diagnostics = v1005.all
        }

        function v1071.onNavigateToCanvasPosition(p600) -- line: 7276
            -- upvalues: p591 (copy)
            return p591:scrollToCanvasPosition(p600)
        end

        function v1071.onSelectDiagnostic(p601) -- line: 7279
            -- upvalues: p591 (copy)
            return p591:selectDiagnostic(p601)
        end

        v1060[v1065] = createElement2(ScriptEditorMinimap, v1071)
        v1066 = v1015 ~= nil

        if v1066 then
            v1064 = if v1024 ~= nil then v1024.type else v1024
            v1066 = v1064 ~= "diagnostic"

            if v1066 then
                v1065 = src.createElement
                createElement = {
                    position = UDim2.fromOffset(v1036, v1028),
                    items = v1015.items
                }
                v1067 = p591.state.completionIndex
                v1068 = #v1015.items - 1
                createElement.selectedIndex = math.clamp(v1067, 0, v1068)
                createElement.fontSizeScale = v1023
                createElement.maxVisibleItems = v1025

                function createElement.onSelected(p602) -- line: 7297
                    -- upvalues: p591 (copy)
                    p591:setCompletionIndex(p602)
                end

                function createElement.onAccepted(p603) -- line: 7300
                    -- upvalues: p591 (copy), v1015 (copy)
                    local v1077 = p591.props.textBoxRef:getValue()

                    if v1077 and p591:mirrorsDocument(v1077, p591.state.text) then
                        p591:applyCompletion(v1077, p591.state.text, v1015, p603)
                    end
                end

                v1066 = v1065(ScriptEditorAutocomplete, createElement)
            end
        end

        t111 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ClipsDescendants = true,
            ZIndex = 30,
            Size = UDim2.new(1, 0, 1, -(v1003 + bottomPanelHeight))
        }

        local v1078 = {}

        v1025 = #v1078

        if v1066 then
            v1078[v1025 + 1] = v1066
        end

        v1025 = #v1078
        v1066 = v1011 ~= nil

        if v1066 then
            v1023 = if v1024 ~= nil then v1024.type else v1024
            v1066 = v1023 ~= "diagnostic" and src.createElement(ScriptEditorSignatureHelp, {
                position = UDim2.fromOffset(v1033, v1012),
                signature = v1011,
                fontSizeScale = v1026
            })
        end

        if v1066 then
            v1078[v1025 + 1] = v1066
        end

        v1025 = #v1078
        v1066 = if v1024 ~= nil then v1024.type else v1024
        v1033 = v1066 == "symbol" and src.createElement(ScriptEditorHoverTooltip, {
            rootRef = p591.hoverTooltipRef,
            position = UDim2.fromOffset(v1027, v1044),
            hover = v1024.symbol,
            fontSizeScale = v1041
        })

        if v1033 then
            v1078[v1025 + 1] = v1033
        end

        v1025 = #v1078
        v1066 = if v1024 ~= nil then v1024.type else v1024
        v1033 = v1066 == "diagnostic" and src.createElement(ScriptEditorDiagnosticTooltip, {
            position = UDim2.fromOffset(v1027, v1044),
            diagnostic = v1024.diagnostic,
            fontSizeScale = v1041
        })

        if v1033 then
            v1078[v1025 + 1] = v1033
        end

        v1060.EditorPopupLayer = src.createElement("Frame", t111, v1078)
        v1065 = v1057 + 4
        createElement2 = src.createElement
        v1071 = {
            BackgroundTransparency = 1,
            ZIndex = 20,
            Position = UDim2.fromOffset(v1008, v1002),
            Size = UDim2.new(1, -(v1008 + v1009), 1, -v1002)
        }
        fromOffset = src.createElement

        local v1079 = {
            fontSizeScale = uiScale,
            mode = p591.state.findMode,
            collapsed = p591.state.findCollapsed,
            focusVersion = p591.state.findFocusVersion,
            query = p591.state.findQuery,
            replacement = p591.state.replacement,
            matchCase = p591.state.matchCase,
            wholeWord = p591.state.wholeWord,
            activeMatch = math.clamp(p591.state.activeMatch, 0, (math.max(0, #v1007 - 1))),
            matchCount = #v1007,
            onQueryChanged = function(p604) -- onQueryChanged | line: 7391
                -- upvalues: p591 (copy)
                return p591:updateFindState({
                    query = p604
                }, {
                    activeMatch = 0
                })
            end,
            onReplacementChanged = function(p605) -- onReplacementChanged | line: 7398
                -- upvalues: p591 (copy)
                return p591:updateFindState({
                    mode = "replace",
                    replacement = p605
                })
            end,
            onPrevious = function() -- onPrevious | line: 7404
                -- upvalues: p591 (copy)
                return p591:selectMatch(p591.state.activeMatch - 1)
            end,
            onNext = function() -- onNext | line: 7407
                -- upvalues: p591 (copy)
                return p591:selectMatch(p591.state.activeMatch + 1)
            end,
            onReplace = function() -- onReplace | line: 7410
                -- upvalues: p591 (copy)
                return p591:replaceCurrent()
            end,
            onReplaceAll = function() -- onReplaceAll | line: 7413
                -- upvalues: p591 (copy)
                return p591:replaceAll()
            end,
            onToggleMatchCase = function() -- onToggleMatchCase | line: 7416
                -- upvalues: p591 (copy)
                return p591:updateFindState({
                    matchCase = not p591.state.matchCase
                }, {
                    activeMatch = 0
                })
            end,
            onToggleWholeWord = function() -- onToggleWholeWord | line: 7423
                -- upvalues: p591 (copy)
                return p591:updateFindState({
                    wholeWord = not p591.state.wholeWord
                }, {
                    activeMatch = 0
                })
            end,
            onToggleReplace = function() -- onToggleReplace | line: 7430
                -- upvalues: p591 (copy)
                return p591:updateFindState({
                    mode = p591.state.findMode == "find" and "replace" or "find"
                })
            end,
            onExpand = function() -- onExpand | line: 7435
                -- upvalues: p591 (copy)
                return p591:openFind(p591.state.findMode)
            end,
            onCollapse = function() -- onCollapse | line: 7438
                -- upvalues: p591 (copy)
                p591:updateFindState({
                    collapsed = true
                })
                p591:refocusEditor(p591.props.textBoxRef:getValue())
            end
        }

        v1060[v1065] = createElement2("Frame", v1071, { fromOffset(ScriptEditorFindBar, v1079) })
        v1066 = p591.state.goToLineOpen

        if v1066 then
            v1066 = src.createElement
            createElement2 = {
                BorderSizePixel = 0,
                ZIndex = 20,
                AnchorPoint = Vector2.new(0.5, 0),
                Position = UDim2.new(0.5, 0, 0, v1002 + p591:scaleUi(8)),
                Size = UDim2.fromOffset(p591:scaleUi(300), v1001(40)),
                BackgroundColor3 = Theme.backgroundTertiary
            }
            v1071 = src.createElement("UICorner", {
                CornerRadius = UDim.new(0, v1001(4))
            })
            v1067 = src.createElement
            v1068 = {
                [src.Ref] = p591.goToLineRef,
                Size = UDim2.new(1, -p591:scaleUi(54), 1, -p591:scaleUi(8)),
                Position = UDim2.fromOffset(p591:scaleUi(4), v1001(4)),
                BackgroundColor3 = Color3.fromRGB(30, 30, 30),
                BorderSizePixel = 0,
                Text = p591.state.goToLineText,
                PlaceholderText = "Go to line (1-" .. tostring(document:getLineCount()) .. ")",
                ClearTextOnFocus = false,
                TextColor3 = ColorUtil.WHITE,
                TextSize = p591:scaleUiText(15),
                Font = Enum.Font.RobotoMono,
                TextXAlignment = Enum.TextXAlignment.Left
            }

            v1068[src.Change.Text] = function(p606) -- line: 7470
                -- upvalues: p591 (copy)
                return p591:setState({
                    goToLineText = string.gsub(p606.Text, "%D", "")
                })
            end

            v1068[src.Event.FocusLost] = function(_, p608) -- line: 7475
                -- upvalues: p591 (copy)
                return p608 and p591:goToLine()
            end

            v1067 = v1067("TextBox", v1068)
            fromOffset = src.createElement
            v1079 = {
                Position = UDim2.new(1, -p591:scaleUi(46), 0, v1001(4)),
                Size = UDim2.fromOffset(p591:scaleUi(42), v1001(32)),
                BackgroundColor3 = Color3.fromRGB(74, 92, 155),
                BorderSizePixel = 0,
                Text = "GO",
                TextColor3 = ColorUtil.WHITE,
                TextSize = p591:scaleUiText(14),
                Font = Enum.Font.ArialBold
            }

            v1079[src.Event.MouseButton1Click] = function() -- line: 7488
                -- upvalues: p591 (copy)
                return p591:goToLine()
            end

            v1066 = v1066("Frame", createElement2, {
                v1071,
                v1067,
                fromOffset("TextButton", v1079)
            })
        end

        if v1066 then
            v1060[v1057 + 5] = v1066
        end

        v1057 = #v1060
        v1066 = {
            BorderSizePixel = 0,
            Position = UDim2.new(0, 0, 1, -v1003),
            Size = UDim2.new(1, 0, 0, v1003),
            BackgroundColor3 = Color3.fromRGB(24, 24, 24)
        }
        v1065 = src.createElement
        createElement = {
            BackgroundTransparency = 1,
            ZIndex = 21,
            Size = UDim2.new(1, -v1059, 1, 0),
            Position = UDim2.fromOffset(p591:scaleUi(8), 0)
        }
        v1067 = if p591.props.editInProgress then "Unsaved" else "Saved"
        v1069 = tostring(v1004.line)

        local v1080 = tostring(v1004.column)

        fromOffset2 = if v1006 > 0 then "   Selected " .. tostring(v1006) else ""
        createElement.Text = v1067 .. "   Ln " .. v1069 .. ", Col " .. v1080 .. fromOffset2 .. "   " .. tostring(#p591.state.text) .. " / " .. tostring(ScriptEditorUtil.MAX_SCRIPT_LENGTH) .. " bytes   " .. tostring(errorCount) .. " errors, " .. tostring(warningCount) .. " warnings"

        if #p591.state.text > ScriptEditorUtil.MAX_SCRIPT_LENGTH then
            createElement.TextColor3 = Theme.mcRed
        else
            createElement.TextColor3 = Color3.fromRGB(190, 190, 200)
        end

        createElement.TextSize = p591:scaleUiText(11)
        createElement.Font = Enum.Font.RobotoMono
        createElement.TextXAlignment = Enum.TextXAlignment.Left
        createElement.TextTruncate = Enum.TextTruncate.AtEnd
        t111 = { v1065("TextLabel", createElement) }
        v1078 = #t111
        v1059 = {
            BorderSizePixel = 0,
            ZIndex = 22,
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -v1052, 0.5, 0),
            Size = UDim2.fromOffset(v1048, v1045),
            BackgroundColor3 = Color3.fromRGB(37, 37, 38)
        }
        v1052 = {}

        local createElement4, t113, new

        if p591.props.scriptsRunning or collaborationActive then
            createElement4 = src.createElement
            t113 = {}
            new = Vector2.new
            t113.AnchorPoint = new(if v1056 then 0.5 else 0, 0.5)
            new = UDim2.new

            local v1083 = if v1056 then 0.5 else 0

            fromOffset = if v1056 then 0 else p591:scaleUi(5)
            t113.Position = new(v1083, fromOffset, 0.5, 0)
            t113.Size = UDim2.fromOffset(p591:scaleUi(12), v1001(12))
            v1052[1] = createElement4(CircularSpinner, t113)
        else
            createElement4 = src.createElement
            t113 = {
                BorderSizePixel = 0
            }
            t113.AnchorPoint = Vector2.new(v1056 and 0.5 or 0, 0.5)
            new = UDim2.new

            local v1084 = if v1056 then 0.5 else 0

            fromOffset = if v1056 then 0 else p591:scaleUi(6)
            t113.Position = new(v1084, fromOffset, 0.5, 0)
            t113.Size = UDim2.fromOffset(p591:scaleUi(10), v1001(10))
            t113.BackgroundColor3 = Color3.fromRGB(130, 130, 130)
            v1052[1] = createElement4("Frame", t113)
        end

        v1034 = #v1052
        v1027 = not v1056

        if v1027 then
            createElement4 = src.createElement
            t113 = {
                BackgroundTransparency = 1,
                ZIndex = 23,
                Position = UDim2.fromOffset(p591:scaleUi(22), 0),
                Size = UDim2.new(1, -p591:scaleUi(25), 1, 0)
            }

            if p591.props.scriptsRunning then
                t113.Text = "RUNNING"
            elseif collaborationActive then
                t113.Text = "STARTING"
            else
                t113.Text = "STOPPED"
            end

            if p591.props.scriptsRunning then
                t113.TextColor3 = Color3.fromRGB(78, 201, 122)
            elseif collaborationActive then
                t113.TextColor3 = Color3.fromRGB(220, 180, 80)
            else
                t113.TextColor3 = Color3.fromRGB(170, 170, 170)
            end

            t113.TextSize = p591:scaleUiText(10)
            t113.Font = Enum.Font.ArialBold
            t113.TextXAlignment = Enum.TextXAlignment.Left
            v1027 = createElement4("TextLabel", t113)
        end

        if v1027 then
            v1052[v1034 + 1] = v1027
        end

        v1052[#v1052 + 1] = src.createElement("UICorner", {
            CornerRadius = UDim.new(0, v1001(2))
        })
        t111[v1078 + 1] = src.createElement("Frame", v1059, v1052)
        createElement4 = v1078 + 2

        local v1085 = src.createElement

        new = {
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -v1051, 0.5, 0),
            Size = UDim2.fromOffset(v1050, v1045),
            BackgroundColor3 = Color3.fromRGB(37, 37, 38),
            BorderSizePixel = 0,
            AutoButtonColor = false
        }
        new.Active = p591:canMutateDocument() and #p591:getHistory().undo ~= 0
        new.Text = "UNDO"

        if not p591:canMutateDocument() or #p591:getHistory().undo == 0 then
            new.TextColor3 = Color3.fromRGB(105, 105, 105)
        else
            new.TextColor3 = Color3.fromRGB(210, 210, 210)
        end

        new.TextSize = p591:scaleUiText(10)
        new.Font = Enum.Font.ArialBold
        new.ZIndex = 22

        new[src.Event.MouseButton1Click] = function() -- line: 7572
            -- upvalues: p591 (copy)
            return p591:undo()
        end

        t111[createElement4] = v1085("TextButton", new)
        createElement4 = v1078 + 3
        v1085 = src.createElement
        new = {
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -v1053, 0.5, 0),
            Size = UDim2.fromOffset(v1050, v1045),
            BackgroundColor3 = Color3.fromRGB(37, 37, 38),
            BorderSizePixel = 0,
            AutoButtonColor = false
        }
        new.Active = p591:canMutateDocument() and #p591:getHistory().redo ~= 0
        new.Text = "REDO"

        if not p591:canMutateDocument() or #p591:getHistory().redo == 0 then
            new.TextColor3 = Color3.fromRGB(105, 105, 105)
        else
            new.TextColor3 = Color3.fromRGB(210, 210, 210)
        end

        new.TextSize = p591:scaleUiText(10)
        new.Font = Enum.Font.ArialBold
        new.ZIndex = 22

        new[src.Event.MouseButton1Click] = function() -- line: 7589
            -- upvalues: p591 (copy)
            return p591:redo()
        end

        t111[createElement4] = v1085("TextButton", new)
        createElement4 = v1078 + 4
        v1085 = src.createElement
        new = {}
        new[src.Ref] = p591.fontSizeButtonRef
        new.AnchorPoint = Vector2.new(1, 0.5)
        new.Position = UDim2.new(1, -v1047, 0.5, 0)
        new.Size = UDim2.fromOffset(v1049, v1045)

        if p591.state.fontSizeMenuOpen then
            new.BackgroundColor3 = Color3.fromRGB(62, 62, 64)
        else
            new.BackgroundColor3 = Color3.fromRGB(37, 37, 38)
        end

        new.BorderSizePixel = 0
        new.AutoButtonColor = false
        new.Text = ""
        new.ZIndex = 22

        new[src.Event.MouseButton1Click] = function() -- line: 7603
            -- upvalues: p591 (copy)
            return p591:setState({
                fontSizeMenuOpen = not p591.state.fontSizeMenuOpen
            })
        end

        fromOffset = src.createElement
        v1079 = {
            BackgroundTransparency = 1,
            ZIndex = 23,
            Size = UDim2.new(1, -p591:scaleUi(18), 1, 0)
        }
        v1079.Text = tostring(p591.state.textSize) .. "px"
        v1079.TextColor3 = Color3.fromRGB(210, 210, 210)
        v1079.TextSize = p591:scaleUiText(11)
        v1079.Font = Enum.Font.RobotoMono
        fromOffset = fromOffset("TextLabel", v1079)
        v1068 = src.createElement
        v1069 = {
            zIndex = 23
        }
        v1069.direction = p591.state.fontSizeMenuOpen and "up" or "down"
        v1069.size = p591:scaleUi(7)
        v1069.position = UDim2.new(1, -p591:scaleUi(9), 0.5, 0)
        v1069.color = Color3.fromRGB(190, 190, 190)
        t111[createElement4] = v1085("TextButton", new, {
            fromOffset,
            v1068(ScriptEditorDisclosureIcon, v1069)
        })
        v1059 = p591.state.fontSizeMenuOpen

        if v1059 then
            v1052 = function(p609) -- line: 7628
                -- upvalues: p591 (copy), v1001 (copy), v1061 (copy), src (copy)
                return src.createFragment({
                    ["FontSize-" .. tostring(p609)] = src.createElement("TextButton", {
                        Size = UDim2.new(1, 0, 0, v1061),
                        BackgroundColor3 = if p609 == p591.state.textSize then Color3.fromRGB(4, 57, 94) else Color3.fromRGB(37, 37, 38),
                        BorderSizePixel = 0,
                        AutoButtonColor = false,
                        Text = tostring(p609) .. "px",
                        TextColor3 = Color3.fromRGB(225, 225, 225),
                        TextSize = p591:scaleUiText(12),
                        Font = Enum.Font.RobotoMono,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        ZIndex = 81,
                        [src.Event.MouseButton1Click] = function() -- line: 7641
                            -- upvalues: p609 (copy), p591 (copy)
                            return p591:setTextSize(p609)
                        end
                    }, {
                        src.createElement("UIPadding", {
                            PaddingLeft = UDim.new(0, v1001(8))
                        })
                    })
                })
            end

            v1085 = #t2
            createElement4 = table.create(v1085)

            for v1087, v1088 in t2 do
                createElement4[v1087] = v1052(v1088, v1087 - 1, t2)
            end

            v1052 = {
                [src.Ref] = p591.fontSizeMenuRef,
                AnchorPoint = Vector2.new(1, 1),
                Position = UDim2.new(1, -v1047, 0, -p591:scaleUi(4)),
                Size = UDim2.fromOffset(v1063, #t2 * v1061 + v1062 * 2),
                BackgroundColor3 = Color3.fromRGB(37, 37, 38),
                BorderSizePixel = 0,
                ZIndex = 80
            }
            v1053 = {
                src.createElement("UIStroke", {
                    Color = Color3.fromRGB(70, 70, 70),
                    Thickness = p591:scaleUi(1)
                }),
                src.createElement("UIPadding", {
                    PaddingTop = UDim.new(0, v1062),
                    PaddingBottom = UDim.new(0, v1062),
                    PaddingLeft = UDim.new(0, v1062),
                    PaddingRight = UDim.new(0, v1062)
                }),
                src.createElement("UIListLayout", {
                    SortOrder = Enum.SortOrder.LayoutOrder
                })
            }
            v1049 = #v1053

            for v1089, v1090 in createElement4 do
                v1053[v1049 + v1089] = v1090
            end

            v1059 = src.createElement("Frame", v1052, v1053)
        end

        if v1059 then
            t111[v1078 + 5] = v1059
        end

        createElement4 = #t111 + 1
        v1085 = src.createElement
        new = {
            BackgroundTransparency = 1,
            ZIndex = 21,
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -v1046, 0.5, 0),
            Size = UDim2.fromOffset(v1040, v1045)
        }
        fromOffset = src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, v1032)
        })
        v1068 = src.createElement
        v1069 = {
            Text = "SAVE",
            Size = UDim2.fromOffset(v1043, v1045)
        }

        if not (p591:canMutateDocument() and p591.props.editInProgress) then
            v1069.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
        else
            v1069.BackgroundColor3 = Color3.fromRGB(14, 99, 156)
        end

        function v1069.OnClick() -- line: 7708
            -- upvalues: p591 (copy)
            return p591:save()
        end

        v1069.TextLabel = {
            TextSize = p591:scaleUiText(11)
        }
        v1068 = v1068(Button, v1069)
        v1079 = src.createElement
        v1070 = {
            Size = UDim2.fromOffset(v1043, v1045)
        }

        if p591.props.collaborationRecoveryConflict then
            v1070.Text = "RESOLVE"
        elseif p591.props.scriptsRunning or collaborationActive then
            v1070.Text = "STOP"
        else
            v1070.Text = "RUN"
        end

        if p591.props.collaborationRecoveryConflict then
            v1070.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
        elseif p591.props.scriptsRunning or collaborationActive then
            v1070.BackgroundColor3 = Theme.mcRed
        elseif p591:canMutateDocument() then
            v1070.BackgroundColor3 = Color3.fromRGB(14, 99, 156)
        else
            v1070.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
        end

        function v1070.OnClick() -- line: 7719
            -- upvalues: p591 (copy)
            if not p591.props.collaborationRecoveryConflict then
                p591:toggleRunning()
            end
        end

        v1070.TextLabel = {
            TextSize = p591:scaleUiText(11)
        }
        createElement3 = src.createElement
        v1073 = {
            PositionOffset = Vector2.new(0, 4)
        }

        local createElement5 = src.createElement
        local v1074 = {}

        if p591.props.collaborationRecoveryConflict then
            v1074.Text = "Use Reload Canonical above after copying the local draft"
        else
            v1074.Text = ((p591.props.scriptsRunning or collaborationActive) and "Stop" or "Run") .. " (F5)"
        end

        v1074.Font = Enum.Font.SourceSansSemibold
        v1074.TextSize = p591:scaleUiText(14)
        v1074.Limits = Vector2.new(p591:scaleUi(120), v1001(40))
        t111[createElement4] = v1085("Frame", new, {
            fromOffset,
            v1068,
            v1079(Button, v1070, { createElement3(TooltipContainer, v1073, { createElement5(AutoSizedText, v1074) }) })
        })
        v1060[v1057 + 1] = src.createElement("Frame", v1066, t111)
        v1066 = p591.state.clipboardPrompt ~= false and src.createElement("TextLabel", {
            BorderSizePixel = 0,
            TextWrapped = true,
            ZIndex = 85,
            AnchorPoint = Vector2.new(0.5, 1),
            Position = UDim2.new(0.5, 0, 1, -(v1003 + bottomPanelHeight + p591:scaleUi(8))),
            Size = UDim2.fromOffset(p591:scaleUi(360), v1001(30)),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundColor3 = Color3.fromRGB(45, 45, 48),
            Text = p591.state.clipboardPrompt,
            TextColor3 = Color3.fromRGB(235, 235, 235),
            TextSize = p591:scaleUiText(12),
            Font = Enum.Font.ArialBold
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, v1001(3))
            }),
            src.createElement("UIStroke", {
                Color = Color3.fromRGB(80, 80, 80),
                Thickness = p591:scaleUi(1)
            }),
            src.createElement("UIPadding", {
                PaddingLeft = UDim.new(0, v1001(8)),
                PaddingRight = UDim.new(0, v1001(8)),
                PaddingTop = UDim.new(0, v1001(6)),
                PaddingBottom = UDim.new(0, v1001(6))
            })
        })

        if v1066 then
            v1060[v1057 + 2] = v1066
        end

        v1057 = #v1060

        if p591.state.contextMenuPosition == false then
            v1066 = false
        else
            v1066 = src.createElement
            v1085 = {
                position = p591.state.contextMenuPosition,
                items = p591:getEditorContextMenuItems(),
                fontSizeScale = uiScale
            }

            function v1085.onDismiss() -- line: 7777
                -- upvalues: p591 (copy)
                return p591:setState({
                    contextMenuPosition = false
                })
            end

            v1066 = v1066(ScriptEditorContextMenu, v1085)
        end

        if v1066 then
            v1060[v1057 + 1] = v1066
        end

        return src.createElement("Frame", v1058, v1060)
    end
end

v40.sessionViews = {}
v40.activeEditors = {}
v40.collaborationRevealGeneration = 0
v40.sessionFindState = {
    mode = "find",
    collapsed = true,
    query = "",
    replacement = "",
    matchCase = false,
    wholeWord = false
}

return {
    SCRIPT_EDITOR_BREADCRUMB_HEIGHT = 24,
    SCRIPT_EDITOR_STATUS_BAR_HEIGHT = 24,
    getScriptEditorLineHeight = v8,
    ScriptEditorComponent = v40
}
